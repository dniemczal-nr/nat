package com.frameworkium.bdd;

import io.cucumber.testng.*;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.testng.ITestResult;
import org.testng.annotations.*;

import java.io.File;
import java.io.IOException;
import java.lang.reflect.Method;
import java.net.URI;
import java.nio.file.*;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.stream.Collectors;
import java.util.stream.Stream;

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
    private static final String FEATURES_ROOT = "src/test/resources/features";

    /** Allure results dir Frameworkium writes environment.properties into. */
    private static final String ALLURE_RESULTS_DIR =
            System.getProperty("allure.results.directory", "target/allure-results");

    /** Guards so suite-level lifecycle hooks fire exactly once across parallel instances. */
    private static final AtomicBoolean SUITE_STARTED = new AtomicBoolean(false);
    private static final AtomicInteger LIVE_INSTANCES = new AtomicInteger(0);

    private TestNGCucumberRunner testNGCucumberRunner;
    private final ThreadLocal<String> scenarioName = new ThreadLocal<>();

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
     * Discovers every {@code *.feature} file under {@link #FEATURES_ROOT} and produces one
     * runner instance per feature. TestNG schedules those instances in parallel according to
     * the suite XML ({@code parallel="instances"} + {@code thread-count="4"}).
     */
    @Factory
    public static Object[] createPerFeatureInstances() {
        Path root = Paths.get(FEATURES_ROOT);
        if (!Files.isDirectory(root)) {
            return new Object[]{new UITestRunner()};
        }
        try (Stream<Path> walk = Files.walk(root)) {
            List<UITestRunner> instances = walk
                    .filter(Files::isRegularFile)
                    .filter(p -> p.getFileName().toString().endsWith(".feature"))
                    .sorted()
                    .map(p -> new UITestRunner(p.toAbsolutePath().toUri()))
                    .collect(Collectors.toList());
            return instances.isEmpty()
                    ? new Object[]{new UITestRunner()}
                    : instances.toArray();
        } catch (IOException e) {
            throw new IllegalStateException("Unable to scan features directory: " + root, e);
        }
    }

    @BeforeClass(alwaysRun = true)
    public void setUpClass() {
        // Pre-create the Allure results dir on every instance — cheap, idempotent, and
        // protects Frameworkium's AllureProperties.save() against missing parent dir
        // (FileNotFoundException on Jenkins after `mvn clean`).
        ensureAllureResultsDir();

        LIVE_INSTANCES.incrementAndGet();
        testNGCucumberRunner = new TestNGCucumberRunner(this.getClass());

        // Frameworkium's beforeSuite() is global state; with parallel=instances we must call
        // it exactly once across all UITestRunner instances in this JVM.
        if (SUITE_STARTED.compareAndSet(false, true)) {
            get().beforeSuite();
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
            get().getWebDriver().close();
            get().getWebDriver().quit();
        }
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
        if (testNGCucumberRunner != null) {
            testNGCucumberRunner.finish();
        }
        // Only the LAST finishing instance triggers the suite-level Allure flush, mirroring
        // the single beforeSuite() call. This avoids N concurrent writes to
        // target/allure-results/environment.properties (the cause of the Jenkins
        // FileNotFoundException stack trace).
        if (LIVE_INSTANCES.decrementAndGet() == 0) {
            ensureAllureResultsDir();
            try {
                get().afterTestSuite();
            } catch (Exception ex) {
                logger.warn("Suite-level afterTestSuite() failed: {}", ex.getMessage(), ex);
            }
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