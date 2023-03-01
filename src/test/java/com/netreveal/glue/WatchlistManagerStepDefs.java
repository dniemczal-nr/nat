package com.netreveal.glue;

import com.google.common.base.Splitter;
import com.netreveal.pages.menuItems.watchlistManager.SingleLookupPage;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

//FORBEASTCORE
public class WatchlistManagerStepDefs {

    private SingleLookupPage singleLookupPage;

    @When("^I change Data Source to \"(.*)\" on Single Lookup Page$")
    public void iChangeDataSourceToOnSingleLookupPage(String dataSource) {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        singleLookupPage.changeDataSourceTo(dataSource);
    }

    @When("^I change Processing Group to \"(.*)\" on Single Lookup Page$")
    public void iChangeProcessingGroupToOnSingleLookupPage(String processingGroup) {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        singleLookupPage.changeProcessingGroupTo(processingGroup);
    }

    @When("^I enter following values to datasource fields on Single Lookup Page: \"(.*)\"$")
    public void iEnterFollowingValuesToDatasourceFieldsOnSingleLookupPage(String sMap) {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        Map<String, String> fieldsValues = Splitter.on(",").withKeyValueSeparator(":").split(sMap);
        singleLookupPage.enterValuesToDataSourceFields(fieldsValues);
    }

    @When("^I process values without storing alerts on Single Lookup Page$")
    public void iProcessValuesWithoutStoringAlertsOnSingleLookupPage() {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        singleLookupPage.selectStoreAlertOptionAndPerform("No");
    }

    @Then("^I assert that at least one alert was created on Single Lookup Page$")
    public void iAssertThatAtLeastOneAlertWasCreatedOnSingleLookupPage() {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        assertThat(singleLookupPage.getNumberOfCreatedAlerts()).isGreaterThan(0);
    }

    @Then("I assert that following value is contained in Matches column on Single Lookup Page {string}")
    public void iAssertThatFollowingValueIsContainedInMatchesColumnOnSingleLookupPage(
            String expectedHighlightedValue) {
        singleLookupPage = SingleLookupPage.initSingleLookupPage();
        assertThat(singleLookupPage.isValueVisibleInMatchesColumn(expectedHighlightedValue, "subject_name"))
                .isTrue();
    }
}