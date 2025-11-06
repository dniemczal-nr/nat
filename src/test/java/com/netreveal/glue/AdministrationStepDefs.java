package com.netreveal.glue;

import com.netreveal.pages.*;
import com.netreveal.pages.menuItems.administration.authentication.*;
import com.netreveal.pages.menuItems.administration.authorisation.*;
import com.netreveal.pages.menuItems.administration.configManagement.*;
import com.netreveal.pages.menuItems.administration.scheduler.*;
import com.netreveal.support.*;
import com.netreveal.support.helperRecords.*;
import com.netreveal.support.pages.*;
import com.util.*;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.*;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.*;

import static com.google.common.truth.Truth.*;

public class AdministrationStepDefs {

    protected final Logger logger = LogManager.getLogger(this);
    private GroupsPage groupsPage;
    private Utils utils = new Utils();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private MainMenuPage mainMenuPage;
    private UsersPage usersPage = UsersPage.initUserPage();
    private CreateUserPage createUserPage = CreateUserPage.initCreateUserPage();
    private ImportConfigurationPage importConfigurationPage;
    private JobSchedulesPage jobSchedulesPage;
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    @When("I search group {string} on Groups Page")
    public void iSearchGroupOnGroupPage(String expectedGroupName) {
        groupsPage = GroupsPage.initGroupsPage();
        groupsPage.searchGroupWithName(expectedGroupName);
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

    @When("I find user login {string} on Users Page")
    public void iFindUserLoginOnUsersPage(String userLogin) {
        usersPage.searchUserByLogin(userLogin);
    }

    @Then("I check if user login {string} exists and remember this information on Users Page")
    public void iFindUserByLoginOnUsersPage(String userLogin) {
        usersPage.searchUserByLogin(userLogin);
        String doesUserExist = String.valueOf(usersPage.doesUserExist(userLogin));
        scenarioDataContainer.putValue("doesUserExist", doesUserExist);

    }

    @When("I click Create User if user login {string} does not exist on Users Page")
    public void iCreateUserIfDoesNotExistForUserLoginOnUsersPage(String userLogin) {
        if (scenarioDataContainer.getValue("doesUserExist").equals("false")) {
            usersPage.clickCreateUser();
        } else {
            logger.info("User exists, step ignored");
        }
    }

    @When("I am providing and submitting created user details if user does not exist on Create User Page:")
    public void iAmProvidingAndSubmittingCreatedUserDetailsIfUserDoesNotExistOnCreateUserPage(DataTable dataTable) {
        if (scenarioDataContainer.getValue("doesUserExist").equals("false")) {
            List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
            CreateUserPage createUserPage = CreateUserPage.initCreateUserPage();
            createUserPage.fillAllUserDetails(list);
            createUserPage.clickSave();
        } else {
            logger.info("User exists, step ignored");
        }
    }

    @When("I navigate to {string} tab if user does not exist on Edit User Page")
    public void iNavigateToTabIfUserDoesNotExistOnEditUserPage(String tabName) {
        if (scenarioDataContainer.getValue("doesUserExist").equals("false")) {
            EditUserPage editUserPage = EditUserPage.initEditUserPage();
            editUserPage.navigateToTab(tabName);
        } else {
            logger.info("User exists, step ignored");
        }
    }

    @When("I add following Groups to user in Groups Tab If user did not exist before on Edit User Page:")
    public void iAddFollowingGroupsToUserInGroupsTabIfUserDidNotExistBeforeOnEditUserPage(DataTable dataTable) {
        if (scenarioDataContainer.getValue("doesUserExist").equals("false")) {
            List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
            EditUserPage editUserPage = EditUserPage.initEditUserPage();
            editUserPage.addSpecifiedGroupsToUserGroups(list);
            editUserPage.clickSave();
        } else {
            logger.info("User exists, step ignored");
        }
    }
}