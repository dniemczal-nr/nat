package com.netreveal.glue;

import com.google.common.base.Splitter;
import com.netreveal.pages.menuItems.watchlistManager.AdHocLookupPage;
import com.netreveal.pages.menuItems.watchlistManager.Lists.ListsPage;
import com.netreveal.pages.menuItems.watchlistManager.administration.DataSourceChecksPage;
import com.netreveal.pages.menuItems.watchlistManager.administration.ModelRepositoryPage;
import com.netreveal.pages.menuItems.watchlistManager.processing.BatchProcessingFirstPage;
import com.netreveal.pages.menuItems.watchlistManager.processing.BatchProcessingSecondPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Utils;
import com.util.Config;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.io.File;
import java.io.IOException;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class WatchlistManagerStepDefs {

    private AdHocLookupPage adHocLookupPage;
    private ModelRepositoryPage modelRepositoryPage;
    private DataSourceChecksPage dataSourceChecksPage;
    private BatchProcessingFirstPage batchProcessingFirstPage;
    private BatchProcessingSecondPage batchProcessingSecondPage;

    private ListsPage listsPage;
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

    @When("^I attach batchwatch file with name \"(.*)\" on Batch Processing First Page$")
    public void iAttachBatchwatchFileWithNameOnBatchProcessingFirstPage(String fileName) throws IOException {
        batchProcessingFirstPage = BatchProcessingFirstPage.initBatchProcessingFirstPage();
        batchProcessingFirstPage.addFileForBatchProcessing(fileName);
    }

    @Then("^I assert that batchwatch data is loaded correctly using datatable on Batch Processing Second Page$")
    public void iAssertThatBatchwatchDataIsLoadedCorrectlyUsingDatatableOnBatchProcessingSecondPage(
            DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        batchProcessingSecondPage = BatchProcessingSecondPage.initBatchProcessingSecondPage();
        batchProcessingSecondPage.presentValuesOfBatchProcessing(list);
    }

    @When("^I select data source \"(.*)\" on Data Source Checks Page$")
    public void iSelectDataSourceOnDataSourceChecksPage(String dataSource) {
        dataSourceChecksPage = DataSourceChecksPage.initDataSourceChecks();
        dataSourceChecksPage.selectDataSource(dataSource);
    }

    @When("^I click on filtered list link on List Page$")
    public void iClickOnFilteredListLinkOnListPage() {
        listsPage = ListsPage.initListsPage();
        listsPage.clickOnListLink();
    }

    @When("^I click on Rebuild Indexes button on List Page$")
    public void iClickOnRebuildIndexesButtonOnListPage() {
        listsPage = ListsPage.initListsPage();
        listsPage.clickOnRebuildIndexesButton();
    }

    @When("^I confirm rebuilding indexes on List Page$")
    public void iConfirmRebuildingIndexesOnListPage() {
        listsPage = ListsPage.initListsPage();
        listsPage.confirmRebuildingIndexes();
    }

    @When("^I enter following values to datasource fields on Ad Hoc Lookup Page: \"(.*)\"$")
    public void iEnterFollowingValuesToDatasourceFieldsOnAdHocLookupPage(String sMap) {
        adHocLookupPage = adHocLookupPage.initAdHocLookupPage();
        Map<String, String> fieldsValues = Splitter.on(",").withKeyValueSeparator(":").split(sMap);
        adHocLookupPage.enterValuesToDataSourceFields(fieldsValues);
    }

    @When("^I enter following values to list table on List Page: \"(.*)\"$")
    public void iEnterFollowingValuesToListTableOnListPage(String sMap) throws InterruptedException {
        listsPage = ListsPage.initListsPage();
        Map<String, String> fieldsValues = Splitter.on(",").withKeyValueSeparator(":").split(sMap);
        listsPage.addValuesToTheListIfItIsEmpty(fieldsValues);
    }

    @When("I click first Alert Icon in result table on Ad Hoc Lookup Page")
    public void iClickFirstAlertIconInResultTableOnAdHocLookupPage() {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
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

    @When("I create Snapshot with name {string} and remember model name on Model Repository Page")
    public void iCreateSnapshotWithNameAndRememberModelNameOnModelRepositoryPage(String snapshotName) {
        modelRepositoryPage = ModelRepositoryPage.initModelRepositoryPage();
        modelRepositoryPage.clickCreateSnapshotButton();
        String testText = utils.getTextWithUniqueTimestamp(snapshotName);
        scenarioDataContainer.putValue("modelName", testText);
        modelRepositoryPage.fillModelNameTextFieldInCreateSnapshotPopup(testText);
        modelRepositoryPage.fillDescriptionTextFieldInCreateSnapshotPopup("Description: " + testText);
        modelRepositoryPage.clickSaveButtonInCreationPopup();
    }

    @When("I create Processing Group with name {string} on Model Repository Page")
    public void iCreateProcessingGroupWithNameOnModelRepositoryPage(String processingGroupName) {
        modelRepositoryPage = ModelRepositoryPage.initModelRepositoryPage();
        modelRepositoryPage.clickCreateProcessingGroupButton();
        String testText = utils.getTextWithUniqueTimestamp("Test");
        modelRepositoryPage.fillProcessingGroupNameField(processingGroupName);
        modelRepositoryPage.fillProcessingGroupDescriptionTextField("Processing group for 2nd node (created by "
                + testText + ")");
        modelRepositoryPage.clickSaveButtonInCreationPopup();
    }

    @Then("I publish first Processing Group choosing remembered model on Model Repository Page")
    public void iPublishFirstProcessingGroupWithRememberedModelOnModelRepositoryPage() {
        modelRepositoryPage = ModelRepositoryPage.initModelRepositoryPage();
        boolean isPublished = false;
        int attempts = 300;
        while (!isPublished && attempts > 0) {
            modelRepositoryPage.waitFor("1");
            isPublished = modelRepositoryPage.publishModelToFirstProcessingGroup(
                    scenarioDataContainer.getValue("modelName"));
            if (!isPublished) {
                modelRepositoryPage.logThatPublicationIsNotDone(--attempts,
                        scenarioDataContainer.getValue("modelName"));
            }
        }
    }

    @Then("I publish {string} Processing Group with remembered model on Model Repository Page")
    public void iPublishProcessingGroupWithRememberedModelOnModelRepositoryPage(String processingGroupName) {
        modelRepositoryPage = ModelRepositoryPage.initModelRepositoryPage();
        boolean isPublished = false;
        int attempts = 300;
        while (!isPublished && attempts > 0) {
            modelRepositoryPage.waitFor("1");
            isPublished = modelRepositoryPage.publishModelToProcessingGroup(
                    scenarioDataContainer.getValue("modelName"), processingGroupName);
            if (!isPublished) {
                modelRepositoryPage.logThatPublicationIsNotDone(--attempts,
                        scenarioDataContainer.getValue("modelName"));
            }
        }
    }

    @Then("^I assert that at least one alert was created on Ad Hoc Lookup Page$")
    public void iAssertThatAtLeastOneAlertWasCreatedOnAdHocLookupPage() {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        assertThat(adHocLookupPage.getNumberOfCreatedAlerts()).isGreaterThan(0);
    }

    @Then("^I assert that no alerts were created on Ad Hoc Lookup Page$")
    public void iAssertThaNoAlertsWereCreatedOnAdHocLookupPage() {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        assertThat(adHocLookupPage.getNumberOfCreatedAlerts()).isEqualTo(0);
    }

    @Then("I assert that I see the Alert link on List Of Alerts on Ad Hoc Lookup Page")
    public void iAssertThatISeeTheAlertLinkOnListOfAlertsOnAdHocLookupPage() {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        assertThat(adHocLookupPage.isAlertLinkVisibleOnListOfAlertsPopup()).isTrue();
    }

    @Then("I assert that I do not see the Alert link on List Of Alerts on Ad Hoc Lookup Page")
    public void iAssertThatIDoNotSeeTheAlertLinkOnListOfAlertsOnAdHocLookupPage() {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        assertThat(adHocLookupPage.isAlertLinkVisibleOnListOfAlertsPopup()).isFalse();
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

    @When("I upload Standard List with name {string} and choose load method {string} on Lists Page")
    public void iImportStandardListWithNameOnListPage(String standardListName, String loadMethod) {
        listsPage = ListsPage.initListsPage();
        String listFileLocalPath = Config.getStandardListsFolderPath() + File.separator + standardListName;
        listsPage.passListFileUsingChooseFileButton(listFileLocalPath);
        listsPage.chooseListLoadMethod(loadMethod);
    }
}