package com.netreveal.pages.menuItems.scenarioManagerAmlSuspiciousActivity;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import org.apache.commons.lang.WordUtils;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.remote.CapabilityType;
import org.openqa.selenium.remote.DesiredCapabilities;
import org.openqa.selenium.support.FindBy;

import java.io.File;
import java.util.Hashtable;
import java.util.Map;

import static com.netreveal.support.ScenarioDataContainer.Property.configurationName;

public class AmlScenarioManagerPage extends CommonNetRevealPage<AmlScenarioManagerPage> {

    @FindBy(xpath = "//div[@id='tabs-profiling']//span[@role='presentation']")
    private WebElement forTheDataLabel;

    @FindBy(xpath = "//div[@class='hoverLabel']")
    private WebElement hoveredForTheDataLabel;

    @FindBy(xpath = "(//div[@id='definition-detail']//pre[@class=' CodeMirror-line ']//span)[1]")
    private WebElement scenarioAppliesToDataLabels;

    @FindBy(xpath = "//table[contains(@class, 'sm-configurations-table')]//tbody")
    private WebElement configurationTableBody;

    @FindBy(xpath = "//div[contains(@class, 'sm-status-message-content')]")
    private WebElement smStatusMessage;

    @FindBy(xpath = "//div[@id='collapse-Transaction-accordion-Profiling']//div//ul")
    private WebElement fetrFields;

    @FindBy(xpath = "//div[contains(@class, 'alert')]")
    private WebElement alertMessage;

    @FindBy(xpath = "//button[contains(@class, 'edit')]")
    private WebElement editConfigurationButton;

    @FindBy(xpath = "//span[contains(text(),'Finish Editing')]")
    private WebElement finishEditingButton;

    @FindBy(xpath = "//a[contains(text(),'Back to Configurations')]")
    private WebElement backToConfigurationsButton;

    @FindBy(xpath = "//button[@title='Set Configuration to Production']")
    private WebElement setConfigurationToProductionButton;

    @FindBy(xpath = "//span[contains(text(),'Set to production')]")
    private WebElement setToProductionButton;

    @FindBy(xpath = "//button[@title='Download configuration'][@disabled]")
    private WebElement downloadConfigurationButtonDisabled;

    @FindBy(xpath = "//button[@title='Download configuration']")
    private WebElement downloadConfigurationButton;

    @FindBy(xpath = "//button[@title='Upload configuration']")
    private WebElement uploadConfigurationButton;

    @FindBy(xpath = "//input[@type='file']")
    private WebElement uploadFileDropZone;

    @FindBy(xpath = "//span[text()='Upload']")
    private WebElement uploadButton;

    @FindBy(xpath = "//button[@title='Copy configuration']")
    private WebElement copyConfigurationButton;

    @FindBy(xpath = "//span[text()='Create copy']")
    private WebElement copyButton;

    @FindBy(xpath = "//button[@title='Create configuration']")
    private WebElement createConfigurationButton;

    @FindBy(xpath = "//span[text()='Create']")
    private WebElement createButton;

    public static AmlScenarioManagerPage initScenarioManagerPage() {
        return new AmlScenarioManagerPage().get();
    }

    public String getForTheDataLabel() {
        waits.waitForElementVisibility(forTheDataLabel);
        return forTheDataLabel.getText().trim();
    }

    public void promoteTheLatestConfigurationFromDevelopmentToProduction() {
        waitForProcessingToFinish();
        openTab("Development");
        selectLatestConfiguration();
        waits.waitForElementToBeClickableAndClick(setConfigurationToProductionButton);
        waits.waitForElementToBeClickableAndClick(setToProductionButton);
    }

    public String getScenarioAppliesToDataLabels(String dataLabelCondition) {
        waits.waitForElementVisibility(scenarioAppliesToDataLabels);
        if (dataLabelCondition.startsWith("Cash AND") || dataLabelCondition.startsWith("Corporate AND")) {
            return scenarioAppliesToDataLabels.getText().trim();
        } else {
            return scenarioAppliesToDataLabels.getAttribute("innerText").trim();
        }
    }

    public String getHoveredForTheDataLabel() {
        waits.waitForElementVisibility(hoveredForTheDataLabel, 10);
        return hoveredForTheDataLabel.getText().trim();
    }

