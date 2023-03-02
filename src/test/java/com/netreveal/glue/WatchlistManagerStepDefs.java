package com.netreveal.glue;

import com.google.common.base.Splitter;
import com.netreveal.pages.menuItems.watchlistManager.AdHocLookupPage;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

//FORBEASTCORE
public class WatchlistManagerStepDefs {

    private AdHocLookupPage adHocLookupPage;

    @When("^I change Data Source to \"(.*)\" on Ad Hoc Lookup Page$")
    public void iChangeDataSourceToOnAdHocLookupPage(String dataSource) {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        adHocLookupPage.changeDataSourceTo(dataSource);
    }

    @When("^I change Processing Group to \"(.*)\" on Ad Hoc Lookup Page$")
    public void iChangeProcessingGroupToOnAdHocLookupPage(String processingGroup) {
        adHocLookupPage = adHocLookupPage.initAdHocLookupPage();
        adHocLookupPage.changeProcessingGroupTo(processingGroup);
    }

    @When("^I enter following values to datasource fields on Ad Hoc Lookup Page: \"(.*)\"$")
    public void iEnterFollowingValuesToDatasourceFieldsOnAdHocLookupPage(String sMap) {
        adHocLookupPage = adHocLookupPage.initAdHocLookupPage();
        Map<String, String> fieldsValues = Splitter.on(",").withKeyValueSeparator(":").split(sMap);
        adHocLookupPage.enterValuesToDataSourceFields(fieldsValues);
    }

    @When("I click first Alert Icon in result table on Ad Hoc Lookup Page")
    public void iClickFirstAlertIconInResultTableOnAdHocLookupPage() {
        adHocLookupPage = adHocLookupPage.initAdHocLookupPage();
        adHocLookupPage.openFirstGeneratedAlertPopUp();

    }

    @When("I process values {string} storing alerts on Ad Hoc Lookup Page")
    public void iProcessValuesWithoutStoringAlertsOnAdHocLookupPage(String with) {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        if (with.equals("with")) {
            adHocLookupPage.selectStoreAlertOptionAndPerform("Yes");
        } else {
            adHocLookupPage.selectStoreAlertOptionAndPerform("No");
        }
    }

    @Then("^I assert that at least one alert was created on Ad Hoc Lookup Page$")
    public void iAssertThatAtLeastOneAlertWasCreatedOnAdHocLookupPage() {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        assertThat(adHocLookupPage.getNumberOfCreatedAlerts()).isGreaterThan(0);
    }

    @Then("I assert that I see the Alert link on List Of Alerts on Ad Hoc Lookup Page")
    public void iAssertThatISeeTheAlertLinkOnListOfAlertsOnAdHocLookupPage() {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        assertThat(adHocLookupPage.isAlertLinkVisibleOnListOfAlertsPopup()).isTrue();
    }

    @Then("I assert that value {string} is contained in Matches column on Ad Hoc Lookup Page")
    public void iAssertThatValueIsContainedInMatchesColumnOnAdHocLookupPage(
            String expectedHighlightedValue) {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        assertThat(adHocLookupPage.isValueVisibleInMatchesColumn(expectedHighlightedValue, "subject_name"))
                .isTrue();
    }
}