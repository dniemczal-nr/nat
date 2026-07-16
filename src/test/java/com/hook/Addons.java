package com.hook;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.LoginPage;
import com.netreveal.support.TestDataHandler;
import com.netreveal.support.Utils;
import io.cucumber.java.After;
import io.cucumber.java.Scenario;
import io.qameta.allure.Attachment;
import org.openqa.selenium.NoSuchSessionException;
import org.openqa.selenium.NoSuchWindowException;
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
        // Keep hooks best-effort: one failure here must not hide real scenario failure.
        try {
            embedScreenshot(scenario);
        } catch (Exception e) {
            System.out.println("afterProcess: embedScreenshot skipped: " + e.getMessage());
        }
        try {
            isLockedEntityNotificationPresent(scenario);
        } catch (Exception e) {
            System.out.println("afterProcess: locked entity check skipped: " + e.getMessage());
        }
        try {
            logOutUsingBrowser();
        } catch (Exception e) {
            System.out.println("afterProcess: logout skipped: " + e.getMessage());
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
            } catch (NoSuchWindowException e) {
                System.out.println("Browser window already closed, skipping screenshot capture");
            } catch (NoSuchSessionException e) {
                System.out.println("Browser session already closed, skipping screenshot capture");
            } catch (Exception e) {
                System.out.println("Failed to capture screenshot: " + e.getMessage());
            }
        }
    }

    public void isLockedEntityNotificationPresent(Scenario scenario) {
        try {
            commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
            if (commonNetRevealPage != null && commonNetRevealPage.isEntityLockedNotificationPresent()) {
                testDataHandler.createNewTextFile("./target/lockedEntities_" + Thread.currentThread().getName(),
                        "/entityLocked.txt", utils.getTextWithUniqueTimestamp(scenario.getSourceTagNames()
                                .toString()));
            }
        } catch (NoSuchWindowException e) {
            System.out.println("Browser window already closed, skipping locked entity check");
        } catch (NoSuchSessionException e) {
            System.out.println("Browser session already closed, skipping locked entity check");
        } catch (Exception e) {
            System.out.println("Failed to check locked entity notification: " + e.getMessage());
        }
    }

    public void logOutUsingBrowser() {
        try {
            loginPage = LoginPage.initLoginPage();
            if (loginPage != null) {
                loginPage = loginPage.get().open(getLogoutURL());
            }
        } catch (NoSuchWindowException e) {
            System.out.println("Browser window already closed, skipping logout");
        } catch (NoSuchSessionException e) {
            System.out.println("Browser session already closed, skipping logout");
        } catch (Exception e) {
            System.out.println("Failed to logout via browser: " + e.getMessage());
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