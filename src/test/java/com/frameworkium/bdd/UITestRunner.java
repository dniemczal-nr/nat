package com.frameworkium.bdd;

import io.cucumber.testng.*;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.openqa.selenium.Alert;
import org.openqa.selenium.NoAlertPresentException;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.testng.ITestResult;
import org.testng.annotations.*;

import java.lang.reflect.Method;

import static com.frameworkium.core.ui.UITestLifecycle.get;

@CucumberOptions(
        features = {"src/test/resources/features/"},
        tags = "not @ignore and not @api",
        plugin = {
                "pretty", // pretty console logging
                "json:target/json/cucumber-results.json", // json results file
                "com.frameworkium.bdd.AllureScreenshotListener",
                "io.qameta.allure.cucumber6jvm.AllureCucumber6Jvm"
        },
        // NB: change these to match your glue packages.
        glue = {"com.netreveal.glue", "com.hook"})
public class UITestRunner extends AbstractTestNGCucumberTests {
    private static final Logger logger = LogManager.getLogger();

    private TestNGCucumberRunner testNGCucumberRunner;
    private ThreadLocal<String> scenarioName = new ThreadLocal<>();

    @BeforeClass(alwaysRun = true)
    public void setUpClass() {
        testNGCucumberRunner = new TestNGCucumberRunner(this.getClass());
        // This is the only UI Test Class so no need for separate @BeforeSuite
        get().beforeSuite();
    }

    @BeforeMethod(alwaysRun = true)
    public void setTestName(Method method, Object[] testData) {
        Pickle pickleEvent = ((PickleWrapper) testData[0]).getPickle();
        String scenarioName = pickleEvent.getName();
        this.scenarioName.set(scenarioName);
        logger.info("START {}", scenarioName);
        get().beforeTestMethod(scenarioName);
    }

    @Test(dataProvider = "scenarios", retryAnalyzer = RetryAnalyzer.class)
    public void runScenario(PickleWrapper pickleWrapper, FeatureWrapper featureWrapper) {
        // the 'featureWrapper' parameter solely exists to display the feature file in a test report
        testNGCucumberRunner.runScenario(pickleWrapper.getPickle());
    }

    @DataProvider(parallel = true)
    public Object[][] scenarios() {
        return testNGCucumberRunner.provideScenarios();
    }

    @AfterMethod(alwaysRun = true)
    public void afterMethod(ITestResult result) {
        Throwable cleanupError = null;

        try {
            // Keep framework lifecycle hook
            get().afterTestMethod();
        } catch (Throwable t) {
            cleanupError = t;
            logger.warn("afterTestMethod() failed, forcing driver cleanup", t);
        } finally {
            // Always attempt hard cleanup so next scenario starts fresh
            forceQuitDriverSafely();
            logResult(result);
            scenarioName.remove();
        }

        // Optional: rethrow if you want teardown failures visible in reports
        // if (cleanupError != null) {
        //     throw new RuntimeException("Cleanup failed in @AfterMethod", cleanupError);
        // }
    }

    private void forceQuitDriverSafely() {
        try {
            if (get().getWebDriver() == null) {
                return;
            }
        } catch (Throwable ignored) {
            return;
        }

        // Best effort: clear modal that can block quit/next commands
        dismissAlertIfPresent();

        try {
            get().getWebDriver().quit();
        } catch (Throwable t) {
            logger.warn("Driver quit failed during forced cleanup", t);
        }
    }

    private void dismissAlertIfPresent() {
        try {
            WebDriver driver = get().getWebDriver();
            if (driver == null) {
                return;
            }
            Alert alert = new WebDriverWait(driver, 1)
                    .until(ExpectedConditions.alertIsPresent());
            try {
                logger.warn("Dismissing unexpected alert in teardown. Text='{}'", alert.getText());
            } catch (Throwable ignored) {
                logger.warn("Dismissing unexpected alert in teardown (unable to read text)");
            }
            alert.dismiss(); // or accept(), based on app behavior
        } catch (TimeoutException | NoAlertPresentException ignored) {
            // no alert
        } catch (Throwable t) {
            logger.warn("Failed while handling unexpected alert", t);
        }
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
        get().afterTestSuite();
    }
}