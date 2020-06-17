package com.netreveal.pages.menuItems.scenarioManagerAmlSuspiciousActivity;

import com.netreveal.pages.CommonNetRevealPage;
import org.apache.commons.lang.WordUtils;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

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

    @FindBy(xpath = "//i[contains(@class,'copy')]")
    private WebElement copyConfigurationButton;

    @FindBy(xpath = "//span[contains(text(),'Create copy')]")
    private WebElement createCopyButton;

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

    @FindBy(xpath = "//div[contains(@class, 'file-drop-zone')]")
    private WebElement uploadFileDropZone;

    @FindBy(xpath = "//span[text()='Upload']")
    private WebElement popUpUploadButton;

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

    public String getScenarioAppliesToDataLabels() {
        waits.waitForElementVisibility(scenarioAppliesToDataLabels);
        return scenarioAppliesToDataLabels.getText().trim();
    }

    public String getHoveredForTheDataLabel() {
        waits.waitForElementVisibility(hoveredForTheDataLabel);
        return hoveredForTheDataLabel.getText().trim();
    }

    public String getSmStatusMessage() {
        waits.waitForElementVisibility(smStatusMessage);
        return smStatusMessage.getText();
    }

    public String getAlertMessage() {
        String xPath = "//div[contains(@class, 'alert')]";
        waits.waitForElementVisibility(By.xpath(xPath));
        return driver.findElement(By.xpath(xPath)).getText();
    }

    public void openTab(String tab) {
        String xPath = "//a[@title='" + tab + "']";
        waits.waitForElementVisibility(By.xpath(xPath));
        driver.findElement(By.xpath(xPath)).click();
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

    private void selectConfigurationInProduction() {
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

    public void selectFirstDisplayedConfiguration() {
        waitForProcessingToFinish();
        waits.waitForElementToBeClickableAndClick(configurationTableBody
                .findElement(By.xpath(".//tr[1]//td[1]//div")));
    }

    public void saveFirstConfigurationName() {
        waitForProcessingToFinish();
        scenarioDataContainer.putValue(configurationName, configurationTableBody.findElement(
                By.xpath(".//tr[1]//td[3]/a")).getText());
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
        waits.waitForElementVisibility(hoveredForTheDataLabel, 20);
    }

    public void startEditing() {
        if (!getAlertMessage().contains("now editing")) {
            waits.waitForElementToBeClickableAndClick(editConfigurationButton);
            waitForProcessingToFinish();
        }
    }

    public void finishEditing() {
        waitForProcessingToFinish();
        if (utils.isElementPresent(finishEditingButton)) {
            waits.waitForElementToBeClickableAndClick(finishEditingButton);
            waitForProcessingToFinish();
        }
    }

    public void goBackFromEditingToConfigurations() {
        waits.waitForElementToBeClickableAndClick(backToConfigurationsButton);
    }

    public void copyCopyConfigurationInProduction() {
        waits.waitForElementVisibility(configurationTableBody);
        selectConfigurationInProduction();
        waits.waitForElementToBeClickableAndClick(copyConfigurationButton);
        waits.waitForElementToBeClickableAndClick(createCopyButton);
        waitForProcessingToFinish();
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

    public void downloadConfiguration() {
        waits.waitForElementToBeClickableAndClick(downloadConfigurationButton);
    }

    public void uploadPreviouslyDownloadedConfiguration() throws Exception {
        //waits.waitForElementToBeClickableAndClick(uploadConfigurationButton);
        waits.waitForElementToBeClickable(uploadConfigurationButton);
        String currentUser = System.getProperty("user.name");
        String savedConfigurationName = scenarioDataContainer.getValue(configurationName);
        //path do sprawdzenia najpierw, bo moze byc inaczej na innym servie
        String downloadedFilePath = "D:\\Users\\" + currentUser + "\\Downloads\\Configuration_"
                + savedConfigurationName.charAt(savedConfigurationName.length() - 4)
                + savedConfigurationName.charAt(savedConfigurationName.length() - 3)
                + savedConfigurationName.charAt(savedConfigurationName.length() - 2)
                + savedConfigurationName.charAt(savedConfigurationName.length() - 1)
                + ".zip";

        System.out.println(downloadedFilePath);

        //dowiedziec sie gdzie ten sendkeys ma isc
        //        uploadFileDropZone.sendKeys(downloadedFilePath);
        uploadConfigurationButton.sendKeys(downloadedFilePath);
        waits.waitForElementToBeClickableAndClick(popUpUploadButton);
    }
}
