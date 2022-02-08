package com.netreveal.report;

import com.netreveal.cucumber.Feature;
import com.netreveal.cucumber.Result;
import com.netreveal.cucumber.Scenario;
import com.netreveal.cucumber.Step;
import com.netreveal.listeners.ExtentTestNgFormatter;
import com.netreveal.support.DurationFormatter;
import io.cucumber.plugin.ConcurrentEventListener;
import io.cucumber.plugin.event.*;

import java.text.SimpleDateFormat;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;


@SuppressWarnings("unused")
public class ReportPlugin implements ConcurrentEventListener {

    private static final ThreadLocal<Feature> featureTestThreadLocal = new InheritableThreadLocal<>();
    private static final ThreadLocal<Scenario> scenarioThreadLocal = new InheritableThreadLocal<>();
    private static final ThreadLocal<Step> stepThreadLocal = new InheritableThreadLocal<>();
    private static final ThreadLocal<Set<String>> jirasThreadLocal = new InheritableThreadLocal<>();
    private static final Pattern FEATURE_NAME_REGEX = Pattern.compile("\\nFeature:(.+?)\\n", Pattern.DOTALL);
    private static final Pattern FEATURE_TAGS_REGEX = Pattern.compile("\\n@(.+)(?=\\nFeature)", Pattern.DOTALL);
    private static final ReportResults result = new ReportResults();
    private final SimpleDateFormat sdt = new SimpleDateFormat("HH:mm:ss MM/dd/yyyy");
    private static final DurationFormatter durationFormatter = new DurationFormatter();


    public ReportPlugin() {

    }

    public void handleRunStarted(TestRunStarted testRunStarted) {
    }

    /**
     * Event sent when feature file is read. TestSourceRead event is sent to handler. TestSourceRead contains the
     * location of the feature file and its contents.
     */
    public void handleSourceRead(TestSourceRead testSourceRead) {
        Matcher matcher = FEATURE_NAME_REGEX.matcher(testSourceRead.getSource());
        if (matcher.find()) {
            featureTestThreadLocal.set(new Feature(testSourceRead.getUri().toString()
                    .substring(testSourceRead.getUri().toString().lastIndexOf("/") + 1).replaceAll("[.]", ""),
                    matcher.group(1).trim(), sdt.format(new Date(testSourceRead.getInstant().toEpochMilli()))));
        } else {
            featureTestThreadLocal.set(new Feature("Unknown", "Unknown name",
                    sdt.format(new Date(testSourceRead.getInstant().toEpochMilli()))));
        }
        //  \\n@(.+)(?=\\nFeature)
        matcher = FEATURE_TAGS_REGEX.matcher(testSourceRead.getSource());
        if (matcher.find()) {
            String featureTags = matcher.group(1).trim();
            String[] tags = featureTags.replaceAll("\\n#(.+?)(?=\\n)", "").split("\\n@");
            for (String tag : tags) {
                featureTestThreadLocal.get().addTag(tag);
            }
        }

        ExtentTestNgFormatter.launch.addFeature(featureTestThreadLocal.get());
    }

    /**
     * Event sent before scenario execution. TestCaseStarted event is sent to handler. TestCaseStarted contains the
     * scenario details like uri, line, steps, tags etc.
     */
    @SuppressWarnings("OptionalGetWithoutIsPresent")
    public void handleCaseStarted(TestCaseStarted testCaseStarted) {
        scenarioThreadLocal.set(new Scenario(testCaseStarted.getTestCase().getName(),
                sdt.format(new Date(testCaseStarted.getInstant().toEpochMilli()))));

        String featureId = testCaseStarted.getTestCase().getUri().toString()
                .substring(testCaseStarted.getTestCase().getUri().toString()
                        .lastIndexOf("/") + 1).replaceAll("[.]", "");
        Feature feature =
                ExtentTestNgFormatter.launch.getFeatures().stream()
                        .filter(x -> x.getFeatureId().equals(featureId)).findFirst().get();

        featureTestThreadLocal.set(feature);
        featureTestThreadLocal.get().addScenario(scenarioThreadLocal.get());
        scenarioThreadLocal.get().handleTags(testCaseStarted.getTestCase().getTags());
    }

