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

    /**
     * Per-thread guard: Frameworkium's {@code UITestLifecycle} is a {@link ThreadLocal},
     * so {@code beforeSuite()} must be called once <em>per worker thread</em>. With
     * Surefire {@code parallel=instances}, TestNG can run {@code @BeforeClass} and
     * {@code @BeforeMethod} on different worker threads for the same instance — when
     * that happens the {@code driverPool} ThreadLocal on the new thread is {@code null}
     * and Frameworkium NPEs (see "this.driverPool is null"). We therefore lazily
     * initialise the lifecycle the first time we see each thread.
     */
    private static final ThreadLocal<Boolean> THREAD_LIFECYCLE_READY =
            ThreadLocal.withInitial(() -> Boolean.FALSE);

    /** Threads that have an open lifecycle, so we can close each one in @AfterClass. */
    private static final java.util.Set<Thread> THREADS_WITH_LIFECYCLE =
            java.util.Collections.synchronizedSet(new java.util.HashSet<>());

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
        ensureAllureResultsDir();
        testNGCucumberRunner = new TestNGCucumberRunner(this.getClass());
        ensureLifecycleForCurrentThread();
    }

    /**
     * Idempotently initialises Frameworkium's {@link com.frameworkium.core.ui.UITestLifecycle}
     * for the calling thread. Safe to call from any callback.
     */
    private static void ensureLifecycleForCurrentThread() {
        if (Boolean.TRUE.equals(THREAD_LIFECYCLE_READY.get())) {
            return;
        }
        try {
            get().beforeSuite();
            THREAD_LIFECYCLE_READY.set(Boolean.TRUE);
            THREADS_WITH_LIFECYCLE.add(Thread.currentThread());
            logger.info("UITestLifecycle initialised on thread '{}'.",
                    Thread.currentThread().getName());
        } catch (Exception ex) {
            logger.error("Failed to initialise UITestLifecycle on thread '{}': {}",
                    Thread.currentThread().getName(), ex.toString(), ex);
            throw ex instanceof RuntimeException ? (RuntimeException) ex : new RuntimeException(ex);
        }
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

        // Stop the cascade: once we've seen too many consecutive non-PASS scenarios, skip
        // the rest of THIS feature so the thread frees up instead of ripping through every
        // pickle in milliseconds.
        if (consecutiveFailures >= MAX_CONSECUTIVE_FAILURES) {
            throw new org.testng.SkipException(
                    "Aborting remaining scenarios in this feature - "
                            + consecutiveFailures + " consecutive non-PASS scenarios.");
        }

        // CRITICAL: Surefire+TestNG with parallel=instances can run @BeforeClass and the
        // @Test methods on different worker threads. Make sure the current thread has a
        // valid Frameworkium lifecycle (driverPool != null) before continuing.
        ensureLifecycleForCurrentThread();

        logger.info("START {}", name);
        get().beforeTestMethod(name);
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
            // Driver died inside the scenario — close it best-effort, but DO NOT call
            // afterTestSuite()/beforeSuite() here: that nulls the per-thread driverPool
            // and Frameworkium will NPE on the next scenario.
            try { get().getWebDriver().close(); } catch (Exception ignored) { }
            try { get().getWebDriver().quit();  } catch (Exception ignored) { }
            logger.warn("afterTestMethod() failed for '{}': {}", scenarioName.get(), ex.toString());
        }
        logResult(result);

        int status = result.getStatus();
        if (status == ITestResult.SUCCESS) {
            consecutiveFailures = 0;
        } else if (status == ITestResult.CREATED || status == ITestResult.STARTED) {
            // RetryAnalyzer downgrades the original ITestResult to CREATED when a retry
            // is scheduled — driver is fine, do nothing, let TestNG re-invoke.
            logger.info("Scenario '{}' will be retried by RetryAnalyzer (status={}).",
                    scenarioName.get(), status);
        } else {
            // FAILURE / SKIP / unknown — count it.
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
                // -1 with RetryAnalyzer attached typically means "result superseded by a
                // retry attempt scheduled by TestNG". Log at INFO so it doesn't fail the
                // Jenkins build by itself.
                logger.info("RETRY-PENDING  {}  (TestNG will re-invoke this scenario)",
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
        // Close the lifecycle on EVERY thread we ever initialised one for. Without this,
        // any thread that ran tests but isn't the one running @AfterClass would leak its
        // browser session. afterTestSuite() also writes target/allure-results/
        // environment.properties; serialise so the FileOutputStream can't race.
        synchronized (ALLURE_WRITE_LOCK) {
            ensureAllureResultsDir();
            try {
                get().afterTestSuite();
            } catch (Exception ex) {
                logger.warn("afterTestSuite() on '{}' failed: {}",
                        Thread.currentThread().getName(), ex.toString());
            }
            THREAD_LIFECYCLE_READY.set(Boolean.FALSE);
            THREADS_WITH_LIFECYCLE.remove(Thread.currentThread());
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

