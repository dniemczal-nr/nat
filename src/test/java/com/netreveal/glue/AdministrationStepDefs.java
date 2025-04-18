package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.pages.menuItems.administration.authentication.*;
import com.netreveal.pages.menuItems.administration.authorisation.*;
import com.netreveal.pages.menuItems.administration.configManagement.*;
import com.netreveal.pages.menuItems.administration.operations.LockManagerPage;
import com.netreveal.pages.menuItems.administration.queuingAndRouting.ManageExpressionPage;
import com.netreveal.pages.menuItems.administration.queuingAndRouting.ManageQueuesPage;
import com.netreveal.pages.menuItems.administration.queuingAndRouting.ManageSubscribersPage;
import com.netreveal.pages.menuItems.administration.scheduler.*;
import com.netreveal.support.*;
import com.netreveal.support.helperRecords.*;
import com.netreveal.support.pages.*;
import com.util.*;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.*;

import java.io.IOException;
import java.util.*;

import static com.google.common.truth.Truth.*;

public class AdministrationStepDefs {

    private GroupsPage groupsPage;
    private Utils utils = new Utils();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private MainMenuPage mainMenuPage;
    private UsersPage usersPage;
    private ImportConfigurationPage importConfigurationPage;
    private JobSchedulesPage jobSchedulesPage;
    private ManageExpressionPage manageExpressionPage;
    private ManageQueuesPage manageQueuesPage;
    private ManageSubscribersPage manageSubscribersPage;
    private LockManagerPage lockManagerPage;

    @When("I search group {string} on Groups Page")
    public void iSearchGroupOnGroupPage(String expectedGroupName) {
        groupsPage = GroupsPage.initGroupsPage();
        groupsPage.searchGroupWithName(expectedGroupName);
    }

    @When("^I am creating expression using provided data on Manage Expression Page$")
    public void iAmCreatingExpressionUsingProvidedDataOnManageExpressionPage(DataTable dataTable) {
        manageExpressionPage = ManageExpressionPage.initManageExpressionPage();
        List<Map<String, String>> mapList = dataTable.asMaps();
        manageExpressionPage.addNewExpression(mapList);
    }

    @When("^I am creating expression and opening add row popup without saving it on Manage Expression Page$")
    public void iAmCreatingExpressionAndOpeningAddRowPopupWithoutSavingItOnManageExpressionPage(DataTable dataTable) {
        manageExpressionPage = ManageExpressionPage.initManageExpressionPage();
        List<Map<String, String>> mapList = dataTable.asMaps();
        manageExpressionPage.addNewExpressionWithoutSavingAddingRow(mapList);
    }

    @Then("I assert that rule was executed successfully")
    public void iAssertThatRuleWasExecutedSuccessfully() {
        assertThat(scenarioDataContainer.getValue("logMessageArgs")).endsWith("|0");
    }

    @When("I am adding value {string} for the expression on Manage Expression Page")
    public void iAmAddingValueForTheExpressionOnManageExpressionPage(String value) {
        manageExpressionPage = ManageExpressionPage.initManageExpressionPage();
        manageExpressionPage.addValueToExpression(value);
    }

    @When("^I click button Save on section Build Expression on Manage Expression Page$")
    public void iClickButtonSaveOnSectionBuildExpressionOnManageExpressionPage() {
        manageExpressionPage = ManageExpressionPage.initManageExpressionPage();
        manageExpressionPage.clickButtonSaveForBuildExpression();
    }

    @Then("^I assert that there are no rows on Manage Expression Page$")
    public void iAssertThatThereAreNoRowsOnManageExpressionPage() {
        manageExpressionPage = ManageExpressionPage.initManageExpressionPage();
        manageExpressionPage.seeNoRowsFoundLabel();
    }

    @Then("^I assert that there are no rows on Manage Queues Page$")
    public void iAssertThatThereAreNoRowsOnManageQueuesPage() {
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        manageQueuesPage.seeNoRowsFoundLabel();
    }

    @When("^I am creating new queue using provided data on Manage Queues Page$")
    public void iAmCreatingNewQueueUsingProvidedDataOnManageQueuesPage(DataTable dataTable) {
        manageQueuesPage = ManageQueuesPage.initManageQueuesPage();
        List<Map<String, String>> mapList = dataTable.asMaps();
        manageQueuesPage.createNewQueue(mapList);
    }

