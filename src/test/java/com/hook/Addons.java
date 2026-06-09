package com.hook;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.LoginPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.TestDataHandler;
import com.netreveal.support.Utils;
import io.cucumber.java.After;
import io.cucumber.java.Before;
import io.cucumber.java.Scenario;
import io.qameta.allure.Attachment;
import org.apache.logging.log4j.LogManager;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

import static com.frameworkium.core.ui.UITestLifecycle.get;
import static com.util.Config.getLogoutURL;

public class Addons {
    private static final Map<Long, String> LAST_FINISHED_FEATURE_URI_BY_THREAD = new ConcurrentHashMap<>();
    private LoginPage loginPage;
    private CommonNetRevealPage commonNetRevealPage;
    private TestDataHandler testDataHandler = new TestDataHandler();
    private Utils utils = new Utils();

    @Before(order = 1)
    public void clearScenarioDataBeforeScenario(Scenario scenario) {
        clearScenarioDataWhenFeatureChanges(scenario);
    }

    @After
    public void afterProcess(Scenario scenario) {
        embedScreenshot(scenario);
        isLockedEntityNotificationPresent(scenario);
        logOutUsingBrowser();
    }

    private void clearScenarioDataWhenFeatureChanges(Scenario scenario) {
        long threadId = Thread.currentThread().getId();
        String currentFeatureUri = scenario.getUri().toString();
        String previousFeatureUri = LAST_FINISHED_FEATURE_URI_BY_THREAD.put(threadId, currentFeatureUri);
        if (previousFeatureUri != null && !previousFeatureUri.equals(currentFeatureUri)) {
            ScenarioDataContainer.getInstance().clear();
        }
    }

    public void embedScreenshot(Scenario scenario) {
        if ((scenario.isFailed() && !scenario.getSourceTagNames().contains("@api"))
                || scenario.getSourceTagNames().contains("@screenshot")) {
            try {
                byte[] screenshot = ((TakesScreenshot) get().getWebDriver())
                        .getScreenshotAs(OutputType.BYTES);
                scenario.attach(screenshot, "image/png", "Screenshot_" + scenario.getName());
                byte[] source = get().getWebDriver().getPageSource().getBytes();
                scenario.attach(source, "text/html", "PageSource_" + scenario.getName());
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    public void isLockedEntityNotificationPresent(Scenario scenario) {
        try {
            commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
            if (commonNetRevealPage.isEntityLockedNotificationPresent()) {
                testDataHandler.createNewFile("./target/lockedEntities_" + Thread.currentThread().getName(),
                        "/entityLocked.txt", utils.getTextWithUniqueTimestamp(scenario.getSourceTagNames()
                                .toString()));
            }
        } catch (Exception e) {
            LogManager.getLogger().info("Unable to check locked entity notification");
        }
    }

    public void logOutUsingBrowser() {
        try {
            loginPage = LoginPage.initLoginPage();
            LoginPage.open(getLogoutURL());
        } catch (Exception e) {
            LogManager.getLogger().info("Unable to log out using browser");
        }
    }

    @After
    public void embedDsExcellRaport(Scenario scenario) throws IOException {
        if (scenario.getSourceTagNames().contains("@DS") && scenario.getSourceTagNames().contains("@api")) {
            saveDsXlsAttachment(".\\testFiles\\dataAquisition\\newest\\DS_Scenarios_Result.xlsm");
        }
    }

    @After
    public void embedCbExcellRaport(Scenario scenario) throws IOException {
        if (scenario.getSourceTagNames().contains("@CB") && scenario.getSourceTagNames().contains("@api")) {
            saveCbXlsAttachment(".\\testFiles\\dataAquisition\\newest\\CB_Scenarios_Result.xlsx");
        }
    }

    @Attachment(value = "CB_Scenarios_Result.xlsx", fileExtension = "xlsx", type = "text/xlsx")
    private byte[] saveCbXlsAttachment(String filePath) throws IOException {
        return getFile(filePath);
    }

    @Attachment(value = "DS_Scenarios_Result.xlsm", fileExtension = "xlsm", type = "text/xlsm")
    private byte[] saveDsXlsAttachment(String filePath) throws IOException {
        return getFile(filePath);
    }

    private byte[] getFile(String fileName) throws IOException {
        File file = new File(fileName);
        return Files.readAllBytes(Paths.get(file.getAbsolutePath()));
    }
}
