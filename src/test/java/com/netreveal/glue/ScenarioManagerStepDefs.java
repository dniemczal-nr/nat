package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.pages.menuItems.scenarioManager.ScenarioManagerPage;
import com.netreveal.support.Utils;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import static com.google.common.truth.Truth.assertThat;

import java.util.List;
import java.util.Map;

public class ScenarioManagerStepDefs extends BasePage<ScenarioManagerStepDefs> {
    private final GenericStepDefs genericStep;
    public Utils utils;
    public ScenarioManagerPage scenarioManagerPage;

    public ScenarioManagerStepDefs(Utils utils) {
        this.utils = utils;
        this.genericStep = new GenericStepDefs(utils);
    }

    /**
     * It clicks on the first link, where configuration is in production
     */
    @When("^I click on first configuration in production$")
    public void iClickOnFirstConfigurationInProduction() {
        String xpath = "//span[text()='In production']//ancestor::span//ancestor::td//preceding-sibling::td[1]//a";
        utils.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();
    }

    /**
     * It checks if particular scenario is on or off on Configuration Page
     */
    @Then("^I assert that scenario with name: \"([^\"]*)\" is \"([on|off]*)\" on Configuration Page$")
    public void iAssertThatScenarioWithNameIsOnOffOnConfigurationPage(String scenarioName, String status) {
        String ariaChecked;
        if (status.equals("on")) {
            ariaChecked = "true";
        } else {
            ariaChecked = "false";
        }
        String xpath = String.format("//span[contains(text(), '%s')]//following-sibling::input[@aria-checked='%s']",
                scenarioName, ariaChecked);
        utils.waitForElementVisibility(By.xpath(xpath));
    }

    /**
     * It validates if scenario applies to the proper org units
     *
     * @param orgUnit - orgUnit, which presence we want to validate
     */
    @Then("^I see org unit: \"([^\"]*)\" on the list$")
    public void iSeeOrgUnitOnTheList(String orgUnit) {
        String xpath = String.format(".//*[contains(text(),'%s')]", orgUnit);
        utils.waitForElementVisibility(By.xpath(xpath));
    }

    /**
     * Method iSeeOrgUnitOnTheList(String orgUnit) present on
     * datatable. Usage:
     * | ORGUNIT |
     * | PBNO    |
     * | PBDK    |
     */
    @Then("^I see following org units on the list$")
    public void iSeeFollowingOrgUnitsOnTheList(List<Map<String, String>> valueList) {
        for (Map<String, String> valueRow : valueList) {
            iSeeOrgUnitOnTheList(valueRow.get("ORGUNIT"));
        }
    }

    /**
     * Method for validation if particular scenario is not visible on Detection tab on configuration in production
     * page.
     */
    @Then("^I do not see scenario: \"([^\"]*)\" on the list on configuration in production page$")
    public void iDoNotSeeScenarioOnTheListOnConfigationInProductionPage(String scenarioName) {
        scenarioManagerPage = ScenarioManagerPage.initScenarioManagerPage();
        assertThat(scenarioManagerPage.getScenarioList().contains(scenarioName)).isFalse();
    }
}

