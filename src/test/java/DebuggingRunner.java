//import com.frameworkium.core.ui.UITestLifecycle;
//import com.frameworkium.core.ui.tests.BaseUITest;
//import io.cucumber.testng.CucumberOptions;
//import io.cucumber.testng.FeatureWrapper;
//import io.cucumber.testng.PickleWrapper;
//import io.cucumber.testng.TestNGCucumberRunner;
//import org.testng.annotations.BeforeClass;
//import org.testng.annotations.DataProvider;
//import org.testng.annotations.Test;
//
//@Test
//@CucumberOptions(features = {"src/test/resources/features"}, monochrome = true, tags = "@Sanity",
//        // NB: change these to match your glue packages.
//        glue = {"com.netreveal.glue"})
//public class DebuggingRunner extends BaseUITest {
//    private TestNGCucumberRunner testNGCucumberRunner;
//
//    @BeforeClass(alwaysRun = true)
//    public void setUpClass() {
//        testNGCucumberRunner = new TestNGCucumberRunner(this.getClass());
//        // This is the only UI Test Class so no need for separate @BeforeSuite
//        UITestLifecycle.get().beforeSuite();
//    }
//
//    //    @AfterClass(alwaysRun = true)
//    //    public void tearDownClass() {
//    //        testNGCucumberRunner.finish();
//    //    }
//
//    @Test(groups = {"cucumber"}, description = "Runs Cucumber Scenarios", dataProvider = "scenarios")
//    public void scenario(PickleWrapper pickleWrapper, FeatureWrapper featureWrapper) throws Throwable {
//        // the 'featureWrapper' parameter solely exists to display the feature file in a test report
//        testNGCucumberRunner.runScenario(pickleWrapper.getPickle());
//    }
//
//    @DataProvider
//    public Object[][] scenarios() {
//        return this.testNGCucumberRunner.provideScenarios();
//    }
//}
