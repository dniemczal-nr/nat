package com.frameworkium.bdd;

import io.cucumber.testng.*;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.testng.ITestResult;
import org.testng.annotations.*;

import java.io.File;
import java.lang.reflect.Method;
import java.net.URI;
import java.util.Arrays;
import java.util.Comparator;
import java.util.LinkedHashSet;
import java.util.Set;

import static com.frameworkium.core.ui.UITestLifecycle.get;

/**
 * Feature-level parallel UI runner.
 *
 * <p>One {@code UITestRunner} instance is created per {@code .feature} file via the TestNG
 * {@link Factory}. Combined with {@code parallel="instances"} in the TestNG suite XML, this
 * causes <strong>features</strong> to execute in parallel while <strong>scenarios within a
 * single feature</strong> execute sequentially (the data provider is non-parallel).</p>
 *
 * <p>Each parallel instance gets its own {@code WebDriver} via Frameworkium's
 * {@code UITestLifecycle}, so when configured against a Selenium Grid
 * (e.g. {@code -Dconfig=ChromeGrid.yaml -Dgrid=true}) the Grid hands out one browser session
 * per feature thread.</p>
 */
@CucumberOptions(
        features = {"src/test/resources/features/"},
        tags = "not @ignore and not @api",
        plugin = {
                "pretty",
                "json:target/json/cucumber-results.json",
                "com.frameworkium.bdd.AllureScreenshotListener",
                "io.qameta.allure.cucumber6jvm.AllureCucumber6Jvm"
        },
        glue = {"com.netreveal.glue", "com.hook"})
public class UITestRunner extends AbstractTestNGCucumberTests {
    private static final Logger logger = LogManager.getLogger();

    /** Allure results dir Frameworkium writes environment.properties into. */
    private static final String ALLURE_RESULTS_DIR =
            System.getProperty("allure.results.directory", "target/allure-results");


    private TestNGCucumberRunner testNGCucumberRunner;
    private final ThreadLocal<String> scenarioName = new ThreadLocal<>();

    /** Tracks consecutive non-PASS scenarios in this feature so we can bail out. */
    private int consecutiveFailures = 0;
    /** After this many consecutive driver/skip failures, abort the whole feature instance. */
    private static final int MAX_CONSECUTIVE_FAILURES = 3;

    /** Absolute URI of the single feature this instance owns; {@code null} = run them all. */
    private final URI featureUri;

    /** No-arg ctor preserved so the class remains a valid standalone TestNG class. */
    public UITestRunner() {
        this(null);
    }

    public UITestRunner(URI featureUri) {
        this.featureUri = featureUri;
    }

    /**
     * Discovers feature files that contain scenarios matching the active Cucumber filter
     * ({@code -Dcucumber.filter.tags=...} plus the tags declared in {@link CucumberOptions})
     * and produces ONE runner instance per such feature.
     *
     * <p>Pre-filtering here is critical: without it, TestNG would create an instance for
     * every {@code .feature} file in the repo, each instance would run {@code @BeforeClass}
     * (opening a Selenium Grid session via {@code UITestLifecycle.beforeSuite()}) only to
     * find an empty data provider and immediately tear down. That manifests as a flood of
     * "Detected dialect: W3C" handshakes with no test ever running.</p>
     */
    @Factory
    public static Object[] createPerFeatureInstances() {
        TestNGCucumberRunner discovery = new TestNGCucumberRunner(UITestRunner.class);
        try {
            Object[][] pickles = discovery.provideScenarios();
            // Preserve discovery order so reports are deterministic.
            Set<URI> featuresWithScenarios = new LinkedHashSet<>();
            for (Object[] row : pickles) {
                featuresWithScenarios.add(((PickleWrapper) row[0]).getPickle().getUri());
            }
            if (featuresWithScenarios.isEmpty()) {
                logger.warn("No scenarios match the current Cucumber filter "
                        + "(cucumber.filter.tags='{}'). No UI runner instances will be created.",
                        System.getProperty("cucumber.filter.tags", ""));
                // Returning an empty array tells TestNG there is nothing to run for this
                // class instead of falling back to a no-op session-opening instance.
                return new Object[0];
            }
            logger.info("Feature-level parallel run: {} feature(s) with matching scenarios.",
                    featuresWithScenarios.size());
            return featuresWithScenarios.stream()
                    .sorted(Comparator.comparing(URI::toString))
                    .map(UITestRunner::new)
                    .toArray();
        } finally {
            try {
                discovery.finish();
            } catch (Exception ignored) { /* discovery-only runner; nothing to flush */ }
        }
    }

