package com.netreveal.pages.menuItems.cdd.scenarioManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class CddConfigurationPage extends CommonNetRevealPage<CddConfigurationPage> {
    public static CddConfigurationPage initCddConfigurationPage() {
        return new CddConfigurationPage().get();
    }

    //tabs
    @FindBy(xpath = "//div[contains(@class, 'cs-combi-tabs')]//a[contains(@title, 'Data Labels')]")
    private WebElement dataLabelsTab;

    @FindBy(xpath = "//div[contains(@class, 'cs-combi-tabs')]//a[contains(@title, 'Profiling')]")
    private WebElement profilingTab;

    @FindBy(xpath = "//div[contains(@class, 'cs-combi-tabs')]//a[contains(@title, 'Models')]")
    private WebElement modelsTab;

    @FindBy(xpath = "//div[contains(@class, 'cs-combi-tabs')]//a[contains(@title, 'Detection')]")
    private WebElement detectionTab;

    @FindBy(xpath = "//div[contains(@class, 'cs-combi-tabs')]//a[contains(@title, 'Parameters')]")
    private WebElement parametersTab;

    @FindBy(xpath = "//div[contains(@class, 'cs-combi-tabs')]//a[contains(@title, 'Overview')]")
    private WebElement overviewTab;

    @FindBy(xpath = "//h1")
    private WebElement configurationHeader;

    public void clickTabWithName(String tabName) {
        switch (tabName.toLowerCase()) {
            case "data label":
                waits.waitForElementToBeClickableAndClick(dataLabelsTab);
                break;
            case "profiling":
                waits.waitForElementToBeClickableAndClick(profilingTab);
                break;
            case "models":
                waits.waitForElementToBeClickableAndClick(modelsTab);
                break;
            case "detection":
                waits.waitForElementToBeClickableAndClick(detectionTab);
                break;
            case "parameters":
                waits.waitForElementToBeClickableAndClick(parametersTab);
                break;
            case "overview":
                waits.waitForElementToBeClickableAndClick(overviewTab);
                break;
            default:
                Assert.fail("Tab not found");
                break;
        }
    }

    public void checkPresenceOfDataFieldInQueryBuilder(String dataField) {
        String xpath = String.format("//li//button[contains(@title, '%s')]//span[contains(text(), '%s')]",dataField,
                dataField);
        waits.waitForElementVisibility(By.xpath(xpath));
    }

    public void getConfigurationNumber() {
        //Configuration header is visible from the previous page as well, so waiting for that element causing
        //choosing wrong header. dataLabelsTab is characteristic for this page only.
        waits.waitForElementVisibility(dataLabelsTab);
        String headerText = configurationHeader.getText();
        String[] headerTextArray = headerText.split(" ");
        String configurationNumber = headerTextArray[headerTextArray.length - 1];
        scenarioDataContainer.putValue("cddConfCurrentlyInProdNum", configurationNumber);
    }

    public void checkIfScenariosAreOnOrOff(List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            String ariaChecked;
            if (value.equals("on")) {
                ariaChecked = "true";
            } else {
                ariaChecked = "false";
            }
            String xpath = String.format("//span[contains(text(), '%s')]//following-sibling::input[@aria-checked='%s']",
                    field, ariaChecked);
            waits.waitForElementVisibility(By.xpath(xpath));
        }
    }
}
