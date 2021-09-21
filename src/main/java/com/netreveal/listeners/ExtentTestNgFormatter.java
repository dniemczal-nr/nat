package com.netreveal.listeners;

import com.google.gson.Gson;
import com.netreveal.cucumber.Launch;
import com.netreveal.cucumber.Result;
import com.netreveal.support.DatabaseConnection;
import org.apache.commons.configuration.PropertiesConfiguration;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.testng.*;
import org.testng.xml.XmlSuite;

import java.io.*;
import java.text.SimpleDateFormat;
import java.util.*;

@SuppressWarnings("FieldMayBeFinal")
public class ExtentTestNgFormatter implements ISuiteListener, IInvokedMethodListener, IReporter {

    protected static final Logger log = LoggerFactory.getLogger(ExtentTestNgFormatter.class);

    private static class FeatureResult {
        public String name;
        public String status;
        public int passedNo = 0;
        public int failedNo = 0;

        public FeatureResult(String name, String status) {
            this.name = name;
            this.status = status;
            if (status.equals("Failed")) {
                this.failedNo++;
            } else {
                this.passedNo++;
            }
        }
    }

    public static final String PRIORITY_P1 = "P1";
    public static final String PRIORITY_P2 = "P2";
    public static final String PRIORITY_P3 = "P3";

    private static Map<String, String> failedScenarioScreenshots = new HashMap<>();
    private static Map<String, Integer> statistics = new HashMap<>();
    private static Map<String, FeatureResult> featureResults = new HashMap<>();
    public static Launch launch;
    private Map<String, String> systemInfo;
    private static ExtentTestNgFormatter instance;

    /**
     * It updates overall test results.
     *
     * @param featureId e.g. variable="login2_feature"
     * @param isFailed e.g. variable="TRUE"
     */
    public static void updateFeatureResults(String featureId, boolean isFailed) {
        FeatureResult feature = featureResults.getOrDefault(featureId, null);
        if (feature != null) {
            if (isFailed) {
                feature.failedNo++;
                feature.status = "Failed";
            } else {
                feature.passedNo++;
                // Once failed feature will always be marked as failed
                feature.status = feature.status.equals("Failed") ? "Failed" : "Passed";
            }
        } else {
            featureResults.put(featureId, new FeatureResult(featureId, isFailed ? "Failed" : "Passed"));
        }
    }

    public static synchronized void updateFailedScenarioScreenshots(String scenario, String screenName) {
        failedScenarioScreenshots.put(scenario, screenName);
    }

    public static synchronized String getFailedScenarioScreenshots(String scenario) {
        return failedScenarioScreenshots.get(scenario);
    }

    /**
     * It updates overall test results.
     *
     */
    public static synchronized void updateStatistics(String featureId, String priority, boolean isFailed) {
        updateFeatureResults(featureId, isFailed);
        if (!isFailed) {
            statistics.put(priority + "_PASSED", 1 + statistics.getOrDefault(priority + "_PASSED", 0));
        } else {
            statistics.put(priority + "_FAILED", 1 + statistics.getOrDefault(priority + "_FAILED", 0));
        }
        statistics.put(priority + "_TOTAL", 1 + statistics.getOrDefault(priority + "_TOTAL", 0));
        System.out.println(statistics);
    }

    public ExtentTestNgFormatter() {
        launch = new Launch(Integer.parseInt(System.getProperty("buildNo","-1000")));
    }

    public static ExtentTestNgFormatter getInstance() {
        return instance;
    }

    private static void setInstance(ExtentTestNgFormatter formatter) {
        instance = formatter;
    }

    public Map<String, String> getSystemInfo() {
        return this.systemInfo;
    }

    public void setSystemInfo(Map<String, String> systemInfo) {
        this.systemInfo = systemInfo;
    }

    public void onStart(ISuite iSuite) {
        System.out.println("Setting a connection to DB");
        DatabaseConnection.setConnection();
    }

    private void generateSystemInfo(String systemInfoCustomImplName) {
    }

