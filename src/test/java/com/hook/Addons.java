package com.hook;

import com.netreveal.glue.GenericStepDefs;
import com.netreveal.pages.LoginPage;
import com.netreveal.support.Utils;
import io.cucumber.java.After;
import io.cucumber.java.Scenario;
import org.apache.commons.io.FileUtils;
import org.openqa.selenium.By;
import org.openqa.selenium.ElementNotInteractableException;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;

import java.io.File;
import java.time.format.DateTimeFormatter;

import static com.frameworkium.core.ui.UITestLifecycle.get;

public class Addons {
    private final GenericStepDefs genericSteps;
    @SuppressWarnings("unused")
    private LoginPage loginPage;

    public Addons(Utils utils) {
        this.genericSteps = new GenericStepDefs(utils);
    }

    //    @After
    //    public void afterProcess(Scenario scenario) {
    //        embedScreenshot(scenario);
    //        logOutUsingBrowser();
    //    }

    //    public void embedScreenshot(Scenario scenario) {
    //        if (scenario.isFailed() && !scenario.getSourceTagNames().contains("@api")) {
    //            try {
    //                byte[] screenshot = ((TakesScreenshot) get().getWebDriver())
    //                        .getScreenshotAs(OutputType.BYTES);
    //                scenario.attach(screenshot, "image/png", "Screenshot_" + scenario.getName());
    //                byte[] source = get().getWebDriver().getPageSource().getBytes();
    //                scenario.attach(source, "text/html", "PageSource_" + scenario.getName());
    //            } catch (Exception e) {
    //                e.printStackTrace();
    //            }
    //        }
    //    }

    //    public void logOutUsingBrowser() {
    //        loginPage = LoginPage.initLoginPage();
    //        //noinspection AccessStaticViaInstance
    //        loginPage = loginPage.get().open(getLogoutURL());
    //    }

    //    @After
    //    public void embedDsExcellRaport(Scenario scenario) throws IOException {
    //        if (scenario.getSourceTagNames().contains("@DS") && scenario.getSourceTagNames().contains("@api")) {
    //            saveDsXlsAttachment(".\\TestFiles\\DataAquisition\\Newest\\DS_Scenarios_Result.xlsm");
    //        }
    //    }
    //
    //    @After
    //    public void embedCbExcellRaport(Scenario scenario) throws IOException {
    //        if (scenario.getSourceTagNames().contains("@CB") && scenario.getSourceTagNames().contains("@api")) {
    //            saveCbXlsAttachment(".\\TestFiles\\DataAquisition\\Newest\\CB_Scenarios_Result.xlsx");
    //        }
    //    }
    //
    //    @Attachment(value = "CB_Scenarios_Result.xlsx", fileExtension = "xlsx", type = "text/xlsx")
    //    private byte[] saveCbXlsAttachment(String filePath) throws IOException {
    //        return getFile(filePath);
    //    }
    //
    //    @Attachment(value = "DS_Scenarios_Result.xlsm", fileExtension = "xlsm", type = "text/xlsm")
    //    private byte[] saveDsXlsAttachment(String filePath) throws IOException {
    //        return getFile(filePath);
    //    }

    //    private byte[] getFile(String fileName) throws IOException {
    //        File file = new File(fileName);
    //        return Files.readAllBytes(Paths.get(file.getAbsolutePath()));
    //    }

    private void getAndUpdatePriority(Scenario scenario, Boolean isFailed) {
        if (scenario.getSourceTagNames().contains("@" + com.netreveal.listeners.ExtentTestNgFormatter.PRIORITY_P1)) {
            com.netreveal.listeners.ExtentTestNgFormatter.updateStatistics(scenario.getId().split(";")[0],
                    com.netreveal.listeners.ExtentTestNgFormatter.PRIORITY_P1, isFailed);
            System.out.println("P1 - Failed " + isFailed);
            return;

        } else if (scenario.getSourceTagNames()
                .contains("@" + com.netreveal.listeners.ExtentTestNgFormatter.PRIORITY_P2)) {
            com.netreveal.listeners.ExtentTestNgFormatter.updateStatistics(scenario.getId().split(";")[0],
                    com.netreveal.listeners.ExtentTestNgFormatter.PRIORITY_P2, isFailed);
            System.out.println("P2 - Failed " + isFailed);
            return;

        } else if (scenario.getSourceTagNames()
                .contains("@" + com.netreveal.listeners.ExtentTestNgFormatter.PRIORITY_P3)) {
            com.netreveal.listeners.ExtentTestNgFormatter.updateStatistics(scenario.getId().split(";")[0],
                    com.netreveal.listeners.ExtentTestNgFormatter.PRIORITY_P3, isFailed);
            System.out.println("P3 - Failed " + isFailed);
            return;

        }
        com.netreveal.listeners.ExtentTestNgFormatter.updateStatistics(scenario.getId().split(";")[0],
                com.netreveal.listeners.ExtentTestNgFormatter.PRIORITY_P1, isFailed);
    }

    @After
    public void afterScenario(Scenario scenario) throws Throwable {
        if (scenario.isFailed()) {
            getAndUpdatePriority(scenario, true);
            File screenshotFile = ((TakesScreenshot) get().getWebDriver()).getScreenshotAs(OutputType.FILE);
            @SuppressWarnings("unused") DateTimeFormatter dtf = DateTimeFormatter.ofPattern("yyyyMM_HHmmss");
            String screenName =
                    (scenario.getId().substring(scenario.getId().lastIndexOf("/") + 1) + "_" + scenario.getName())
                            .replaceAll("[.:-; ]", "_").replace("-", "_").replace(">", "_") + "_screen.png";
            String path = "screenshots/" + screenName;
            FileUtils.copyFile(screenshotFile, new File(path));
            String scenarioId = scenario.getId().substring(scenario.getId().lastIndexOf("/") + 1).replace(":", "");
            com.netreveal.listeners.ExtentTestNgFormatter.updateFailedScenarioScreenshots(scenarioId, screenName);

            By xpath = By.xpath(String.format(genericSteps.utils.getLocatorPropValue("XPATH_BUTTON_LABEL"), "Cancel"));
            if (!get().getWebDriver().findElements(xpath).isEmpty()) {
                try {
                    get().getWebDriver().findElement(xpath).click();
                } catch (ElementNotInteractableException e) {
                    e.printStackTrace();
                }
            }

            xpath = By.xpath(genericSteps.utils.getLocatorPropValue("XPATH_MENU_MAIN"));
            if (!get().getWebDriver().findElements(xpath).isEmpty()) {
                genericSteps.iLogoutFromApplication();
            }

        } else {
            getAndUpdatePriority(scenario, false);
        }

    }
}