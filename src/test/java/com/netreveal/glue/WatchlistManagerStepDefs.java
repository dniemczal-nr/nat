package com.netreveal.glue;

import com.netreveal.pages.menuItems.watchlistManager.AdHocLookupPage;
import com.netreveal.pages.menuItems.watchlistManager.Lists.ListsPage;
import com.netreveal.pages.menuItems.watchlistManager.SendTestMessageWlmPage;
import com.netreveal.pages.menuItems.watchlistManager.administration.ModelRepositoryPage;
import com.netreveal.pages.menuItems.watchlistManager.MatchExclusion.MatchExclusionPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Utils;
import com.netreveal.support.glue.Generic;
import com.util.Config;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.WebElement;

import java.io.File;
import java.util.List;

import static com.google.common.truth.Truth.assertThat;

public class WatchlistManagerStepDefs {

    private AdHocLookupPage adHocLookupPage;
    private ModelRepositoryPage modelRepositoryPage;

    private ListsPage listsPage;
    private final ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private final Utils utils = new Utils();
    private SendTestMessageWlmPage sendTestMessageWlmPage;

    @When("^I change Data Source to \"(.*)\" on Ad Hoc Lookup Page$")
    public void iChangeDataSourceToOnAdHocLookupPage(String dataSource) {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        adHocLookupPage.changeDataSourceTo(dataSource);
    }

    @When("^I change the data source on test message screen to \"([^\"]+)\"$")
    public void iChangeTheDataSourceOnTestMessageScreenTo(String dataSource) {
        sendTestMessageWlmPage = SendTestMessageWlmPage.initSendTestMessageWlmPage();
        sendTestMessageWlmPage.selectDataSourceDropdown(dataSource);
    }

    @When("^I submit the test message wlm$")
    public void iSubmitTheTestMessageWlm() {
        sendTestMessageWlmPage = SendTestMessageWlmPage.initSendTestMessageWlmPage();
        sendTestMessageWlmPage.clickSubmitButton();
    }

    @Then("I read and remember all of the parsed fields")
    public void iReadAndRememberAllOfTheParsedFields() {
        sendTestMessageWlmPage = SendTestMessageWlmPage.initSendTestMessageWlmPage();
        sendTestMessageWlmPage.readAndRememberAllParsedFields();
    }

    @When("^I change Processing Group to \"(.*)\" on Ad Hoc Lookup Page$")
    public void iChangeProcessingGroupToOnAdHocLookupPage(String processingGroup) {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        adHocLookupPage.changeProcessingGroupTo(processingGroup);
    }

    @When("^I enter following values to datasource fields on Ad Hoc Lookup Page: \"(.*)\"$")
    public void iEnterFollowingValuesToDatasourceFieldsOnAdHocLookupPage(String sMap) {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        adHocLookupPage.enterDatasourceFieldsFromString(sMap);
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

    @When("I upload Standard List with name {string} and choose load method {string} on Lists Page")
    public void iImportStandardListWithNameOnListPage(String standardListName, String loadMethod) {
        listsPage = ListsPage.initListsPage();
        String listFileLocalPath = Config.getStandardListsFolderPath() + File.separator + standardListName;
        listsPage.passListFileUsingChooseFileButton(listFileLocalPath);
        listsPage.chooseListLoadMethod(loadMethod);
    }

    @Then("I confirm the table under this id: {string} has following structure:")
    public void iConfirmTheTableUnderThisIdHasFollowingStructure(String containerLocator, DataTable expectedStructure) {
        utils.validateTreeContainer(containerLocator);
        List<List<String>> structureRows = expectedStructure.asLists(String.class);
        Generic generic = new Generic(utils);
        generic.validateTreeNodeStructure(containerLocator, structureRows);
        utils.checkTreeJavaScriptInitialization(containerLocator);
        System.out.println("Successfully validated tree structure for container: " + containerLocator);
    }

    @Then("I find element in List Groups table with column {string} and value {string}")
    public void iFindElementInListGroupsTableWithColumnAndValue(String columnName, String value) {
        listsPage = ListsPage.initListsPage();
        String columnClass = listsPage.getColumnClassByName(columnName);
        String xpath = listsPage.getListGroupsTableXpath(columnClass, value);
        List<WebElement> elements = utils.findElementsWithDiagnostics(xpath, columnClass, value);
        utils.assertElementsFound(xpath, columnName, value, elements);
        assertThat(elements.size()).isGreaterThan(0);
    }

    @When("I open first available alert on Match Exclusion screen")
    public void iClickFirstAvailableAlertOnExclusionScreen() {
        MatchExclusionPage matchExclusionPage = MatchExclusionPage.initMatchExclusionPage();
        matchExclusionPage.openFirstAlert();
    }

    @When("I filter Match Exclusions by text: {string}")
    public void iFilterMatchExclusionsByText(String exclusionText) {
        MatchExclusionPage matchExclusionPage = MatchExclusionPage.initMatchExclusionPage();
        matchExclusionPage.filterByExclusionText(exclusionText);
    }

    @When("I filter Match Exclusions by date range {string} to {string} and text {string}")
    public void iFilterMatchExclusionsByDateRangeAndText(String dateFrom, String dateTo, String exclusionText) {
        MatchExclusionPage matchExclusionPage = MatchExclusionPage.initMatchExclusionPage();
        matchExclusionPage.filterByDateRangeAndExclusionText(dateFrom, dateTo, exclusionText);
    }

    @When("I reset filters on Match Exclusion screen")
    public void iResetFiltersOnMatchExclusionScreen() {
        MatchExclusionPage matchExclusionPage = MatchExclusionPage.initMatchExclusionPage();
        matchExclusionPage.resetFilters();
    }

    @Then("I verify Match Exclusion results are displayed")
    public void iVerifyMatchExclusionResultsAreDisplayed() {
        MatchExclusionPage matchExclusionPage = MatchExclusionPage.initMatchExclusionPage();
        matchExclusionPage.waitForResultsToLoad();
        assertThat(matchExclusionPage.isDataTableVisible()).isTrue();
        assertThat(matchExclusionPage.getNumberOfRecords()).isGreaterThan(0);
    }

    @Then("I verify there are {int} Match Exclusion records")
    public void iVerifyThereAreMatchExclusionRecords(int expectedCount) {
        MatchExclusionPage matchExclusionPage = MatchExclusionPage.initMatchExclusionPage();
        int actualCount = matchExclusionPage.getNumberOfRecords();
        assertThat(actualCount).isEqualTo(expectedCount);
    }

    @Then("I click alert number {int} on Match Exclusion screen")
    public void iClickAlertNumberOnMatchExclusionScreen(int alertIndex) {
        MatchExclusionPage matchExclusionPage = MatchExclusionPage.initMatchExclusionPage();
        matchExclusionPage.openAlertByIndex(alertIndex);
    }
}
