package com.netreveal.glue;

import com.netreveal.pages.menuItems.administration.authentication.CreateUserPage;
import com.netreveal.pages.menuItems.administration.authentication.UsersPage;
import com.netreveal.pages.menuItems.administration.queuingAndRouting.ManageSubscribersPage;
import com.netreveal.pages.other.UserDetailsPage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.User;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import java.util.stream.Stream;

import static com.google.common.truth.Truth.assertThat;

public class AdministrationStepDefs {

    private CreateUserPage createUserPage;
    private Logger logger = LogManager.getLogger(AdministrationStepDefs.class);
    private ManageSubscribersPage manageSubscribersPage;
    private SimpleSupport simpleSupport;
    private UserDetailsPage userDetailsPage;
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
        }).collect(Collectors.toMap(data -> data[0], data -> data[1]));
        simpleSupport = new SimpleSupport();
        simpleSupport.setUser(map);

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
        assertThat(userDetailsPage.isActionSuccessPresent()).contains("success");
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
            manageSubscribersPage.searchForUser(simpleSupport.getUser().getFirstName(),
                    simpleSupport.getUser().getLastName());
        } else {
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

            List<String> subscriptionsList = manageSubscribersPage.getSubscriptions();
            List<String> expectedSubscriptionsList = manageSubscribersPage.getExpectedSubscriptions(username);

            Collections.sort(subscriptionsList);
            Collections.sort(expectedSubscriptionsList);

            assertThat(subscriptionsList).isEqualTo(expectedSubscriptionsList);

        } else {
            logger.info("Skipped. User " + username + " is not supposed to be subscribed to any queues.");
        }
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
}