    public String getSmStatusMessage() {
        waits.waitForElementVisibility(smStatusMessage);
        return smStatusMessage.getText();
    }

    public String getAlertMessage() {
        System.out.println("RRR 001");
        waits.waitForElementVisibility(alertMessage);
        return alertMessage.getText();
    }

    public void openTab(String tab) {
        System.out.println("RRR 002");
        String xPath = "//a[@title='" + tab + "']";
        waits.waitForElementToBeClickableAndClick(By.xpath(xPath));
    }

    public void openPanelOnTab(String panel, String tab) {
        panel = WordUtils.capitalizeFully(panel.toUpperCase().replaceAll("FOR EACH", "")
                .replace("RECORD", "")).trim();
        String xPath = String.format("//a[@aria-controls='collapse-%s-accordion-%s']", panel, tab);
        waits.waitForElementVisibility(By.xpath(xPath));
        driver.findElement(By.xpath(xPath)).click();
    }

    public void openConfigurationInProduction() {
        for (int i = 0; i < 5; i++) {
            waitForProcessingToFinish();
            waits.waitForElementToBeClickable(By.xpath("//td[4]"));
            configurationTableBody.findElements(By.xpath("./tr[not(contains(@class, 'cs-detail-row collapse'))]"))
                    .stream()
                    .filter(row -> row.getText().contains("In production"))
                    .findFirst().orElseThrow(() -> new IllegalStateException("Configuration not found"))
                    .findElement(By.xpath("./td[3]//a")).click();
            if (getAlertMessage().contains("Couldn't fetch")) {
                waits.waitForElementInvisibility(By.xpath("//div[contains(@class, 'alert')]"));
            } else {
                break;
            }
        }
    }

    public void selectConfigurationInProduction() {
        waitForProcessingToFinish();
        waits.waitForElementToBeClickable(By.xpath("//td[4]"));
        configurationTableBody.findElements(By.xpath("./tr[not(contains(@class, 'cs-detail-row collapse'))]"))
                .stream()
                .filter(row -> row.getText().contains("In production"))
                .findFirst().orElseThrow(() -> new IllegalStateException("Configuration not found"))
                .findElement(By.xpath("./td[1]//div")).click();
    }

    public void openLatestConfiguration() {
        sortConfigurationTable("Modification Date", "desc");
        waitForProcessingToFinish();
        for (int i = 0; i < 5; i++) {
            waits.waitForElementToBeClickable(By.xpath("//td[4]"));
            configurationTableBody.findElements(By.xpath("./tr[not(contains(@class, 'cs-detail-row collapse'))]"))
                    .stream()
                    .findFirst().orElseThrow(() -> new IllegalStateException("Configuration not found"))
                    .findElement(By.xpath("./td[3]//a")).click();
            if (getAlertMessage().contains("Couldn't fetch")) {
                waits.waitForElementInvisibility(By.xpath("//div[contains(@class, 'alert')]"));
            } else {
                break;
            }
        }
    }

    public void selectLatestConfiguration() {
        sortConfigurationTable("Modification Date", "desc");
        waitForProcessingToFinish();
        waits.waitForElementToBeClickable(By.xpath("//td[4]"));
        configurationTableBody.findElements(By.xpath("./tr[not(contains(@class, 'cs-detail-row collapse'))]"))
                .stream()
                .findFirst().orElseThrow(() -> new IllegalStateException("Configuration not found"))
                .findElement(By.xpath("./td[1]//div")).click();
    }

    public void selectFirstDisplayedConfigurationAndSaveItsName() {
        waitForProcessingToFinish();
        waits.waitForElementToBeClickableAndClick(configurationTableBody
                .findElement(By.xpath(".//tr[1]//td[1]//div")));
        scenarioDataContainer.putValue(configurationName, configurationTableBody.findElement(
                By.xpath(".//tr[1]//td[3]//a")).getText());
    }

