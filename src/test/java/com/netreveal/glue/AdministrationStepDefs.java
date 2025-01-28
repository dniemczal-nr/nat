package com.netreveal.glue;

import com.netreveal.pages.MainMenuPage;
import com.netreveal.pages.menuItems.administration.authentication.GroupsPage;
import com.netreveal.pages.menuItems.administration.authentication.groupSubpages.GroupDetailsPage;
import com.netreveal.pages.menuItems.administration.authentication.groupSubpages.GroupRolesPage;
import com.netreveal.pages.menuItems.administration.authorisation.DomainsPage;
import com.netreveal.pages.menuItems.administration.authorisation.EditDomainPage;
import com.netreveal.pages.menuItems.administration.authorisation.OrganisationalUnitsPage;
import com.netreveal.pages.menuItems.administration.configManagement.ImportConfigurationPage;
import com.netreveal.pages.menuItems.administration.queuingAndRouting.ImportQueuesConfigurationPage;
import com.netreveal.pages.menuItems.administration.scheduler.JobSchedulesPage;
import com.netreveal.support.GroupConfigurationSupport;
import com.netreveal.support.TestDataHandler;
import com.netreveal.support.helperRecords.Domain;
import com.netreveal.support.helperRecords.Role;
import com.netreveal.support.pages.OrganisationalUnitsPageSupport;
import com.util.Config;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.HashSet;
import java.util.List;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;

public class AdministrationStepDefs {

    private final TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private GroupsPage groupsPage;
    private ImportConfigurationPage importConfigurationPage;
    private JobSchedulesPage jobSchedulesPage;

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
        List<String> groupNamesList =
                testDataHandler.readLocalFileAndGetNotEmptyRows(Config.getGroupsTestFilesFolderPath() + "/" + groupNamesFile);
        boolean isThereAnyProblem = false;
        StringBuilder finalMessage = new StringBuilder();
        for (String groupName : groupNamesList) {
            try {
                groupsPage.searchGroupWithName(groupName);
                groupsPage.selectGroupWithName(groupName);
                groupsPage.waitForDisableButtonToBeClickable();
                groupsPage.clickBackButton();
                finalMessage.append(groupsPage.logSuccessfulGroupSearch(groupName)).append("\n");
            } catch (Exception e) {
                finalMessage.append(groupsPage.logProblemWithGroup(groupName)).append("\n");
                e.printStackTrace();
                isThereAnyProblem = true;
                MainMenuPage mainMenuPage = MainMenuPage.initMainMenuPage();
                mainMenuPage.goToMainMenuSection();
                mainMenuPage.goToPage("Administration->Authentication->Groups");
            }
        }
        assertWithMessage(finalMessage.toString()).that(isThereAnyProblem).isFalse();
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

    @When("^I check for presence of the \"([^\"]*)\" group$")
    public void iCheckForPresenceOfTheGroup(String groupName) {
        var groupsPage = GroupsPage.initGroupsPage();
        groupsPage.searchGroupWithName(groupName);
    }

    @When("I click on the first group displayed")
    public void iClickOnTheFirstGroupDisplayed() {
        var groupsPage = GroupsPage.initGroupsPage();
        groupsPage.selectFirstAvailableGroup();
    }

    @When("^I navigate to \"([^\"]*)\" tab on the group screen$")
    public void iNavigateToTabOnTheGroupScreen(String groupScreenTab) {
        var groupDetailsPage = GroupDetailsPage.initGroupDetailsPage();
        groupDetailsPage.navigateToSpecifiedTab(groupScreenTab);
    }

    @Then("I check for presence of the following role")
    public void iCheckForPresenceOfTheFollowingRole(List<List<String>> roleDefinition) {
        Role expectedRoleDefinition = new Role(roleDefinition.get(0));
        var groupRolesPage = GroupRolesPage.initGroupRolesPage();
        HashSet<Role> actualRoleDefinitions = groupRolesPage.getRolesForThisGroup();
        boolean contains = actualRoleDefinitions.contains(expectedRoleDefinition);
        assertThat(contains).isTrue();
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

    @When("I fetch and store all of the groups, with underlying information")
    public void iFetchAndStoreAllOfTheGroupsWithUnderlyingInformation() {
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

    @When("^I import \"([^\"]*)\" file on Queue Import Page$")
    public void iImportFileOnQueueImportPage(String filepath) {
        var importQueuesConfigurationPage = ImportQueuesConfigurationPage.initImportQueuesConfigurationPage();
        importQueuesConfigurationPage.uploadFile(filepath);
    }
}