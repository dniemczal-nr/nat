package com.netreveal.glue;

import com.netreveal.pages.UserDetailPage;
import com.netreveal.pages.menuItems.Administration.Authentication.CreateUserPage;
import com.netreveal.pages.menuItems.Administration.Authentication.UsersPage;
import com.netreveal.support.SimpleSupport;
import cucumber.api.DataTable;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.util.List;
import java.util.Map;

public class AdministrationStepDefs {

    private CreateUserPage createUserPage;
    private SimpleSupport simpleSupport;
    private UserDetailPage userDetailPage;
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

    @When("^I am saving User Create$")
    public void iAmSavingUserCreate() {
        createUserPage.saveCreatedUser();
    }

    @When("^I am going to User Create Role Tab$")
    public void iAmGoingToUserCreateRoleTab() {
        userDetailPage = UserDetailPage.initUserDetailPage();
        userDetailPage.goToRolesTab();
    }

    @When("^I am creating user role with values - Role: \"(.*)\", Domain: \"(.*)\", Organization Unit: \"(.*)\"$")
    public void iAmCreatingUserCreateRoleWithRoleDomainOrganizationUnit(String role, String domain, String unit) {
        userDetailPage.grantRole(role, domain, unit);
    }

    @Then("^I am searching created User Login from list$")
    public void iAmSearchingCreatedUserLoginFromList() {
        usersPage = UsersPage.initUserPage();
        userDetailPage = usersPage.findUser(simpleSupport.getUser().getLogin());
    }
}