    /**
     * It counts and save to file test results per each priority
     *
     */
    public void onFinish(ISuite iSuite) {
        System.out.println("On finish has ben run");
        String[] tags = new String[]{PRIORITY_P1, PRIORITY_P2, PRIORITY_P3};
        boolean testResult = true;

        for (int i = 0; i <= tags.length - 1; i++) { //iterate over tags

            int passed = ExtentTestNgFormatter.statistics.getOrDefault(tags[i] + "_PASSED", 0); //passed
            int failed = ExtentTestNgFormatter.statistics.getOrDefault(tags[i] + "_FAILED", 0);  //failed
            int total = passed + failed;  //total
            int threshold = Integer.parseInt(getPropertyValue(tags[i] + "_THRESHOLD"));

            int result = 0;
            if (total > 0) {
                result = 100 * passed / total;
            }

            if (total > 0 &&  result < threshold && testResult) { // test failed
                testResult = false;
                launch.setStatus(Result.Failed);
            }
            //save all results to file to use the in dragon scripts
            putPropertyValue(tags[i] + "_PASSED", Integer.toString(passed), "testResults.txt");
            putPropertyValue(tags[i] + "_FAILED", Integer.toString(failed), "testResults.txt");
            putPropertyValue(tags[i] + "_TOTAL", Integer.toString(total), "testResults.txt");
            putPropertyValue(tags[i] + "_RESULT", Integer.toString(result), "testResults.txt");
        }
        putPropertyValue("TEST_RESULT", Boolean.toString(testResult), "testResults.txt");

        try {
            FileWriter results = new FileWriter("AT_featureResult.txt");
            PrintWriter writer = new PrintWriter(results);

            for (FeatureResult featureResult : featureResults.values()) {
                writer.print(featureResult.name + "\t");
                writer.print(featureResult.status + "\t");
                writer.print(featureResult.passedNo + "\t");
                writer.println(featureResult.failedNo);
            }
            writer.close();
            writer.close();

        } catch (Exception e) {
            System.out.println("Test Result = False");
        }

        launch.setEndDate(new SimpleDateFormat("yyyy.MM.dd HH.mm.ss").format(new Date()));

        //  Save result to file - backup
        try {
            Gson gson = new Gson();
            String json = gson.toJson(launch);
            FileWriter writer = new FileWriter("test_results.json");
            writer.write(json);
            writer.close();
        } catch (Exception e)  {
            System.out.println("Exception: " + e);
        }
    }

    /**
     * It save property with given name and value to file
     *
     */
    public void putPropertyValue(String propertyName, String propertyValue, String fileName) {
        System.out.println("Creating/updating txt file");
        try {
            String propFileName = new File(System.getProperty("workspace")
                    + "/" + fileName).getCanonicalPath();
            File propertyFile = new File(propFileName);
            if (!propertyFile.exists()) {
                boolean createFile = propertyFile.createNewFile();
                assert createFile;
            }
            PropertiesConfiguration config = new PropertiesConfiguration(propFileName);
            config.setProperty(propertyName, propertyValue);
            config.save();
        } catch (Exception e) {
            Reporter.log(e.toString());
        }
    }

    @SuppressWarnings("ConstantConditions")
    public String getPropertyValue(String propertyName) {
        String result = "";
        InputStream inputStream = null;
        try {
            Properties prop = new Properties();
            String propFileName = new File(System.getProperty("workspace") + "/"
                    + System.getProperty("projectName")
                    + "/properties/mainParameters.properties").getCanonicalPath();

            inputStream = new FileInputStream(propFileName);
            if (inputStream != null) {
                prop.load(inputStream);
            } else {
                throw new FileNotFoundException("property file '" + propFileName
                        + "' not found in the path: " + System.getProperty("workspace") + "/"
                        + System.getProperty("projectName")
                        + "/properties/" + propFileName);
            }
            result = prop.getProperty(propertyName);

        } catch (Exception e) {
            System.out.println("Exception: " + e);
        } finally {
            try {
                Objects.requireNonNull(inputStream).close();
            } catch (Exception e) {
                Reporter.log(e.toString());
            }

        }
        return result;
    }

    public void beforeInvocation(IInvokedMethod iInvokedMethod, ITestResult iTestResult) {
    }

    public void afterInvocation(IInvokedMethod iInvokedMethod, ITestResult iTestResult) {
    }


    public void generateReport(List<XmlSuite> list, List<ISuite> list1, String s) {
    }


}