    @BeforeClass(alwaysRun = true)
    public void setUpClass() {
        // Pre-create the Allure results dir on every instance — cheap, idempotent, and
        // protects Frameworkium's AllureProperties.save() against missing parent dir
        // (FileNotFoundException on Jenkins after `mvn clean`).
        ensureAllureResultsDir();

        testNGCucumberRunner = new TestNGCucumberRunner(this.getClass());

        // UITestLifecycle is THREAD-LOCAL: every TestNG worker thread must initialise its
        // own driver/session here, otherwise scenarios on the other threads will hang
        // waiting for state that was only created on the first instance's thread.
        get().beforeSuite();
    }

    private static void ensureAllureResultsDir() {
        File dir = new File(ALLURE_RESULTS_DIR);
        if (!dir.exists() && !dir.mkdirs() && !dir.exists()) {
            logger.warn("Could not create Allure results directory: {}", dir.getAbsolutePath());
        }
    }

    @BeforeMethod(alwaysRun = true)
    public void setTestName(Method method, Object[] testData) {
        Pickle pickleEvent = ((PickleWrapper) testData[0]).getPickle();
        String name = pickleEvent.getName();
        this.scenarioName.set(name);

        // Stop the cascade: once recovery has failed enough times in a row on this thread
        // we skip the rest of the feature rather than ripping through every pickle.
        if (consecutiveFailures >= MAX_CONSECUTIVE_FAILURES) {
            throw new org.testng.SkipException(
                    "Aborting remaining scenarios in this feature - "
                            + consecutiveFailures + " consecutive driver/recovery failures.");
        }

        logger.info("START {}", name);
        try {
            get().beforeTestMethod(name);
        } catch (Exception ex) {
            // Driver / Grid session is unhealthy. Try ONE recovery cycle: tear down this
            // thread's lifecycle and start a fresh one. If that also fails, surface the
            // scenario as SKIP rather than letting TestNG mark it CREATED (-1) and spin
            // through the rest of the pickles silently in milliseconds.
            logger.warn("beforeTestMethod failed for '{}': {}. Attempting driver recovery.",
                    name, ex.toString());
            try {
                safelyAfterTestSuite();
                get().beforeSuite();
                get().beforeTestMethod(name);
                logger.info("Driver recovered for '{}'", name);
            } catch (Exception recoveryEx) {
                logger.error("Driver recovery failed for '{}': {}", name, recoveryEx.toString());
                consecutiveFailures++;
                throw new org.testng.SkipException(
                        "Skipping scenario '" + name + "' - WebDriver/Grid lifecycle is unhealthy: "
                                + recoveryEx.getMessage());
            }
        }
    }

    private static void safelyAfterTestSuite() {
        try {
            synchronized (ALLURE_WRITE_LOCK) {
                get().afterTestSuite();
            }
        } catch (Exception ignored) {
            // best-effort cleanup of a broken lifecycle before re-init
        }
    }

    @Test(dataProvider = "scenarios", retryAnalyzer = RetryAnalyzer.class)
    public void runScenario(PickleWrapper pickleWrapper, FeatureWrapper featureWrapper) {
        // 'featureWrapper' parameter exists only to surface the feature in test reports.
        testNGCucumberRunner.runScenario(pickleWrapper.getPickle());
    }