    /**
     * Event sent before step execution. TestStepStarted event is sent to the handler. TestStepStarted contains step
     * details.
     */
    public void handleStepStarted(TestStepStarted testStepStarted) {
        if (testStepStarted.getTestStep() instanceof io.cucumber.plugin.event.PickleStepTestStep) {
            String stepName = ((PickleStepTestStep) testStepStarted.getTestStep()).getStep().getText();
            stepThreadLocal.set(new Step(stepName));
            if (stepName.startsWith("I run test for following jira stories")) {
                String[] stepJirasArray = ((PickleStepTestStep) testStepStarted.getTestStep())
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
     * Event sent after step execution. TestStepFinished event is sent to the handler. TestStepFinished contains step
     * details and result of the step.
     */
    public void handleStepFinished(TestStepFinished testStepFinished) {
        Result testResult;
        switch (testStepFinished.getResult().getStatus().toString().charAt(0) + testStepFinished.getResult().getStatus()
                .toString().substring(1).toLowerCase(Locale.ROOT)) {
            case "Passed":
                testResult = Result.Passed;
                scenarioThreadLocal.get().increasePassedNo();
                break;
            case "Failed":
                testResult = Result.Failed;
                stepThreadLocal.get().setErrorMessage(testStepFinished.getResult().getError().getMessage());
                scenarioThreadLocal.get().increaseFailedNo();
                scenarioThreadLocal.get().setStatus(Result.Failed);
                break;
            default:
                testResult = Result.Skipped;
                scenarioThreadLocal.get().increaseSkippedNo();

        }
        stepThreadLocal.get().setStatus(testResult);
        String duration = durationFormatter.format(testStepFinished.getResult().getDuration());
        stepThreadLocal.get().setDuration(duration);
    }

    /**
     * Event sent after scenario execution. TestCaseFinished event is sent to handler. TestCaseFinished contains the
     * scenario details and test case result.
     */
    public void handleCaseFinished(TestCaseFinished testCaseFinished) {
        String duration = durationFormatter.format(testCaseFinished.getResult().getDuration());
        scenarioThreadLocal.get().setDuration(duration);
        String scenarioHash = Integer
                .toString(featureTestThreadLocal.get().getName().hashCode() + scenarioThreadLocal.get().hashCode());
        scenarioThreadLocal.get().setScenarioId(scenarioHash);

        if (scenarioThreadLocal.get().getStatus() == Result.Failed) {
            String scenarioCucumberId = testCaseFinished.getTestCase().getUri().toString()
                    .substring(testCaseFinished.getTestCase().getUri().toString().lastIndexOf("/") + 1)
                    + testCaseFinished.getTestCase().getId().toString();
            scenarioThreadLocal.get()
                    .setErrorScreenshotName(ExtentTestNgFormatter.getFailedScenarioScreenshots(scenarioCucumberId));
            featureTestThreadLocal.get().increaseFailedNo();
            ExtentTestNgFormatter.launch.increaseFailedScenariosNo();
            featureTestThreadLocal.get().setStatus(Result.Failed);
        } else {
            featureTestThreadLocal.get().increasePassedNo();
            ExtentTestNgFormatter.launch.increasePassedScenariosNo();
        }
    }

    /**
     * Event sent when test run in finished. TestRunFinished event is sent to handler. TestRunFinished contains the
     * timestamp of the test run end.
     */
    public void handleRunFinished(TestRunFinished testRunFinished) {
        featureTestThreadLocal.get()
                .setEndDate(sdt.format(new Date(testRunFinished.getInstant().toEpochMilli())));
        if (featureTestThreadLocal.get().getStatus() == Result.Passed) {
            ExtentTestNgFormatter.launch.increasePassedNo();
        } else {
            ExtentTestNgFormatter.launch.increaseFailedNo();
        }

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
