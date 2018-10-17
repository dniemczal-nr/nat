    
import com.frameworkium.core.ui.tests.BaseUITest;

import cucumber.api.CucumberOptions;
import cucumber.api.testng.CucumberFeatureWrapper;
import cucumber.api.testng.TestNGCucumberRunner;
import org.testng.annotations.*;

@Test
@CucumberOptions(
strict = true,
features = {"D:/Users/damian.niemczal/repo/beast/src/test/resources/features/NetReveal.feature:4"},
plugin = {"com.frameworkium.bdd.CucumberZephyrListener", "io.qameta.allure.cucumberjvm.AllureCucumberJvm:D:/Users/damian.niemczal/repo/beast/target/cucumber-parallel/1"},
monochrome = true,
glue = {"com.google.glue", "com.tfl.glue", "org.seleniumhq.glue", "com.netreveal.glue"})
public class Netreveal01IT extends BaseUITest {

    private TestNGCucumberRunner testNGCucumberRunner =
            new TestNGCucumberRunner(this.getClass());

    // Runs Cucumber feature
    @Test(groups = {"cucumber"}, dataProvider = "features")
    public void Netreveal01IT_feature(CucumberFeatureWrapper cucumberFeature) {
        this.testNGCucumberRunner.runCucumber(cucumberFeature.getCucumberFeature());
    }

    @DataProvider
    public Object[][] features() {
        return this.testNGCucumberRunner.provideFeatures();
    }

    @AfterClass(alwaysRun = true)
    public void tearDownClass() {
        testNGCucumberRunner.finish();
    }
}
