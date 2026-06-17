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
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;


import static com.frameworkium.core.ui.UITestLifecycle.get;
import static com.util.Config.getLogoutURL;

public class Addons {
    private LoginPage loginPage;
    private CommonNetRevealPage commonNetRevealPage;
    private TestDataHandler testDataHandler = new TestDataHandler();
    private Utils utils = new Utils();
    private Scenario scenario;

    private static String lastOutlineTag = "";
    private static boolean loggingConfigured = false;


    private static final String UPLOAD_DIR = System.getProperty("user.dir") + "/artifacts/selenium-upload";


    @Before
    public void beforeScenario(Scenario scenario) {
        // Use a unique tag for each Scenario Outline, e.g., @Outline1, @Outline2, etc.
        // Find a unique tag for the outline
        String currentOutlineTag = scenario.getSourceTagNames().stream()
                .filter(tag -> tag.startsWith("@Outline"))
                .findFirst()
                .orElse("");
        if (!currentOutlineTag.equals(lastOutlineTag)) {
            ScenarioDataContainer.getInstance().clear();
            lastOutlineTag = currentOutlineTag;
        }
    }


    @After
    public void afterProcess(Scenario scenario) {
        embedScreenshot(scenario);
        isLockedEntityNotificationPresent(scenario);
        try {
            // optional: skip logout on failed scenario to avoid extra failures/noise
            if (!scenario.isFailed()) {
                logOutUsingBrowser();
            }
        } catch (Throwable t) {
            // log only; do not fail scenario in cleanup hook
            t.printStackTrace();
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
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        if (commonNetRevealPage.isEntityLockedNotificationPresent()) {
            testDataHandler.createNewTextFile("./target/lockedEntities_" + Thread.currentThread().getName(),
                    "/entityLocked.txt", utils.getTextWithUniqueTimestamp(scenario.getSourceTagNames()
                            .toString()));
        }
    }

    public void logOutUsingBrowser() {
        loginPage = LoginPage.initLoginPage();
        loginPage = loginPage.get().open(getLogoutURL());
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

    @After
    public void attachLogs(Scenario scenario) {
        String logs = ScenarioDataContainer.getInstance().getValue("logs");
        if (logs != null) {
            attachApiLogs(logs); // Attach logs to Allure report
            scenario.attach(logs, "text/plain", "RestAssured Logs"); // Attach logs to Cucumber report
        }
    }

    @Attachment(value = "Api.txt", fileExtension = "txt", type = "text/plain")
    private String attachApiLogs(String logs) {
        return logs;
    }
}