package com.netreveal.report;

import com.netreveal.cucumber.Feature;
import com.netreveal.cucumber.Result;
import com.netreveal.cucumber.Scenario;
import com.netreveal.cucumber.Step;
import com.netreveal.listeners.ExtentTestNgFormatter;
import com.netreveal.support.DatabaseConnection;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.testng.Reporter;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.InputStream;
import java.sql.CallableStatement;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;

public class ReportResults {

    protected static final Logger log = LoggerFactory.getLogger(ExtentTestNgFormatter.class);
    protected static int buildNo = Integer.parseInt(System.getProperty("buildNo", "-1000"));

    @SuppressWarnings("SameParameterValue")
    private String mergeListWithChar(List<String> list, String sign) {
        StringBuilder singleString = new StringBuilder();
        if (list.size() == 0) {
            return singleString.toString();
        }
        for (String t : list) {
            singleString.append(t).append(sign);
        }
        return singleString.substring(0, singleString.length() - 1);
    }

    private void saveStepResults(List<Step> steps, int scenarioId, String scenarioJiras) {
        System.out.println("steps are: " + steps + scenarioId + scenarioJiras);
        try {
            CallableStatement createStep = DatabaseConnection.at_connection
                    .prepareCall("BEGIN " + "AT_UTILS.CREATE_STEP(?,?,?,?,?,?,?,?);" + "END;");
            for (Step step : steps) {
                List<String> stepJirasList = new ArrayList<>();
                if (step.getJiras() != null) {
                    stepJirasList.addAll(step.getJiras());
                }
                String mergedJiras;
                String stepJiras = mergeListWithChar(stepJirasList, ",");
                if (!scenarioJiras.isEmpty()) {
                    mergedJiras = scenarioJiras;
                    if (!stepJiras.isEmpty()) {
                        mergedJiras += "," + stepJiras;
                    }
                } else {
                    mergedJiras = stepJiras;
                }
                log.info("Call AT_UTILS.CREATE_STEP for step with name " + step.getName());

                createStep.setString(1, step.getName());
                createStep.setInt(2, scenarioId);
                createStep.setString(3, step.getStartDate());
                createStep.setString(4, step.getDuration());
                createStep.setString(5, step.getStatus().toString());
                createStep.setString(6, step.getErrorMessage());
                createStep.setString(7, Integer.toString(buildNo));
                createStep.setString(8, mergedJiras);
                createStep.execute();
            }
        } catch (Exception e) {
            log.error(e.toString());
        }

    }

    private void saveScenarioResults(List<Scenario> scenarios, int featureId) {
        try {
            CallableStatement createScenario = DatabaseConnection.at_connection.prepareCall(
                    "BEGIN " + "AT_UTILS.CREATE_SCENARIO(?,?,?,?,TO_DATE(?,'HH24:MI:SS MM/DD/YYYY'),"
                            + "?,?,?,?,?,?,?,?);" + "END;");
            for (Scenario scenario : scenarios) {
                log.info("Call AT_UTILS.CREATE_SCENARIO for scenario with name " + scenario.getName());

                createScenario.registerOutParameter(1, Types.VARCHAR);
                createScenario.setString(2, scenario.getName());
                createScenario.setInt(3, featureId);
                createScenario.setString(4, scenario.getPriority());
                createScenario.setString(5, scenario.getStartDate());
                createScenario.setString(6, scenario.getDuration());
                createScenario.setString(7, scenario.getStatus().toString());
                createScenario.setInt(8, scenario.getPassedStepsNo());
                createScenario.setInt(9, scenario.getFailedStepsNo());
                createScenario.setInt(10, scenario.getSkippedStepsNo());
                createScenario.setString(11, scenario.getErrorScreenshotName());
                createScenario.setString(12, mergeListWithChar(scenario.getTags(), ","));
                createScenario.setString(13, mergeListWithChar(scenario.getJiras(), ","));
                createScenario.execute();

                int scenarioId = createScenario.getInt(1);

                saveStepResults(scenario.getSteps(), scenarioId, mergeListWithChar(scenario.getJiras(), ","));
            }
        } catch (Exception e) {
            log.error(e.toString());
        }

    }