    /**
     * Non-parallel data provider: scenarios inside a feature run sequentially in the same
     * browser/lifecycle. Feature-level parallelism is achieved by TestNG instance scheduling,
     * not by this provider.
     */
    @DataProvider(parallel = false)
    public Object[][] scenarios() {
        Object[][] all = testNGCucumberRunner.provideScenarios();
        if (featureUri == null) {
            return all;
        }
        return Arrays.stream(all)
                .filter(row -> ((PickleWrapper) row[0]).getPickle().getUri().equals(featureUri))
                .toArray(Object[][]::new);
    }

    @AfterMethod(alwaysRun = true)
    public void afterMethod(ITestResult result) {
        try {
            get().afterTestMethod();
        } catch (Exception ex) {
            try {
                get().getWebDriver().close();
            } catch (Exception ignored) { /* driver already gone */ }
            try {
                get().getWebDriver().quit();
            } catch (Exception ignored) { /* driver already gone */ }
        }
        logResult(result);

        int status = result.getStatus();
        if (status == ITestResult.SUCCESS) {
            // Real progress — reset the streak.
            consecutiveFailures = 0;
        } else if (status == ITestResult.CREATED || status == ITestResult.STARTED) {
            // The scenario never actually ran (typically a dead WebDriver/Grid session
            // that surfaced inside step execution rather than @BeforeMethod). Force a
            // lifecycle rebuild so the NEXT scenario doesn't inherit the broken driver.
            consecutiveFailures++;
            logger.warn("Recycling lifecycle after non-run scenario '{}'. Streak={}/{}.",
                    scenarioName.get(), consecutiveFailures, MAX_CONSECUTIVE_FAILURES);
            safelyAfterTestSuite();
            try {
                get().beforeSuite();
            } catch (Exception ex) {
                logger.error("Failed to rebuild UI lifecycle: {}", ex.toString());
            }
        } else if (status == ITestResult.FAILURE || status == ITestResult.SKIP) {
            // Genuine FAIL/SKIP — count it, but don't recycle the driver yet; let the
            // retry analyzer take its course.
            consecutiveFailures++;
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
            case ITestResult.CREATED:
                // -1: scenario never ran because a @BeforeMethod config failed (typically
                // a dead WebDriver / Grid session). Surface it loudly instead of warning.
                logger.error("NOT-RUN  {}  (config method failed; driver/Grid lifecycle issue)",
                        scenarioName.get());
                break;
            case ITestResult.STARTED:
                logger.error("STUCK  {}  (test started but never completed)", scenarioName.get());
                break;
            default:
                logger.error("UNKNOWN status={} for {}", result.getStatus(), scenarioName.get());
        }
    }

    /** Serialises the Allure environment.properties write done inside afterTestSuite(). */
    private static final Object ALLURE_WRITE_LOCK = new Object();

    @AfterClass(alwaysRun = true)
    public void tearDownClass() {
        if (testNGCucumberRunner != null) {
            testNGCucumberRunner.finish();
        }
        // afterTestSuite() closes this thread's driver AND writes target/allure-results/
        // environment.properties. The FileOutputStream there is not thread-safe across
        // parallel instances, so serialise the call. The directory is pre-created above.
        try {
            synchronized (ALLURE_WRITE_LOCK) {
                ensureAllureResultsDir();
                get().afterTestSuite();
            }
        } catch (Exception ex) {
            logger.warn("afterTestSuite() failed: {}", ex.getMessage(), ex);
        }
    }

    /** Readable per-instance label in TestNG reports. */
    @Override
    public String toString() {
        if (featureUri == null) {
            return "UITestRunner[all-features]";
        }
        String s = featureUri.toString();
        return "UITestRunner[" + s.substring(s.lastIndexOf('/') + 1) + "]";
    }
}