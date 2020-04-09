package com.netreveal.glue;

import com.netreveal.pages.menuItems.administration.authentication.CreateUserPage;
import com.netreveal.pages.menuItems.administration.authentication.GroupsPage;
import com.netreveal.pages.menuItems.administration.authentication.UsersPage;
import com.netreveal.pages.menuItems.administration.operations.LockManagerPage;
import com.netreveal.pages.menuItems.administration.queuingAndRouting.ManageSubscribersPage;
import com.netreveal.pages.other.GroupsDetailsPage;
import com.netreveal.pages.other.GroupsRolesPage;
import com.netreveal.pages.other.UserDetailsPage;
import com.netreveal.support.User;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.util.Map;
import java.util.logging.Logger;
import java.util.stream.Collectors;
import java.util.stream.Stream;

import static com.google.common.truth.Truth.assertThat;

public class AdministrationStepDefs {

    private CreateUserPage createUserPage;
    private GroupsDetailsPage groupsDetailsPage;
    private GroupsPage groupsPage;
    private GroupsRolesPage groupsRolesPage;
    private LockManagerPage lockManagerPage;
    private Logger logger;
    private ManageSubscribersPage manageSubscribersPage;
    private UsersPage usersPage;
    private UserDetailsPage userDetailsPage;

    @When("^I fill and submit fields \"(.*)\", \"(.*)\", \"(.*)\", \"(.*)\", \"(.*)\", \"(.*)\" on Create User page$")
    public void iFillAndSubmitFieldsOnCreateUserPage(
            String username, String password, String confirmPassword, String firstName, String lastName,
            String homePageNo) {
        Map<String, String> map = Stream.of(new String[][] {
                { "Username", username },
                { "Password", password },
                { "Confirm Password", confirmPassword },
                { "First Name", firstName },
                { "Last Name", lastName },
        }).collect(Collectors.toMap(data -> data[0], data -> data[1]));
        User.setUser(map);

        createUserPage = CreateUserPage.initCreateUserPage();
        createUserPage.fillUserFields(username, password, confirmPassword, firstName, lastName);
        createUserPage.checkNeverDisabledCheckbox();
        createUserPage.setEnglishLanguage();
        createUserPage.chooseHomePage(homePageNo);
        createUserPage.clickSaveButton();
    }

    @Then("^I assert that action is completed successfully on User Details page$")
    public void iAssertThatActionIsCompletedSuccessfullyOnUserDetailsPage() {
        userDetailsPage = UserDetailsPage.initUserDetailPage();
        assertThat(userDetailsPage.isActionSuccessPresent()).isEqualTo("success");
    }

    @When("^I go to tab with label \"(.*)\" on User Details page$")
    public void iGoToTabWithLabelOnUserDetailsPage(String tabName) {
        userDetailsPage = UserDetailsPage.initUserDetailPage();
        userDetailsPage.goToTab(tabName);
    }

    @When("^I assign groups to \"(.*)\" user on User Details page$")
    public void iAssignGroupsToUserOnUserDetailsPage(String username) {
        userDetailsPage.assignGroupsToUser(username);
    }

    @When("^I search for \"(.*)\" and click search button on Manage Subscribers page$")
    public void iSearchForAndClickSearchButtonOnManageSubscribersPage(String username) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        if (!User.getUsersWithoutQueues().contains(username)) {
            manageSubscribersPage.searchForUser(User.getFirstName(), User.getLastName());
        } else {
            logger = Logger.getLogger(AdministrationStepDefs.class.getName());
            logger.info("Skipped. User " + username + " is not supposed to be subscribed to any queues.");
        }
    }

    @When("^I subscribe queues for \"(.*)\" user on Manage Subscribers page$")
    public void iSubscribeQueuesForUserOnManageSubscribersPage(String username) {
        manageSubscribersPage.subscribeUserToQueues(username);
    }

    @Then("^I assert that \"(.*)\" user is subscribed to correct queues on Manage Subscribers page$")
    public void iAssertThatUserIsSubscribedToCorrectQueuesOnManageSubscribersPage(String username) {
        if (!User.getUsersWithoutQueues().contains(username)) {
            assertThat(manageSubscribersPage.getSubscriptions())
                    .isEqualTo(manageSubscribersPage.getExpectedSubscriptions(username));
        } else {
            logger = Logger.getLogger(AdministrationStepDefs.class.getName());
            logger.info("Skipped. User " + username + " is not supposed to be subscribed to any queues.");
        }
    }

    @When("^I search for the \"(.*)\" and click on User Page$")
    public void iSearchForTheAndClickOnUserPage(String userName) {
        usersPage = UsersPage.initUserPage();
        usersPage.findAndClickOnUser(userName);
    }

    @Then("^I go to tab with label \"(.*)\" on Group page$")
    public void iGoToTabWithLabelOnGroupPage(String groupTab) {
        groupsDetailsPage = GroupsDetailsPage.initGroupsDetailsPage();
        groupsDetailsPage.goToTab(groupTab);
    }

    @Then("^I search for the \"(.*)\" and click on Group Page$")
    public void iSearchForTheAndClickOnGroupPage(String groupName) {
        groupsPage = GroupsPage.initGroupsPage();
        groupsPage.findAndClickGroup(groupName);
    }

    @Then("^Respective \"(.*)\" should be assigned in the Member of Section of User$")
    public void respectiveShouldBeAssignedInTheMemberOfSectionOfUser(String group) {
        groupsDetailsPage = GroupsDetailsPage.initGroupsDetailsPage();
        assertThat(groupsDetailsPage.isMemberOfGroup(group));
    }

    @Then("^Respective \"(.*)\" is displayed for the selected group on Roles Page$")
    public void respectiveIsDisplayedForTheSelectedGroupOnRolesPage(String role) {
        groupsRolesPage = GroupsRolesPage.initGroupRolesPage();
        assertThat(groupsRolesPage.findRole(role));
    }

    @Then("^I unlock all closed session on Lock Manager Page$")
    public void iUnlockAllClosedSessionOnLockManagerPage() {
        lockManagerPage = LockManagerPage.initLockManagerPage();
        lockManagerPage.unlockAllLockedSessions();
    }
}