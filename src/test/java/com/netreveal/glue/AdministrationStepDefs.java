package com.netreveal.glue;

import com.netreveal.pages.UserDetailsPage;
import com.netreveal.pages.menuItems.Administration.Authentication.CreateUserPage;
import com.netreveal.pages.menuItems.Administration.Authentication.UsersPage;
import com.netreveal.pages.menuItems.Administration.QueuingAndRouting.ManageSubscribersPage;
import com.netreveal.support.SimpleSupport;
import cucumber.api.DataTable;
import cucumber.api.PendingException;
import cucumber.api.java.en.And;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class AdministrationStepDefs {

    private CreateUserPage createUserPage;
    private ManageSubscribersPage manageSubscribersPage;
    private SimpleSupport simpleSupport;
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

    @When("^I fill and submit fields \"(.*)\" and \"(.*)\" and \"(.*)\" and \"(.*)\" and \"(.*)\" on Create User page$")
    public void iFillAndSubmitFieldsAndAndAndAndOnCreateUserPage(
            String login, String password, String confirmPassword, String firstName, String lastName) {
        createUserPage = CreateUserPage.initCreateUserPage();
        createUserPage.fillUserFields(login, password, confirmPassword, firstName, lastName);
        createUserPage.clickSaveButton();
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
    public void iAssignGroupsToUserOnUserDetailsPage(String userLogin) {
        userDetailsPage.assignGroupsToUser(userLogin);
    }

    @When("^I search for \"(.*)\" user and click search button on Manage Subscribers page$")
    public void iSearchForUserAndClickSearchButtonOnManageSubscribersPage(String userName) {
        manageSubscribersPage = ManageSubscribersPage.initManageSubscribersPage();
        manageSubscribersPage.searchForUser(userName);
    }

    @When("^I subscribe queues for \"(.*)\" user on Manage Subscribers page$")
    public void iSubscribeQueuesForUserOnManageSubscribersPage(String userName) {
        manageSubscribersPage.subscribeUserToQueues(userName);
    }
}