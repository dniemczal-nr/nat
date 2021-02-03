package com.netreveal.glue;

import com.netreveal.pages.menuItems.administration.authentication.CreateUserPage;
import com.netreveal.pages.menuItems.administration.authentication.UserListPage;
import com.netreveal.pages.menuItems.administration.authentication.UsersPage;
import com.netreveal.pages.menuItems.administration.queuingAndRouting.ManageSubscribersPage;
import com.netreveal.pages.other.UserDetailsPage;
import com.netreveal.support.SimpleSupport;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import java.util.stream.Stream;

import static com.google.common.truth.Truth.assertThat;

public class AdministrationStepDefs {

    private CreateUserPage createUserPage;
    private ManageSubscribersPage manageSubscribersPage;
    private SimpleSupport simpleSupport;
    private UserDetailsPage userDetailsPage;
    private UserListPage userListPage;
    private UsersPage usersPage;

    @When("^I fill and submit fields \"(.*)\", \"(.*)\", \"(.*)\", \"(.*)\", \"(.*)\", \"(.*)\" on Create User page$")
    public void iFillAndSubmitFieldsOnCreateUserPage(
            String username, String password, String confirmPassword, String firstName, String lastName,
            String homePageNo) {
        Map<String, String> map = Stream.of(new String[][]{
                {"Username", username},
                {"Password", password},
                {"Confirm Password", confirmPassword},
                {"First Name", firstName},
                {"Last Name", lastName},
                {"Home Page", homePageNo},
        }).collect(Collectors.toMap(data -> data[0], data -> data[1]));
        simpleSupport = new SimpleSupport();
        simpleSupport.setUser(map);

        createUserPage = CreateUserPage.initCreateUserPage();
        createUserPage.fillUserFields(username, password, confirmPassword, firstName, lastName);
        createUserPage.setPasswordExpiry("0");
        createUserPage.checkNeverDisabledCheckbox();
        createUserPage.setEnglishLanguage();
        createUserPage.chooseHomePage(homePageNo);
        createUserPage.clickSaveButton();
    }

    @Then("^I assert that action is completed successfully or that user has been already created on User Details page$")
    public void iAssertThatActionIsCompletedSuccessfullyOrThatUserHasBeenAlreadyCreatedOnUserDetailsPage() {
        userDetailsPage = UserDetailsPage.initUserDetailPage();
        if (userDetailsPage.getStatusOfAction().contains("error")) {
            assertThat(userDetailsPage.getLoginErrorMessage()).isEqualTo(
                    "Login already in use. Please enter a different Login.");
        } else {
            assertThat(userDetailsPage.getStatusOfAction()).contains("success");
        }
    }

    @When("^I go to tab with label \"(.*)\" on User Details page$")
    public void iGoToTabWithLabelOnUserDetailsPage(String tabName) {
        userDetailsPage = UserDetailsPage.initUserDetailPage();
        userDetailsPage.goToTab(tabName);
    }

    @When("^I assign groups to \"(.*)\" user on User Details page$")
    public void iAssignGroupsToUserOnUserDetailsPage(String username) {
        userDetailsPage = UserDetailsPage.initUserDetailPage();
        userDetailsPage.assignGroupsToUser(username);
    }

    @When("^I search for user and click search button on Manage Subscribers page$")
    public void iSearchForUserAndClickSearchButtonOnManageSubscribersPage() {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.searchForUser(simpleSupport.getUser().getFirstName(),
                simpleSupport.getUser().getLastName());
    }

    @When("^I subscribe queues for \"(.*)\" user on Manage Subscribers page$")
    public void iSubscribeQueuesForUserOnManageSubscribersPage(String username) {
        manageSubscribersPage.subscribeUserToQueues(username);
    }

    @Then("^I assert that \"(.*)\" user is subscribed to correct queues on Manage Subscribers page$")
    public void iAssertThatUserIsSubscribedToCorrectQueuesOnManageSubscribersPage(String username) {
        List<String> subscriptionsList = manageSubscribersPage.getSubscriptions();
        List<String> expectedSubscriptionsList = manageSubscribersPage.getExpectedSubscriptions(username);

        assertThat(subscriptionsList.stream().allMatch(subscription -> expectedSubscriptionsList.stream()
                .anyMatch(subscription::contains))).isTrue();
    }

    @When("^I search and select \"(.*)\" on Users page$")
    public void iSearchAndSelectOnUsersPage(String username) {
        usersPage = UsersPage.initUserPage();
        usersPage.searchUserByLogin(username);
    }

    @When("^I set user using \"(.*)\", \"(.*)\", \"(.*)\" fields$")
    public void iSetUserUsingFields(String username, String firstName, String lastName) {
        Map<String, String> map = Stream.of(new String[][]{
                {"Username", username},
                {"First Name", firstName},
                {"Last Name", lastName},
        }).collect(Collectors.toMap(data -> data[0], data -> data[1]));
        simpleSupport = new SimpleSupport();
        simpleSupport.setUser(map);
    }

    @When("^I search and open user details for \"(.*)\" on User List page$")
    public void iSearchAndOpenUserDetailsForOnUserListPage(String username) {
        userListPage = UserListPage.initUserListPage();
        userListPage.searchAndEnterUserDetails(username);
    }

    @When("^I set priorities for queues on Manage Subscribers page$")
    public void iSetPrioritiesForQueuesOnManageSubscribersPage() {
        manageSubscribersPage.setPriorities();
    }

    @When("^I assert that priorities are set correctly on Manage Subscribers page$")
    public void iAssertThatPrioritiesAreSetCorrectlyOnManageSubscribersPage() {
        if (!manageSubscribersPage.getExpectedQueuesAndPrioritiesMap(simpleSupport.getUser().getUsername()).isEmpty()) {
            assertThat(manageSubscribersPage.getExpectedQueuesAndPrioritiesMap(
                    simpleSupport.getUser().getUsername())).isEqualTo(
                    manageSubscribersPage.getQueuesAndPrioritiesMap());
        }
    }
}