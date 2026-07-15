package com.hook;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.LoginPage;
import com.netreveal.support.BatchApplicationLogTailer;
import com.netreveal.support.TestDataHandler;
import com.netreveal.support.Utils;
import io.cucumber.java.After;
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

    @After
    public void afterProcess(Scenario scenario) {
        if (scenario.isFailed()) {
            embedScreenshot(scenario);
        }
        //isLockedEntityNotificationPresent(scenario);
        //if (userIsLoggedIn()) {
        //    logOutUsingBrowser();
        //}
    }

    /**
     * Safety-net: ensure no leftover 'tail' process or /tmp capture file is left on the batch server if a
     * scenario ended (e.g. threw) before the SQL error check could stop the tail itself.
     */
    @After
    public void cleanupBatchLogTail() {
        BatchApplicationLogTailer.getInstance().cleanup();
    }

    private boolean userIsLoggedIn() {
        // Implement a fast check to see if the user is still logged in
        return true; // Placeholder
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
}