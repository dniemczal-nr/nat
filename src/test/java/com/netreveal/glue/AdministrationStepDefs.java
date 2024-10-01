package com.netreveal.glue;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.MainMenuPage;
import com.netreveal.pages.menuItems.administration.authentication.GroupsPage;

import com.netreveal.pages.menuItems.administration.authentication.UsersPage;
import com.netreveal.pages.menuItems.administration.configManagement.ImportConfigurationPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.TestDataHandler;
import com.netreveal.support.Utils;
import com.util.Config;

import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.io.File;
import java.util.List;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;

public class AdministrationStepDefs {

    private GroupsPage groupsPage;
    private CommonNetRevealPage commonNetRevealPage;
    private Utils utils = new Utils();
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private MainMenuPage mainMenuPage;
    private UsersPage usersPage;
    private ImportConfigurationPage importConfigurationPage;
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

    
    @Then("I check if groups from file {string} exist and are enabled and remember the results on Groups Page")
    public void iCheckIfGroupsFromFileExistAndAreEnabledOnGroupsPage(String groupNamesFile) {
        groupsPage = GroupsPage.initGroupsPage();
        List<String> groupNamesList = testDataHandler.readLocalFileAndGetNotEmptyRows(
                Config.getGroupsTestFilesFolderPath() + "/" + groupNamesFile);
        boolean isThereAnyProblem = false;
        String finalMessage = "";
        for (String groupName : groupNamesList) {
            try {
                groupsPage.goToUserGroupExpectForDisableButtonAndBack(groupName);
                finalMessage = finalMessage + groupsPage.logSuccessfulGroupSearch(groupName) + "\n";
            } catch (Exception e) {
                String currentScreenshotsDirectoryName = scenarioDataContainer.getValue("currentDirectoryName");
                String screenshotPath = Config.getScreenshotsFilesPath()
                        + File.separator + currentScreenshotsDirectoryName
                        + "/userGroupErrorScreenshot_" + groupName + "_"
                        + utils.getTextWithUniqueTimestamp("") + ".png";
                utils.saveFile(utils.takeScreenshotAndReturnFile(), screenshotPath);
                finalMessage = finalMessage + groupsPage.logProblemWithGroup(groupName, e) + "\n";
                e.printStackTrace();
                isThereAnyProblem = true;
                mainMenuPage = MainMenuPage.initMainMenuPage();
                mainMenuPage.goToMainMenuSection();
                mainMenuPage.goToPage("Administration->Authentication->Groups");
            }
        }
        scenarioDataContainer.appendToTestFinalMessage(finalMessage);
        scenarioDataContainer.putValue("userGroupsProblemExists", Boolean.toString(isThereAnyProblem));
    }

    @When("I assert that all User Groups exist and are enabled")
    public void iAssertThatAllUserGroupsExistAndAreEnabled() {
        assertWithMessage(scenarioDataContainer.getTestFinalMessage())
                .that(Boolean.parseBoolean(scenarioDataContainer.getValue("userGroupsProblemExists"))).isFalse();
    }

    @When("I choose Users configuration file {string} on Import Configuration Page")
    public void iUploadUserConfigurationFileOnImportConfigurationPage(String usersConfigFileName) {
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
}