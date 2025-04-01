package com.netreveal.glue.projectSpecific.lbgProject;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.LoginPage;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.Constants;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.Element;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;

public class LoginPageComponents extends Common
{

    @Given("^Login one with username, password, login header page \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginOne(String username,String password,String loginPageHeaderText) throws InterruptedException {
        String usrname = username;
        String pwd = password;
        String headerText = Element.getText(LoginPage.headerText);
        if (headerText.equals(loginPageHeaderText))
        {
            Element.verifyText(LoginPage.headerText, "Login Page", loginPageHeaderText);
            Element.enterText(LoginPage.username, "UserName", usrname);
            Element.enterText(LoginPage.password, "Password", pwd);
            Element.click(LoginPage.submit, "Submit");
        } else
        {
            HomePageComponents.logout();
            Element.verifyText(LoginPage.headerText, "Verify Login Page", loginPageHeaderText);
            Element.enterText(LoginPage.username, "UserName", usrname);
            Element.enterText(LoginPage.password, "Password", pwd);
            Element.click(LoginPage.submit, "Submit");
        }
    }

    @Given("^Login with username, password, login header page \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void login(String username, String password, String loginPageHeaderText) throws InterruptedException {
        String headerText = Element.getText(LoginPage.headerText);
        if (headerText.equals(loginPageHeaderText))
        {
            Element.verifyText(LoginPage.headerText, "Login Page", loginPageHeaderText);
            Element.enterText(LoginPage.username, "UserName", username);
            Element.enterText(LoginPage.password, "Password", password);
            Element.click(LoginPage.submit, "Submit");
        } else
        {
            HomePageComponents.logout();
            Element.verifyText(LoginPage.headerText, "Verify Login Page", loginPageHeaderText);
            Element.enterText(LoginPage.username, "UserName", username);
            Element.enterText(LoginPage.password, "Password", password);
            Element.click(LoginPage.submit, "Submit");
        }
    }

    @When("^Login as InvestigatorL1UK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
        public void loginAsInvestigatorL1Uk(String l1UkUsername,String l1UkPassword) throws InterruptedException {
        Constants.currentUserRole = "InvestigatorL1UK";
        Constants.currentUsername = "Automation InvestigatorL1UK";
        String username = l1UkUsername;
        String password = l1UkPassword;
        login("autoinvestigatorl1uk","Automation123","Login to NetReveal");
    }

    @When("^Login as InvestigatorL2UK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsInvestigatorL2Uk(String l2UkUsername,String l2UkPassword) throws InterruptedException {
        Constants.currentUserRole = "InvestigatorL2UK";
        Constants.currentUsername = "Automation InvestigatorUKL2";
        String username = l2UkUsername;
        String password = l2UkPassword;
        login("autoinvestigatorl2uk","Automation123","Login to NetReveal");
    }

    @When("^Login as SupervisorUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsSupervisorUk(String supervisorUkUsername,String supervisorUkPassword) throws InterruptedException {
        Constants.currentUserRole = "SupervisorUK";
        Constants.currentUsername = "Automation SupervisorUK";
        String username = supervisorUkUsername;
        String password = supervisorUkPassword;
        login("autosupervisoruk","Automation123","Login to NetReveal");
    }

    @When("^Login as FrontLineManagerUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsFrontLineManagerUk(String frontLineManagerUkUsername,String frontLineManagerUkPassword) throws InterruptedException {
        Constants.currentUserRole = "FrontLineManagerUK";
        Constants.currentUsername = "Automation FrontLineManagerUK";
        String username = frontLineManagerUkUsername;
        String password = frontLineManagerUkPassword;
        login("autofrontlinemanageruk","Automation123","Login to NetReveal");
    }

    @When("^Login as QualityCheckingUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsQualityCheckingUk(String qaCheckUkUsername,String qaCheckUkPassword) throws InterruptedException {
        Constants.currentUserRole = "QualityCheckingUK";
        String username = qaCheckUkUsername;
        String password = qaCheckUkPassword;
        login("autoqualitycheckuk","Automation123","Login to NetReveal");
    }

    @When("^Login as SystemAdmin \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsSystemAdmin(String systemAdminUsername,String systemAdminPassword) throws InterruptedException {
        Constants.currentUserRole = "SystemAdmin";
        String username = systemAdminUsername;
        String password = systemAdminPassword;
        login("admin","Oct@2019","Login to NetReveal");
    }

    @When("^Login as Admin \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsAdmin(String adminUsername,String adminPassword) throws InterruptedException {
        Constants.currentUserRole = "EIMAdmin";
        String username = adminUsername;
        String password = adminPassword;
        login("admin","Oct@2019","Login to NetReveal");
    }

    @When("^Login as ReadOnly \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsReadOnly(String readOnlyUkUsername,String readOnlyUkPassword) throws InterruptedException {
        Constants.currentUserRole = "Readonly";
        String username = readOnlyUkUsername;
        String password = readOnlyUkPassword;
        login("autoreadonlyuk","Automation123","Login to NetReveal");
    }

    @When("^Login as ReadOnlyAddNote \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsReadOnlyAddNote(String readOnlyAddNoteUsername,String readOnlyAddNotePassword) throws InterruptedException {
        Constants.currentUserRole = "ReadonlyAddNote";
        String username = readOnlyAddNoteUsername;
        String password = readOnlyAddNotePassword;
        login("autoreadonlyaddnote","Automation123","Login to NetReveal");
    }

    @When("^Login as TeamManagerUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsTeamManagerUk(String teamMangerUkUsername,String teamMangerUkPassword) throws InterruptedException {
        Constants.currentUserRole = "TeamManagerUK";
        Constants.currentUsername = "Automation TeamManagerUK";
        String username = teamMangerUkUsername;
        String password = teamMangerUkPassword;
        login("autoteammanageruk","Automation123","Login to NetReveal");
    }

    @When("^Login as MIUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsMiUk(String miUsername,String miPassword) throws InterruptedException {
        Constants.currentUserRole = "MIUK";
        String username = miUsername;
        String password = miPassword;
        login("MIUserName","MIPassword","Login to NetReveal");
    }

    @When("^Login as SuperAdmin \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsSuperAdmin(String superAdminUsername,String superAdminPassword) throws InterruptedException {
        String username = superAdminUsername;
        String password = superAdminPassword;
        login("admin","Oct@2019","Login to NetReveal");
    }
}