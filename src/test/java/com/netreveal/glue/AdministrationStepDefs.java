package com.netreveal.glue;

import com.netreveal.pages.menuItems.Administration.Authentication.CreateUserPage;
import com.netreveal.pages.menuItems.Administration.Authentication.UsersPage;
import com.netreveal.pages.menuItems.Administration.QueuingAndRouting.ManageSubscribersPage;
import com.netreveal.pages.other.UserDetailsPage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.User;
import cucumber.api.DataTable;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.util.List;
import java.util.Map;
import java.util.logging.Logger;

import static com.google.common.truth.Truth.assertThat;
import static org.hamcrest.CoreMatchers.is;
import static org.hamcrest.MatcherAssert.assertThat;

public class AdministrationStepDefs {

    private CreateUserPage createUserPage;
    private Logger logger;
    private ManageSubscribersPage manageSubscribersPage;
    private SimpleSupport simpleSupport;
    private User user;
    private UserDetailsPage userDetailsPage;
    private UsersPage usersPage;

    @When("^On the page User Create I am filling fields with value and random id added to login:$")
    public void onThePageUserCreateIAmFillingFieldsWithValueAndRandomIdAddedToLogin(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setUser(list);
        createUserPage = CreateUserPage.initCreateUserPage();
        createUserPage.fillUserFields(simpleSupport.getUser());
    }

    @When("^I fill and submit fields on Create User page:$")
    public void iFillAndSubmitFieldsOnCreateUserPage(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        simpleSupport = new SimpleSupport();
        simpleSupport.setUser(list);
        createUserPage = CreateUserPage.initCreateUserPage();
        createUserPage.fillUserFields(simpleSupport.getUser());
        createUserPage.saveCreatedUser();
    }

    @When("^I fill and submit fields \"(.*)\", \"(.*)\", \"(.*)\", \"(.*)\", \"(.*)\", \"(.*)\" on Create User page$")
    public void iFillAndSubmitFieldsOnCreateUserPage(
            String username, String password, String confirmPassword, String firstName, String lastName,
            String homePageNo) {
        createUserPage = CreateUserPage.initCreateUserPage();
        createUserPage.fillUserFields(username, password, confirmPassword, firstName, lastName);
        createUserPage.checkNeverDisabledCheckbox();
        createUserPage.setEnglishLanguage();
        createUserPage.chooseHomePage(homePageNo);
        createUserPage.clickSaveButton();
        user.setUser();
    }

    @When("^I am saving User Create$")
    public void iAmSavingUserCreate() {
        createUserPage.saveCreatedUser();
    }

    @Then("^I am searching created User Login from list$")
    public void iAmSearchingCreatedUserLoginFromList() {
        usersPage = UsersPage.initUserPage();
        userDetailsPage = usersPage.findUser(simpleSupport.getUser().getLogin());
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

    @When("^I search for \"(.*)\" \"(.*)\" and click search button on Manage Subscribers page$")
    public void iSearchForAndClickSearchButtonOnManageSubscribersPage(String firstName, String lastName) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.searchForUser(firstName, lastName);
    }

    @When("^I subscribe queues for \"(.*)\" user on Manage Subscribers page$")
    public void iSubscribeQueuesForUserOnManageSubscribersPage(String username) {
        manageSubscribersPage.subscribeUserToQueues(username);
    }

    @Then("^I assert that \"(.*)\" user is subscribed to correct queues on Manage Subscribers page$")
    public void iAssertThatUserIsSubscribedToCorrectQueuesOnManageSubscribersPage(String username) {
        if (!username.equals("qatestuser_AT") && !username.equals("test_coe_supervisor_l2_AT")
                && !username.equals("test_entity_alert_supervisor_AT") && !username.equals("test_cdd_supervisor_AT")) {
            assertThat(manageSubscribersPage.getSubscriptions())
                    .isEqualTo(manageSubscribersPage.getExpectedSubscriptions(username));
        } else {
            logger = Logger.getLogger(AdministrationStepDefs.class.getName());
            logger.info("Skipped. User " + username + " is not supposed to be subscribed to any queues.");
        }
    }

    @When("^I set priority for subscribed queues on Manage Subscribers page$")
    public void iSetPriorityForSubscribedQueuesOnManageSubscribersPage() {
        manageSubscribersPage.setPriorityForSubscribedQueues();
    }

    @Then("^I assert that priority is set correctly for \"(.*)\" user on Manage Subscribers page$")
    public void iAssertThatPriorityIsSetCorrectlyForUserOnManageSubscribersPage(String username) {
        if (!username.equals("qatestuser_AT") && !username.equals("test_coe_supervisor_l2_AT")
                && !username.equals("test_entity_alert_supervisor_AT")) {
            assertThat(manageSubscribersPage.getQueuesAndPrioritiesMap(
                    manageSubscribersPage.getSubscriptions(), manageSubscribersPage.getPriorities()), is(
                    manageSubscribersPage.getExpectedQueuesAndPrioritiesMap(
                            manageSubscribersPage.getExpectedSubscriptions(username),
                            manageSubscribersPage.getExpectedPriorities(username))
                    )
            );
        } else {
            logger = Logger.getLogger(AdministrationStepDefs.class.getName());
            logger.info("Skipped. User " + username + " is not supposed to be subscribed to any queues.");
        }
    }
}