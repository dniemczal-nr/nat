import com.frameworkium.core.ui.tests.BaseUITest;
import io.cucumber.testng.CucumberFeatureWrapper;
import io.cucumber.testng.CucumberOptions;
import io.cucumber.testng.PickleEventWrapper;
import io.cucumber.testng.TestNGCucumberRunner;
import org.testng.annotations.AfterClass;
import org.testng.annotations.BeforeClass;
import org.testng.annotations.DataProvider;
import org.testng.annotations.Test;

@Test
@CucumberOptions(
        strict = true,
        features = {"src/test/resources/features"},
        plugin = {"com.frameworkium.bdd.zephyr.CucumberZephyrListener"},
        monochrome = true,
        tags = {"@EditAlertForUserWithPermission"},
        // NB: change these to match your glue packages.
        glue = {"com.tfl.glue", "org.seleniumhq.glue", "com.netreveal.glue"}
)
public class DebuggingRunner extends BaseUITest {
    private TestNGCucumberRunner testNGCucumberRunner;

    @BeforeClass(alwaysRun = true)
    public void setUpClass() {
        testNGCucumberRunner = new TestNGCucumberRunner(this.getClass());
    }

    @AfterClass(alwaysRun = true)
    public void tearDownClass() {
        testNGCucumberRunner.finish();
    }

    @Test(groups = {"cucumber"},
            description = "Runs Cucumber Scenarios",
            dataProvider = "scenarios")
    public void scenario(PickleEventWrapper pickleEvent, CucumberFeatureWrapper cucumberFeature) throws Throwable {
        testNGCucumberRunner.runScenario(pickleEvent.getPickleEvent());

    }

    @DataProvider
    public Object[][] scenarios() {
        return this.testNGCucumberRunner.provideScenarios();
    }
}
