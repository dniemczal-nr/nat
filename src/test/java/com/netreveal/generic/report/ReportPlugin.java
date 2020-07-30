package com.netreveal.generic.report;

import com.netreveal.generic.cucumber.Feature;
import com.netreveal.generic.cucumber.Result;
import com.netreveal.generic.cucumber.Scenario;
import com.netreveal.generic.cucumber.Step;
import cucumber.api.PickleStepTestStep;
import cucumber.api.event.*;

import java.text.DecimalFormat;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Date;
import java.util.HashSet;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;


public class ReportPlugin implements EventListener {

    private static ThreadLocal<Feature> featureTestThreadLocal = new InheritableThreadLocal<>();
    private static ThreadLocal<Scenario> scenarioThreadLocal = new InheritableThreadLocal<>();
    private static ThreadLocal<Step> stepThreadLocal = new InheritableThreadLocal<>();
    private static ThreadLocal<Set<String>> jirasThreadLocal = new InheritableThreadLocal<>();
    private SimpleDateFormat sdt = new SimpleDateFormat("HH:mm:ss MM/dd/yyyy");
    DecimalFormat decimalFormat = new DecimalFormat("#.00");

    private static final Pattern FEATURE_NAME_REGEX = Pattern.compile("\\nFeature:(.+?)\\n", Pattern.DOTALL);
    private static final Pattern FEATURE_TAGS_REGEX = Pattern.compile("\\n@(.+)(?=\\nFeature)", Pattern.DOTALL);

    private static final ReportResults result = new ReportResults();


    public ReportPlugin() {

    }

    public void handleRunStarted(TestRunStarted testRunStarted) {
    }

    /**
     * Event sent when feature file is read. TestSourceRead event is sent to handler.
     * TestSourceRead contains the location of the feature file and its contents.
     */
    public void handleSourceRead(TestSourceRead testSourceRead) {
        Matcher matcher = FEATURE_NAME_REGEX.matcher(testSourceRead.source);
        if (matcher.find()) {
            featureTestThreadLocal.set(new Feature(testSourceRead.uri.substring(testSourceRead.uri.lastIndexOf("/")
                    + 1).replaceAll("[.]",""),matcher.group(1).trim(),
                    sdt.format(new Date(testSourceRead.getTimeStampMillis()))));
        } else {
            featureTestThreadLocal.set(new Feature("Unknown","Unknown name",
                    sdt.format(new Date(testSourceRead.getTimeStampMillis()))));
        }
        //  \\n@(.+)(?=\\nFeature)
        matcher = FEATURE_TAGS_REGEX.matcher(testSourceRead.source);
        if (matcher.find()) {
            String featureTags = matcher.group(1).trim();
            String[] tags = featureTags.replaceAll("\\n#(.+?)(?=\\n)", "").split("\\n@");
            for (String tag : tags) {
                featureTestThreadLocal.get().addTag(tag);
            }
        }
    }

    /**
     * Event sent before scenario execution. TestCaseStarted event is sent to handler.
     * TestCaseStarted contains the scenario details like uri, line, steps, tags etc.
     */
    public void handleCaseStarted(TestCaseStarted testCaseStarted) {
        scenarioThreadLocal.set(new Scenario(testCaseStarted.testCase.getName(),
                sdt.format(new Date(testCaseStarted.getTimeStampMillis()))));
        featureTestThreadLocal.get().addScenario(scenarioThreadLocal.get());
        scenarioThreadLocal.get().handleTags(testCaseStarted.testCase.getTags());
    }

    /**
     * Event sent before step execution. TestStepStarted event is sent to the handler.
     * TestStepStarted contains step details.
     */
    public void handleStepStarted(TestStepStarted testStepStarted) {
        if (testStepStarted.testStep instanceof cucumber.api.PickleStepTestStep) {
            String stepName = ((PickleStepTestStep) testStepStarted.testStep).getStepText();
            stepThreadLocal.set(new Step(stepName));
            if (stepName.startsWith("I run test for following jira stories")) {
                String[] stepJirasArray = ((PickleStepTestStep) testStepStarted.testStep)
                        .getDefinitionArgument().get(0).getValue()
                        .split(",");
                jirasThreadLocal.set(new HashSet<>(Arrays.asList(stepJirasArray)));
            } else if (stepName.equals("I clear step specific jiras")) {
                stepThreadLocal.get().setJiras(null);
            } else {
                stepThreadLocal.get().setJiras(jirasThreadLocal.get());
            }
            scenarioThreadLocal.get().addStep(stepThreadLocal.get());
        } else {
            stepThreadLocal.set(new Step("Hook"));
        }
    }

