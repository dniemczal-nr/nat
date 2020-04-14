package com.netreveal.pages.menuItems.scenarioManagerAMLSuspiciousActivity;

import com.netreveal.pages.CommonNetRevealPage;
import org.apache.commons.lang.WordUtils;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;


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

    @FindBy(xpath = "//div[contains(@class, 'circle-loader-container')]")
    private WebElement processingContainer;

    @FindBy(xpath = "//div[@id=\"collapse-Transaction-accordion-Profiling\"]//div//ul")
    private WebElement fetrFields;

    @FindBy(xpath = "//div[contains(@class, 'alert')]")
    private WebElement alertMessage;

    public static AmlScenarioManagerPage initScenarioManagerPage() {
        return new AmlScenarioManagerPage().get();
    }

    public String getForTheDataLabel() {
        waits.waitForElementVisibility(forTheDataLabel);
        return forTheDataLabel.getText().trim();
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
        waits.waitForElementVisibility(alertMessage);
        return alertMessage.getText();
    }

    public void openTab(String tab) {
        String xpath = "//a[@title='" + tab + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        System.out.println(xpath);
        driver.findElement(By.xpath(xpath)).click();
    }

    public void openPanelOnTab(String panel, String tab) {
        panel = WordUtils.capitalizeFully(panel.toUpperCase().replaceAll("FOR EACH", "").replace("RECORD", "")).trim();
        String xPath = String.format("//a[@aria-controls='collapse-%s-accordion-%s']", panel, tab);
        waits.waitForElementVisibility(By.xpath(xPath));
        System.out.println(xPath);
        driver.findElement(By.xpath(xPath)).click();
    }

    public void openConfigurationInProduction() {
        for (int i = 0; i < 5; i++) {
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

    public void selectFetrField(String fieldText) {
        waits.waitForElementVisibility(fetrFields);
        fetrFields.findElement(By.xpath("./li//a[text()='" + fieldText + "']")).click();
    }

    public void selectFieldFromPanel(String fieldText, String panel, String tab) {
        panel = WordUtils.capitalizeFully(panel.toUpperCase().replaceAll("FOR EACH", "").replace("RECORD", "")).trim();
        String fieldsXPath = String.format("//div[@id=\"collapse-%s-accordion-%s\"]//div//ul", panel, tab);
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
}