    private void saveFeatureResults(Feature feature) {
        try {
            CallableStatement createFeature = DatabaseConnection.at_connection.prepareCall(
                    "BEGIN " + "AT_UTILS.CREATE_FEATURE(?,?,?,TO_DATE(?,'HH24:MI:SS MM/DD/YYYY'),"
                            + "TO_DATE(?,'HH24:MI:SS MM/DD/YYYY'),?,?,?,?);" + "END;");

            createFeature.registerOutParameter(1, Types.VARCHAR);
            createFeature.setString(2, feature.getName());
            createFeature.setString(3, Integer.toString(buildNo));
            createFeature.setString(4, feature.getStartDate());
            createFeature.setString(5, feature.getEndDate());
            createFeature.setString(6, feature.getStatus().toString());
            createFeature.setInt(7, feature.getPassedScenariosNo());
            createFeature.setInt(8, feature.getFailedScenariosNo());
            createFeature.setString(9, mergeListWithChar(feature.getTags(), ","));
            createFeature.execute();
            int featureId = createFeature.getInt(1);

            saveScenarioResults(feature.getScenarios(), featureId);
        } catch (Exception e) {
            log.error(e.toString());
        }

    }


    /**
     * It saves overall feature results.
     */
    public void saveLaunchResults(Feature feature) {
        try {
            log.info("Call CREATE_OR_MODIFY_LAUNCH for launch with ID: " + buildNo);
            CallableStatement createLaunch = DatabaseConnection.at_connection.prepareCall(
                    "BEGIN " + "AT_UTILS.CREATE_OR_MODIFY_LAUNCH(?,TO_DATE(?,'HH24:MI:SS MM/DD/YYYY'),"
                            + "TO_DATE(?,'HH24:MI:SS MM/DD/YYYY'),?,?,?,?);" + "END;");

            createLaunch.registerOutParameter(1, Types.VARCHAR);
            createLaunch.setString(1, Integer.toString(buildNo));
            createLaunch.setString(2, feature.getStartDate());
            createLaunch.setString(3, feature.getEndDate());
            if (feature.getStatus() == Result.Passed) {
                createLaunch.setInt(4, 1);
                createLaunch.setInt(5, 0);
            } else {
                createLaunch.setInt(4, 0);
                createLaunch.setInt(5, 1);
            }

            createLaunch.setInt(6, feature.getPassedScenariosNo());
            createLaunch.setInt(7, feature.getFailedScenariosNo());

            createLaunch.execute();

            saveFeatureResults(feature);

            CallableStatement updateLaunch = DatabaseConnection.at_connection
                    .prepareCall("BEGIN " + "AT_UTILS.UPDATE_LAUNCH_STATUS(?,?,?,?);" + "END;");

            updateLaunch.setInt(1, buildNo);
            updateLaunch.setInt(2, Integer.parseInt(getPropertyValue("P1_THRESHOLD")));
            updateLaunch.setInt(3, Integer.parseInt(getPropertyValue("P2_THRESHOLD")));
            updateLaunch.setInt(4, Integer.parseInt(getPropertyValue("P3_THRESHOLD")));

            updateLaunch.execute();

        } catch (Exception e) {
            log.error(e.toString());
        }

    }

    @SuppressWarnings("ConstantConditions")
    public String getPropertyValue(String propertyName) {
        String result = "";
        InputStream inputStream = null;
        try {
            Properties prop = new Properties();
            String propFileName = new File(System.getProperty("workspace") + "/" + System.getProperty("projectName")
                    + "/properties/mainParameters.properties").getCanonicalPath();

            inputStream = new FileInputStream(propFileName);
            if (inputStream != null) {
                prop.load(inputStream);
            } else {
                throw new FileNotFoundException(
                        "property file '" + propFileName + "' not found in the path:" + propFileName);
            }
            result = prop.getProperty(propertyName);

        } catch (Exception e) {
            System.out.println("Exception: " + e);
        } finally {
            try {
                inputStream.close();
            } catch (Exception e) {
                Reporter.log(e.toString());
            }

        }
        return result;
    }
}