    public void selectConfigurationThatIsCurrentlyInProductionAndSaveItsName() {
        waitForProcessingToFinish();
        for (int i = 1; i < 40; i += 2) {
            String path = ".//tr[" + i + "]//td//span[contains(text(),'In production')]";
            if (utils.isElementPresent(By.xpath(path))) {
                waits.waitForElementToBeClickableAndClick(configurationTableBody
                        .findElement(By.xpath(".//tr[" + i + "]//td[1]//div")));
                scenarioDataContainer.putValue(configurationName, configurationTableBody.findElement(
                        By.xpath(".//tr[" + i + "]//td[3]//a")).getText());
                break;
            }
        }
    }

    public void saveUploadedConfigurationName() {
        scenarioDataContainer.putValue(configurationName, alertMessage.findElement(By.xpath(".//a"))
                .getText());
    }

    public void saveOpenedConfigurationName() {
        scenarioDataContainer.putValue(configurationName, getHeader().getText());
    }

    private void sortConfigurationTable(String columnText, String order) {
        WebElement columnHeader = driver.findElements(By.xpath("//th[contains(@class, 'sm-configurations-table')]"))
                .stream()
                .filter(column -> column.getText().trim().equals(columnText))
                .findFirst().orElseThrow(() -> new IllegalArgumentException("Column not found"));
        while (!columnHeader.findElement(By.xpath("./span[2]")).getAttribute("class").contains(order)) {
            waits.waitForElementToBeClickableAndClick(columnHeader.findElement(By.xpath("./span[2]")));
        }
    }

    public void selectFetrField(String fieldText) {
        waits.waitForElementVisibility(fetrFields);
        fetrFields.findElement(By.xpath("./li//a[text()='" + fieldText + "']")).click();
    }

    public void selectFieldFromPanel(String fieldText, String panel, String tab) {
        panel = WordUtils.capitalizeFully(panel.toUpperCase().replaceAll("FOR EACH", "")
                .replace("RECORD", "")).trim();
        String fieldsXPath = String.format("//div[@id='collapse-%s-accordion-%s']//div//ul", panel, tab);
        waits.waitForElementVisibility(By.xpath(fieldsXPath));
        WebElement field = driver.findElement(By.xpath(fieldsXPath + "//li//a[text()='" + fieldText + "']"));
        utils.moveToElement(field);
        field.click();
    }

    public void hoverOverForTheDataLabels() {
        waits.waitForElementToBeClickable(forTheDataLabel);
        utils.moveToElement(forTheDataLabel);
    }

    public void startEditing() {
        if (!getAlertMessage().contains("now editing")) {
            waits.waitForElementToBeClickableAndClick(editConfigurationButton);
            waitForProcessingToFinish();
        }
    }

    public void finishEditing() {
        waits.waitForElementToBeClickableAndClick(finishEditingButton);
        waitForProcessingToFinish();
    }

    public void goBackFromEditingToConfigurations() {
        waitForProcessingToFinish();
        waits.waitForElementToBeClickableAndClick(backToConfigurationsButton);
    }

    private void waitForProcessingToFinish() {
        try {
            waits.waitForElementVisibility(By.xpath("//div[contains(@class, 'circle-loader-container')]"), 15);
            waits.waitForElementInvisibility(By.xpath("//div[contains(@class, 'circle-loader-container')]"));
        } catch (Exception ignored) {
        }
    }

    public boolean isAnyConfigurationSelected() {
        return !utils.isElementPresent(downloadConfigurationButtonDisabled);
    }

    public CharSequence getDownloadedConfigurationArchiveName() throws Exception {
        String savedConfigurationName = scenarioDataContainer.getValue(configurationName);
        return "Configuration_"
                + savedConfigurationName.charAt(savedConfigurationName.length() - 4)
                + savedConfigurationName.charAt(savedConfigurationName.length() - 3)
                + savedConfigurationName.charAt(savedConfigurationName.length() - 2)
                + savedConfigurationName.charAt(savedConfigurationName.length() - 1)
                + ".zip";
    }

    public void uploadPreviouslyDownloadedConfiguration() throws Exception {
        waits.waitForElementInvisibility(alertMessage.findElement(By.xpath(".//a")));
        uploadConfigurationButton.click();
        String configurationPath = new File(System.getProperty("user.home") + "/Downloads/"
                + getDownloadedConfigurationArchiveName()).toString();
        uploadFileDropZone.sendKeys(configurationPath);
        waits.waitForElementToBeClickableAndClick(uploadButton);
        waitForProcessingToFinish();
    }

