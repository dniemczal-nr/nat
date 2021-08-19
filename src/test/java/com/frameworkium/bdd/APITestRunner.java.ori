package com.frameworkium.bdd;

import io.cucumber.testng.*;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.testng.ITestResult;
import org.testng.annotations.*;

import java.lang.reflect.Method;

import static com.frameworkium.core.ui.UITestLifecycle.get;

@CucumberOptions(
        features = {"src/test/resources/features/"},
        tags = "not @ignore and @api",
        plugin = {
                "pretty", // pretty console logging
                "json:cucumber-results.json", // json results file
                "com.frameworkium.bdd.AllureScreenshotListener",
                "io.qameta.allure.cucumber6jvm.AllureCucumber6Jvm"
        },
        // NB: change these to match your glue packages.
        glue = {"com.netreveal.glue", "com.hook"})
public class APITestRunner extends AbstractTestNGCucumberTests {
    private static final Logger logger = LogManager.getLogger();
    private TestNGCucumberRunner testNGCucumberRunner;
    private ThreadLocal<String> scenarioName = new ThreadLocal<>();

    @BeforeClass(alwaysRun = true)
    public void setUpClass() {
        testNGCucumberRunner = new TestNGCucumberRunner(this.getClass());
    }

    @BeforeMethod(alwaysRun = true)
    public void setTestName(Method method, Object[] testData) {
        Pickle pickleEvent = ((PickleWrapper) testData[0]).getPickle();
        String scenarioName = pickleEvent.getName();
        this.scenarioName.set(scenarioName);
        logger.info("START {}", scenarioName);
        get().beforeTestMethod(scenarioName);
    }

    @Test(dataProvider = "scenarios")
    public void scenario(PickleWrapper pickleEvent, FeatureWrapper fw) throws Throwable {
        testNGCucumberRunner.runScenario(pickleEvent.getPickle());
    }

    @DataProvider(parallel = true)
    public Object[][] scenarios() {
        return testNGCucumberRunner.provideScenarios();
    }

    @AfterMethod
    public void afterMethod(ITestResult result) {
        logResult(result);
    }

    private void logResult(ITestResult result) {
        switch (result.getStatus()) {
            case ITestResult.FAILURE:
                logger.error("FAIL  {}", scenarioName.get());
                break;
            case ITestResult.SKIP:
                logger.warn("SKIP  {}", scenarioName.get());
                break;
            case ITestResult.SUCCESS:
                logger.info("PASS  {}", scenarioName.get());
                break;
            default:
                logger.warn("Unexpected result status: {}", result.getStatus());
        }
    }

    @AfterClass(alwaysRun = true)
    public void tearDownClass() {
        testNGCucumberRunner.finish();
    }
}