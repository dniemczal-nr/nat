package com.hook;

import com.netreveal.pages.LoginPage;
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

    @After
    public void afterProcess(Scenario scenario) {
        embedScreenshot(scenario);
        logOutUsingBrowser();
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

    public void logOutUsingBrowser() {
        loginPage = LoginPage.initLoginPage();
        try {
            loginPage = loginPage.get().open(getLogoutURL());
        } catch (Exception e) {
            if (e.getMessage().contains("was terminated due to TIMEOUT")) {
                e.printStackTrace();
            }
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