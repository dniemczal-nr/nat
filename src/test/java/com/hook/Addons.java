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
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Comparator;
import java.util.logging.Handler;
import java.util.logging.Level;
import java.util.logging.Logger;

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

    @After(order = 1000)
    public void cleanupUploadedFiles(Scenario scenario) {
        Path root = Paths.get(UPLOAD_DIR);
        if (!Files.exists(root)) {
            return;
        }

        try {
            Files.walk(root)
                    .sorted(Comparator.reverseOrder())
                    .forEach(path -> {
                        try {
                            Files.deleteIfExists(path);
                        } catch (IOException e) {
                            throw new RuntimeException("Failed deleting: " + path, e);
                        }
                    });
        } catch (IOException e) {
            throw new RuntimeException("Cleanup failed for scenario: " + scenario.getName(), e);
        }
    }

    @Before
    public void beforeScenario(Scenario scenario) {
        // Use a unique tag for each Scenario Outline, e.g., @Outline1, @Outline2, etc.
        // Find a unique tag for the outline
        configurePdfBoxJulOnce();
        String currentOutlineTag = scenario.getSourceTagNames().stream()
                .filter(tag -> tag.startsWith("@Outline"))
                .findFirst()
                .orElse("");
        if (!currentOutlineTag.equals(lastOutlineTag)) {
            ScenarioDataContainer.getInstance().clear();
            lastOutlineTag = currentOutlineTag;
        }
    }

    private static synchronized void configurePdfBoxJulOnce() {
        if (loggingConfigured) {
            return;
        }

        // Target logger
        Logger agLogger = Logger.getLogger(
                "org.apache.pdfbox.pdmodel.interactive.form.AppearanceGeneratorHelper");
        agLogger.setUseParentHandlers(false);
        agLogger.setLevel(Level.SEVERE);
        for (Handler h : agLogger.getHandlers()) {
            h.setLevel(Level.SEVERE);
        }

        // Whole PDFBox package
        Logger pdfBoxLogger = Logger.getLogger("org.apache.pdfbox");
        pdfBoxLogger.setUseParentHandlers(false);
        pdfBoxLogger.setLevel(Level.SEVERE);
        for (Handler h : pdfBoxLogger.getHandlers()) {
            h.setLevel(Level.SEVERE);
        }

        // Root JUL logger \(important\)
        Logger root = Logger.getLogger("");
        root.setLevel(Level.SEVERE);
        for (Handler h : root.getHandlers()) {
            h.setLevel(Level.SEVERE);
        }

        loggingConfigured = true;
    }

    @After
    public void afterProcess(Scenario scenario) {
        embedScreenshot(scenario);
        isLockedEntityNotificationPresent(scenario);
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