    /**
     * Event sent after step execution. TestStepFinished event is sent to the handler.
     * TestStepFinished contains step details and result of the step.
     */
    public void handleStepFinished(TestStepFinished testStepFinished) {
        Result testResult;
        switch (testStepFinished.result.getStatus().firstLetterCapitalizedName()) {
            case "Passed":
                testResult = Result.Passed;
                scenarioThreadLocal.get().increasePassedNo();
                break;
            case "Failed":
                testResult = Result.Failed;
                stepThreadLocal.get().setErrorMessage(testStepFinished.result.getErrorMessage());
                scenarioThreadLocal.get().increaseFailedNo();
                scenarioThreadLocal.get().setStatus(Result.Failed);
                break;
            default:
                testResult = Result.Skipped;
                scenarioThreadLocal.get().increaseSkippedNo();

        }
        stepThreadLocal.get().setStatus(testResult);
        String duration = decimalFormat.format(testStepFinished.result.getDuration().doubleValue() / 1000000000);
        stepThreadLocal.get().setDuration(duration);
    }

    /**
     * Event sent after scenario execution. TestCaseFinished event is sent to handler.
     * TestCaseFinished contains the scenario details and test case result.
     */
    public void handleCaseFinished(TestCaseFinished testCaseFinished) {
        String duration = decimalFormat.format(testCaseFinished.result.getDuration().doubleValue() / 1000000000);
        scenarioThreadLocal.get().setDuration(duration);
        String scenarioHash = Integer.toString(featureTestThreadLocal.get().getName().hashCode()
                        + scenarioThreadLocal.get().hashCode());
        scenarioThreadLocal.get().setScenarioId(scenarioHash);

        if (scenarioThreadLocal.get().getStatus() == Result.Failed) {
            String scenarioCucumberId = testCaseFinished.getTestCase().getUri()
                    .substring(testCaseFinished.getTestCase().getUri().lastIndexOf("/") + 1)
                    + testCaseFinished.getTestCase().getLine();
            featureTestThreadLocal.get().increaseFailedNo();
            featureTestThreadLocal.get().setStatus(Result.Failed);
        } else {
            featureTestThreadLocal.get().increasePassedNo();
        }
    }

    /**
     * Event sent when test run in finished. TestRunFinished event is sent to handler.
     * TestRunFinished contains the timestamp of the test run end.
     */
    public void handleRunFinished(TestRunFinished testRunFinished) {
        featureTestThreadLocal.get().setEndDate(sdt.format(new Date(testRunFinished.getTimeStampMillis())));
        result.saveLaunchResults(featureTestThreadLocal.get());
    }

    @Override
    public void setEventPublisher(EventPublisher publisher) {

        //Event sent when test run in started. TestRunStarted event is sent to handler.
        //TestRunStarted contains the timestamp of the test run start.
        publisher.registerHandlerFor(TestRunStarted.class, this::handleRunStarted);

        //Event sent when feature file is read. TestSourceRead event is sent to handler.
        //TestSourceRead contains the location of the feature file and its contents.
        publisher.registerHandlerFor(TestSourceRead.class, this::handleSourceRead);

        //Event sent before scenario execution. TestCaseStarted event is sent to handler.
        //TestCaseStarted contains the scenario details like uri, line, steps, tags etc.
        publisher.registerHandlerFor(TestCaseStarted.class, this::handleCaseStarted);

        //Event sent before step execution. TestStepStarted event is sent to the handler.
        //TestStepStarted contains step details.
        publisher.registerHandlerFor(TestStepStarted.class, this::handleStepStarted);

        //Event sent after step execution. TestStepFinished event is sent to the handler.
        ////TestStepFinished contains step details and result of the step.
        publisher.registerHandlerFor(TestStepFinished.class, this::handleStepFinished);

        //Event sent after scenario execution. TestCaseFinished event is sent to handler.
        //TestCaseFinished contains the scenario details and test case result.
        publisher.registerHandlerFor(TestCaseFinished.class, this::handleCaseFinished);


        //Event sent when test run in finished. TestRunFinished event is sent to handler.
        //TestRunFinished contains the timestamp of the test run end.
        publisher.registerHandlerFor(TestRunFinished.class, this::handleRunFinished);

        //Event sent when scenario.embed is called inside a hook. EmbedEvent is sent to the handler.
        /*publisher.registerHandlerFor(EmbedEvent.class, this::handleEmbedEvent);

        //Event sent when scenario.write is called inside a hook. WriteEvent is sent to the handler.
        publisher.registerHandlerFor(WriteEvent.class, this::handleWriteEvent);

        //Event sent when step cannot be matched to a step definition. SnippetsSuggestedEvent is sent to handler.
        publisher.registerHandlerFor(SnippetsSuggestedEvent.class, this::handleSnippetSuggest);*/
    }
}
