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

import java.util.*;
import java.util.stream.Collectors;
import static org.assertj.core.api.Assertions.assertThat;

import static com.google.common.truth.Truth.*;

public class AdministrationStepDefs {

    private GroupsPage groupsPage;
    private Utils utils = new Utils();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private MainMenuPage mainMenuPage;
    private UsersPage usersPage;
    private ImportConfigurationPage importConfigurationPage;
    private JobSchedulesPage jobSchedulesPage;
    private RolesPage rolesPage;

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

    @Then("I check for presence of the following Parent OrgUnits on edit orgUnit screen")
    public void verifyParentOrgUnits(DataTable dataTable) {
        OrganisationalUnitsPage.initOrganisationalUnitsPage().verifyParentOrgUnitsTable(dataTable.asLists(String.class));
    }

    @Then("I check for presence of the following Child OrgUnits on edit orgUnit screen")
    public void verifyChildOrgUnits(DataTable dataTable) {
        OrganisationalUnitsPage.initOrganisationalUnitsPage().verifyChildOrgUnitsTable(dataTable.asLists(String.class));
    }

    @Then("I verify that the Edit Organization Unit has the following properties")
    public void verifyOrgUnitProperties(List<List<String>> orgUnitDefinition) {
        Orgunit expectedOrgUnit = new Orgunit(orgUnitDefinition.get(0));
        var editOrgUnitpage = EditOrgUnitPage.initEditOrgUnitPage();
        Orgunit actualorgunit = editOrgUnitpage.getOrgUnitInformation();
        assertThat(actualorgunit).isEqualTo(expectedOrgUnit);
    }

    @When("^I search for role \"(.*)\" on Roles Page$")
    public void iSearchRoleOnRolesPage(String roleName) {
        rolesPage = RolesPage.initRolesPage();
        rolesPage.searchRoleWithName(roleName);
    }

    @When("^I select a role with name: \"(.*)\" on Roles Page$")
    public void iSelectRoleWithNameOnRolesPage(String roleName) {
        rolesPage = RolesPage.initRolesPage();
        rolesPage.selectRoleWithName(roleName);
    }

    @Then("^Validate Assigned permissions exactly match with expected permissions for role: \"(.*)\"$")
    public void validateAssignedPermissions(String role) {
        rolesPage = RolesPage.initRolesPage();

        String filePath;
        if (role.contains("B2BC")) {
            filePath = "./testFiles/rbac/visaB2bcRoleToPermissionMapping.json";
        } else if (role.contains("VPL")) {
            filePath = "./testFiles/rbac/visaVplRoleToPermissionMapping.json";
        } else {
            throw new IllegalArgumentException("Following role does not belong to either VPL or B2BC: " + role);
        }

        List<String> expectedPermissions = RolesPermissionReader.getPermissionsForRole(role,filePath);
        List<String> actualPermissions = rolesPage.getAssignedPermissions();

        List<String> normalizedExpectedPermissions = expectedPermissions.stream()
                .map(p -> p.trim().toLowerCase().replaceFirst("^/",""))
                .collect(Collectors.toList());

        List<String> normalizedActualPermissions = actualPermissions.stream()
                .map(p -> p.trim().toLowerCase().replaceFirst("^/",""))
                .collect(Collectors.toList());

        assertThat(normalizedActualPermissions)
                .as("Assigned permissions do not match expected permissions for role: " + role)
                .containsExactlyInAnyOrderElementsOf(normalizedExpectedPermissions);
    }

    @When("^I navigate to \"(.*)\" tab in Group Details Page$")
    public void iNavigateToTabInGroupDetails(String tabName) {
        groupsPage = GroupsPage.initGroupsPage();
        groupsPage.selectTabInGroupDetails(tabName);
    }

    @Then("^Validate Assigned Role, Domain and Organization Unit combination exactly matches with expected for group: \"(.*)\"$")
    public void validateAssignedGroupRoles(String groupName) {
        groupsPage = GroupsPage.initGroupsPage();

        String filePath;
        if (groupName.contains("B2BC")) {
            filePath = "./testFiles/rbac/visaB2bcGroupsToRolesMapping.json";
        } else if (groupName.contains("VPL")) {
            filePath = "./testFiles/rbac/visaVplGroupsToRolesMapping.json";
        } else {
            throw new IllegalArgumentException("Following group does not belong to either VPL or B2BC: " + groupName);
        }

        List<GroupToRoleMapping> expectedMappings = GroupRolesReader.getRolesForGroup(groupName, filePath);
        List<GroupToRoleMapping> actualMappings = groupsPage.getActualGroupToRoleMappings();

        assertThat(actualMappings)
                .as("Assigned Role, Domain and Organization Unit combinations do not match expected for group: " + groupName)
                .containsExactlyInAnyOrderElementsOf(expectedMappings);
    }

    @Then("I validate following groups are present and enabled")
    public void iValidateFollowingGroupsArePresentAndEnabled(DataTable dataTable) {
        groupsPage = GroupsPage.initGroupsPage();
        List<String> groupNames = dataTable.asList(String.class);
        groupsPage.validateGroupPresenceAndEnablement(groupNames);
    }
}