    @When("^I select checkbox with queue name: \"(.*)\" on Manage Subscribers Page$")
    public void iSelectCheckboxWithQueueNameOnManageSubscribersPage(String queueName) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.selectCheckboxWithDesiredQueue(queueName);
    }

    @When("^I search for locked Minor Group and unlock it if it is needed on Lock Manager Page$")
    public void iSearchForLockedMinorGroupAndUnlockItIfItIsNeededOnLockManagerPage() {
        lockManagerPage = LockManagerPage.initLockManagerPage();
        lockManagerPage.searchForLockedMinorGroupAndDeleteIt();
    }

    @When("^I search for locked Case and unlock it if it is needed on Lock Manager Page$")
    public void iSearchForLockedCaseAndUnlockItIfItIsNeededOnLockManagerPage() {
        lockManagerPage = LockManagerPage.initLockManagerPage();
        lockManagerPage.searchForLockedCaseAndDeleteIt();
    }

    @When("^I search for locked Disclosure and unlock it if it is needed on Lock Manager Page$")
    public void iSearchForLockedDisclosureAndUnlockItIfItIsNeededOnLockManagerPage() {
        lockManagerPage = LockManagerPage.initLockManagerPage();
        lockManagerPage.searchForLockedDisclosureAndDeleteIt();
    }

    @When("I search for locked customerId from row {int} from CUSTOMERS file in the batch directory {string} and unlock it "
            + "if it is needed on Lock Manager Page")
    public void iSearchForLockedCustomerIdFromRowFromCustomersFileInTheBatchDirectoryAndUnlockItIfItIsNeededOnLockManagerPage(int row, String fileName)
            throws IOException {
        lockManagerPage = LockManagerPage.initLockManagerPage();
        row = row - 1;
        lockManagerPage.searchForCustomerIdAndDeleteIt(testDataHandler.getCustomerIdFromBatchFileInRow(fileName)
                .get(row));
    }

    @When("I search for locked customer from message {string} with incremented number and unlock it if it is needed "
            + "on Lock Manager Page")
    public void iSearchForLockedCustomerFromMessageWithIncrementedNumberAndUnlockItIfItIsNeededOnLockManagerPage(
            String fileName) throws IOException {
        lockManagerPage = LockManagerPage.initLockManagerPage();
        lockManagerPage.searchForCustomerIdAndDeleteIt(testDataHandler.getCustomerIdFromMessageData(fileName));
    }

    @Then("I assert that group {string} is present in the Groups table on Groups Page")
    public void iAssertThatGroupIsPresentInTheGroupsTableOnGroupsPage(String expectedGroupName) {
        groupsPage = GroupsPage.initGroupsPage();
        assertThat(groupsPage.doesGroupExistOnPage(expectedGroupName)).isTrue();
    }

    @When("^I select a group with name: \"(.*)\" on Groups Page$")
    public void iSelectAGroupWithNameOnTheGroupsPage(String groupName) {
        groupsPage = GroupsPage.initGroupsPage();
        groupsPage.selectGroupWithName(groupName);
    }

    @When("I click on JOB with name {string} on Job Schedules Page")
    public void iClickOnJobWithNameOnJobSchedulesPage(String jobName) {
        jobSchedulesPage = JobSchedulesPage.initJobSchedulesPage();
        jobSchedulesPage.iClickOnJobWithName(jobName);
    }

    @Then("I assert that Server Name in Job Configuration is {string} on Job Schedules Page")
    public void iAssertThatServerNameInJobConfigurationIsOnJobSchedulesPage(String serverName) {
        jobSchedulesPage = JobSchedulesPage.initJobSchedulesPage();
        jobSchedulesPage.changeServerNameIfIsNotCorrect(serverName);
        assertThat(jobSchedulesPage.isServerInJobConfigurationCorrect(serverName)).isTrue();
        jobSchedulesPage.clickCancelButton();
    }

    @Then("I check if groups from file {string} exist and are enabled on Groups Page")
    public void iCheckIfGroupsFromFileExistAndAreEnabledOnGroupsPage(String groupNamesFile) {
        groupsPage = GroupsPage.initGroupsPage();
        List<String> groupNamesList = testDataHandler.readLocalFileAndGetNotEmptyRows(
                Config.getGroupsTestFilesFolderPath() + "/" + groupNamesFile);
        boolean isThereAnyProblem = false;
        String finalMessage = "";
        for (String groupName : groupNamesList) {
            try {
                groupsPage.searchGroupWithName(groupName);
                groupsPage.selectGroupWithName(groupName);
                groupsPage.waitForDisableButtonToBeClickable();
                groupsPage.clickBackButton();
                finalMessage = finalMessage + groupsPage.logSuccessfulGroupSearch(groupName) + "\n";
            } catch (Exception e) {
                finalMessage = finalMessage + groupsPage.logProblemWithGroup(groupName) + "\n";
                e.printStackTrace();
                isThereAnyProblem = true;
                mainMenuPage = MainMenuPage.initMainMenuPage();
                mainMenuPage.goToMainMenuSection();
                mainMenuPage.goToPage("Administration->Authentication->Groups");
            }
        }
        assertWithMessage(finalMessage).that(isThereAnyProblem).isFalse();
    }

    @When("I choose Users configuration file {string} on Import Configuration Page")
    public void iChooseUserConfigurationFileOnImportConfigurationPage(String usersConfigFileName) {
        importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        importConfigurationPage.chooseUsersConfigFile(usersConfigFileName);
    }

    @When("I click on Users checkbox as item to be imported on Import Configuration Page")
    public void iClickOnUsersCheckboxAsItemToBeImportedOnImportConfigurationPage() {
        importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        importConfigurationPage.clickOnUsersToImportCheckbox();
    }

    @When("I click on User-Group Relations checkbox as item to be imported on Import Configuration Page")
    public void iClickOnUserGroupRelationsCheckboxAsItemToBeImportedOnImportConfigurationPage() {
        importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        importConfigurationPage.clickOnUserGroupRelationsToImportCheckbox();
    }

    @When("I click on import button on Import Configuration Page")
    public void iClickOnImportButtonOnImportConfigurationPage() {
        importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        importConfigurationPage.clickOnImportButton();
    }

    @Then("I assert that Workflow completion success message is visible on Configuration Page")
    public void iAssertThatWorkflowCompletionSuccessMessageIsVisibleOnConfigurationPage() {
        importConfigurationPage = ImportConfigurationPage.initImportConfigurationPage();
        assertThat(importConfigurationPage.isSuccessNotificationPresent()).isTrue();
    }

    @Then("I check for presence of the following orgunits")
    public void iCheckForPresenceOfTheFollowingOrgunits(List<List<String>> orgunitsRows) {
        var organisationalUnitsPage = OrganisationalUnitsPage.initOrganisationalUnitsPage();
        var organisationalUnitsPageSupport = OrganisationalUnitsPageSupport.getSupport(organisationalUnitsPage);
        organisationalUnitsPageSupport.test(orgunitsRows);
    }

    @Then("I compare the groups configured with the following expected set")
    public void iCompareTheGroupsConfiguredWithTheFollowingExpectedSet(List<List<String>> groupRolesExpectedSet) {
        String orgunit = groupRolesExpectedSet.get(0).get(2).trim();
        if (orgunit.equals("Group")) {
            orgunit = "GRO";
        } else if (orgunit.equals("Shared")) {
            orgunit = "SHA";
        }
        GroupConfigurationSupport.getSupport().test(groupRolesExpectedSet, orgunit);
    }

    @Then("^I open the expected \"([^\"]*)\"$")
    public void iOpenTheExpected(String domainName) {
        var domainsPage = DomainsPage.initDomainsPage();
        domainsPage.clickOnTheDomain(domainName);
    }

    @Then("I check for presence of the following domain with its parent on edit domain screen")
    public void iCheckForPresenceOfTheFollowingDomainWithItsParentOnEditDomainScreen(List<List<String>> domainsDefinition) {
        Domain expectedDomain = new Domain(domainsDefinition.get(0));
        var editDomainpage = EditDomainPage.initEditDomainPage();
        Domain actualDomain = editDomainpage.getDomainInformation();
        if (expectedDomain.parentDomain().equals("-")) {
            assertThat(actualDomain.parentDomain()).isEmpty();
            assertThat(actualDomain.domainName()).isEqualTo(expectedDomain.domainName());
        } else {
            assertThat(actualDomain).isEqualTo(expectedDomain);
        }
    }
}