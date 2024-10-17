package com.netreveal.pages.menuItems.scenarioManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.junit.Assert;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ConfigurationPage extends CommonNetRevealPage<ConfigurationPage> {
    public static ConfigurationPage initConfigurationPage() {
        return new ConfigurationPage().get();
    }

    //tabs
    @FindBy(xpath = ("//div[contains(@class, 'cs-combi-tabs')]//a[contains(@title, 'Data Labels')]"))
    private WebElement dataLabelsTab;

    @FindBy(xpath = ("//div[contains(@class, 'cs-combi-tabs')]//a[contains(@title, 'Profiling')]"))
    private WebElement profilingTab;

    @FindBy(xpath = ("//div[contains(@class, 'cs-combi-tabs')]//a[contains(@title, 'Models')]"))
    private WebElement modelsTab;

    @FindBy(xpath = ("//div[contains(@class, 'cs-combi-tabs')]//a[contains(@title, 'Detection')]"))
    private WebElement detectionTab;

    @FindBy(xpath = ("//div[contains(@class, 'cs-combi-tabs')]//a[contains(@title, 'Parameters')]"))
    private WebElement parametersTab;

    @FindBy(xpath = ("//div[contains(@class, 'cs-combi-tabs')]//a[contains(@title, 'Overview')]"))
    private WebElement overviewTab;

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

    //    @Then("^I assert that scenario with name: \"([^\"]*)\" is \"([on|off]*)\" on Configuration Page$")
    //    public void iAssertThatScenarioWithNameIsOnOffOnConfigurationPage(String scenarioName, String status) {
    //        String ariaChecked;
    //        if (status.equals("on")) {
    //            ariaChecked = "true";
    //        } else {
    //            ariaChecked = "false";
    //        }
    //        String xpath = String.format("//span[contains(text(), '%s')]//following-sibling::input[@aria-checked='%s']",
    //                scenarioName, ariaChecked);
    //        utils.waitForElementVisibility(By.xpath(xpath));
    //    }
}
