package com.netreveal.glue;

import com.google.common.base.Splitter;
import com.netreveal.pages.menuItems.watchlistManager.AdHocLookupPage;
import com.netreveal.pages.menuItems.watchlistManager.administration.ModelRepositoryPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Utils;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

//FORBEASTCORE
public class WatchlistManagerStepDefs {

    private AdHocLookupPage adHocLookupPage;
    private ModelRepositoryPage modelRepositoryPage;
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private Utils utils = new Utils();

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

    @When("I Create Snapshot and remember model name on Model Repository Page")
    public void iCreateSnapshotAndRememberModelNameOnModelRepositoryPage() {
        modelRepositoryPage = ModelRepositoryPage.initModelRepositoryPage();
        modelRepositoryPage.clickCreateSnapshotButton();
        String testText = utils.getTextWithUniqueTimestamp("BEAST");
        scenarioDataContainer.putValue("modelName", testText);
        modelRepositoryPage.fillModelNameTextFieldInCreateSnapshotPopup(testText);
        modelRepositoryPage.fillDescriptionTextFieldInCreateSnapshotPopup("Description: " + testText);
        modelRepositoryPage.clickSaveButtonInCreateSnapshotPopup();
    }

    @Then("I publish Processing Group with remembered model from first row on Model Repository Page")
    public void iPublishProcessingGroupWithRememberedModelFromFirstRowOnModelRepositoryPage() {
        modelRepositoryPage = ModelRepositoryPage.initModelRepositoryPage();
        boolean isPublished = false;
        int attempts = 300;
        while (!isPublished && attempts > 0) {
            modelRepositoryPage.waitFor("1");
            isPublished = modelRepositoryPage.publishModelToProcessingGroup(
                    scenarioDataContainer.getValue("modelName"));
            if (!isPublished) {
                modelRepositoryPage.logThatPublicationIsNotDone(--attempts);
            }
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

    @Then("I assert that Workflow completion success message is visible on Model Repository Page")
    public void iAssertThatWorkflowCompletionSuccessMessageIsVisibleOnModelRepositoryPage() {
        modelRepositoryPage = ModelRepositoryPage.initModelRepositoryPage();
        assertThat(modelRepositoryPage.isActionCompletedMessageVisible()).isTrue();
    }
}