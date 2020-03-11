package com.netreveal.glue;

import com.netreveal.pages.menuItems.Administration.Authentication.CreateUserPage;
import com.netreveal.pages.menuItems.Administration.QueuingAndRouting.ManageSubscribersPage;
import com.netreveal.pages.other.UserDetailsPage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.User;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.logging.Logger;
import java.util.stream.Collectors;
import java.util.stream.Stream;

import static com.google.common.truth.Truth.assertThat;

public class AdministrationStepDefs {

    private CreateUserPage createUserPage;
    private Logger logger;
    private ManageSubscribersPage manageSubscribersPage;
    private SimpleSupport simpleSupport;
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
        assertThat(userDetailsPage.isActionSuccessPresent()).isEqualTo("success");
    }

    @When("^I go to tab with label \"(.*)\" on User Details page$")
    public void iGoToTabWithLabelOnUserDetailsPage(String tabName) {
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

            List<String> subscriptionsList = manageSubscribersPage.getSubscriptions();
            List<String> expectedSubscriptionsList = manageSubscribersPage.getExpectedSubscriptions(username);

            Collections.sort(subscriptionsList);
            Collections.sort(expectedSubscriptionsList);

            assertThat(subscriptionsList).isEqualTo(expectedSubscriptionsList);

        } else {
            logger = Logger.getLogger(AdministrationStepDefs.class.getName());
            logger.info("Skipped. User " + username + " is not supposed to be subscribed to any queues.");
        }
    }
}