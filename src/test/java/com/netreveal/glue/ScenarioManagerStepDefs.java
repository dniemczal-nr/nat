package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;

import java.util.Arrays;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class ScenarioManagerStepDefs extends BasePage<ScenarioManagerStepDefs> {
    private final GenericStepDefs genericStep;
    public Utils utils;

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
     * It validates if scenario applies to the proper org units
     * @param firstElement - it helps to navigate correct xpath
     * @param orgUnit - orgUnit, which presence we want to validate
     */
    @Then("^I see org unit: \"([^\"]*)\" with first element: \"([^\"]*)\" on the list$")
    public void iSeeOrgUnitWithFirstElementOnTheList(String firstElement, String orgUnit) {
        String xpath = "//span[contains(text(), '" + firstElement + "')]";
        String [] orgUnitsSplit = driver.findElement(By.xpath(xpath)).getText().split("\\s+");
        List orgUnits = Arrays.asList(orgUnitsSplit);
        assertThat(orgUnits.contains(orgUnit)).isTrue();
    }

    /**
     * Method iSeeOrgUnitWithFirstElementOnTheList(String firstElement, String orgUnit) present on
     * datatable. Usage:
     * | FIRST ELEMENT | ORGUNIT |
     * | PBNO          | PBNO    |
     * | PBNO          | PBDK    |
     */
    @Then("^I see following org units on the list$")
    public void iSeeFollowingOrgUnitsOnTheList(List<Map<String, String>> valueList) {
        for (Map<String, String> valueRow : valueList) {
            iSeeOrgUnitWithFirstElementOnTheList(valueRow.get("FIRST ELEMENT"), valueRow.get("ORGUNIT"));
        }
    }
}