    public void uploadPreviouslyDownloadedConfigurationJenkins() throws Exception {
        System.out.println("RRR 003");
        waits.waitForElementInvisibility(alertMessage.findElement(By.xpath(".//a")));
        uploadConfigurationButton.click();
        String configurationPath = new File(System.getProperty("user.dir") + File.separator + "target"
                + File.separator + "download-files/" + getDownloadedConfigurationArchiveName()).toString();
        System.out.println("RRR przed sendKeys");
        uploadFileDropZone.sendKeys(configurationPath);
        System.out.println("RRR po sendKeys");
        waits.waitForElementToBeClickableAndClick(uploadButton);
        System.out.println("RRR po uploadButton");
        waitForProcessingToFinish();
    }

    public boolean isSavedConfigurationNamePresentInConfigurationsTable() throws Exception {
        waitForProcessingToFinish();
        return utils.isElementPresent(configurationTableBody.findElement(By.xpath(".//tr//td//a[text()='"
                + scenarioDataContainer.getValue(configurationName) + "']")));
    }

    public String getSavedConfigurationStatus() throws Exception {
        waitForProcessingToFinish();
        String configurationName = scenarioDataContainer.getValue(ScenarioDataContainer.Property.configurationName);
        waits.waitForElementToBeClickable(By.xpath("//td[4]"));
        return configurationTableBody.findElements(By.xpath("./tr[not(contains(@class, 'cs-detail-row collapse'))]"))
                .stream()
                .filter(row -> row.getText().contains(configurationName))
                .findFirst().orElseThrow(() -> new IllegalStateException("Configuration not found"))
                .findElement(By.xpath("./td[4]")).getText();
    }

    public boolean isButtonDisabled(String buttonText) {
        return utils.isElementPresent(By.xpath("//button[@title='" + buttonText + "'][@disabled]"));
    }

    public void copySelectedConfiguration() {
        waits.waitForElementToBeClickableAndClick(copyConfigurationButton);
        waits.waitForElementToBeClickableAndClick(copyButton);
    }

    public void createNewConfiguration() {
        waits.waitForElementToBeClickableAndClick(createConfigurationButton);
        waits.waitForElementToBeClickableAndClick(createButton);
    }

    public void downloadSelectedConfiguration() {
        waits.waitForElementToBeClickableAndClick(downloadConfigurationButton);
    }

    public void downloadSelectedConfigurationJenkins() {
        createDownloadFilesFolderIfItDoesNotExist();
        setDefaultDownloadingLocation();
        waits.waitForElementToBeClickableAndClick(downloadConfigurationButton);
        File file = new File(System.getProperty("user.dir") + File.separator + "target"
                + File.separator + "download-files");
        String absolutePath = file.getAbsolutePath();
        System.out.println("RRR path: " + absolutePath);
        downloadConfigurationButton.sendKeys(absolutePath);
        System.out.println("RRR downloadConfigurationButton clicked.");
    }

    public void createDownloadFilesFolderIfItDoesNotExist() {
        if (true) {
            File file = new File(System.getProperty("user.dir") + File.separator + "target"
                    + File.separator + "download-files");
            boolean bool = file.mkdir();
            if (bool) {
                System.out.println("RRR folder stworzony");
            }
        }
    }

    public void setDefaultDownloadingLocation() {
        String downloadFilepath = System.getProperty("user.dir") + File.separator + "target"
                + File.separator + "download-files";
        Map<String, Object> preferences = new Hashtable<String, Object>();
        preferences.put("profile.default_content_settings.popups", 0);
        preferences.put("download.prompt_for_download", "false");
        preferences.put("download.default_directory", downloadFilepath);

        // disable flash and the PDF viewer
        preferences.put("plugins.plugins_disabled", new String[]{
                "Adobe Flash Player", "Chrome PDF Viewer"});

        ChromeOptions options = new ChromeOptions();
        options.setExperimentalOption("prefs", preferences);

        DesiredCapabilities capabilities = DesiredCapabilities.chrome();
        capabilities.setCapability(CapabilityType.ACCEPT_SSL_CERTS, true);
        capabilities.setCapability(ChromeOptions.CAPABILITY, options);
    }

}