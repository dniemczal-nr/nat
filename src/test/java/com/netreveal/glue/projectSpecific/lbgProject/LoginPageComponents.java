package com.netreveal.glue.projectSpecific.lbgProject;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.LoginPage;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.Constants;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.Element;
//import SeleniumHelper.SeleniumHelper;
//import SupportLibraries.CRAFT_DB;
//import  *.commonFunctions.Common;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;


public class LoginPageComponents extends Common {

    @Given("^LoginOne \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginOne(String Username, String Password, String LoginPageHeaderText) throws InterruptedException {
        String username = Username;
        String password = Password;


        String headerText = Element.getText(LoginPage.header_text);
        if (headerText.equals(LoginPageHeaderText)) {
            Element.verifyText(LoginPage.header_text, "Login Page", LoginPageHeaderText);
            Element.enterText(LoginPage.username, "UserName", username);
            Element.enterText(LoginPage.password, "Password", password);
            Element.click(LoginPage.submit, "Submit");
        } else {
            HomePageComponents.logout();
            Element.verifyText(LoginPage.header_text, "Verify Login Page", LoginPageHeaderText);
            Element.enterText(LoginPage.username, "UserName", username);
            Element.enterText(LoginPage.password, "Password", password);
            Element.click(LoginPage.submit, "Submit");
        }
    }

    @Given("^Login \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void login(String username, String password, String LoginPageHeaderText) throws InterruptedException {

        String headerText = Element.getText(LoginPage.header_text);
        if (headerText.equals(LoginPageHeaderText)) {
            Element.verifyText(LoginPage.header_text, "Login Page", LoginPageHeaderText);
            Element.enterText(LoginPage.username, "UserName", username);
            Element.enterText(LoginPage.password, "Password", password);
            Element.click(LoginPage.submit, "Submit");
        } else {
            HomePageComponents.logout();
            Element.verifyText(LoginPage.header_text, "Verify Login Page", LoginPageHeaderText);
            Element.enterText(LoginPage.username, "UserName", username);
            Element.enterText(LoginPage.password, "Password", password);
            Element.click(LoginPage.submit, "Submit");
        }
    }

    @When("^LoginAsInvestigatorL1UK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsInvestigatorL1UK(String L1UKUserName, String L1UKPassword) throws InterruptedException {
        Constants.currentUserRole = "InvestigatorL1UK";
        Constants.CurrentUserName = "Automation InvestigatorL1UK";
        String username = L1UKUserName;
        String password = L1UKPassword;
        login("autoinvestigatorl1uk", "Automation123", "Login to NetReveal");
    }

    @When("^LoginAsInvestigatorL2UK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsInvestigatorL2UK(String L2UKUserName, String L2UKPassword) throws InterruptedException {
        Constants.currentUserRole = "InvestigatorL2UK";
        Constants.CurrentUserName = "Automation InvestigatorUKL2";
        String username = L2UKUserName;
        String password = L2UKPassword;
        login("autoinvestigatorl2uk", "Automation123", "Login to NetReveal");
    }

    @When("^LoginAsSupervisorUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsSupervisorUK(String SupervisorUKUserName, String SupervisorUKPassword) throws InterruptedException {
        Constants.currentUserRole = "SupervisorUK";
        Constants.CurrentUserName = "Automation SupervisorUK";
        String username = SupervisorUKUserName;
        String password = SupervisorUKPassword;
        login("autosupervisoruk", "Automation123", "Login to NetReveal");
    }

    @When("^LoginAsFrontLineManagerrUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsFrontLineManagerrUK(String FrontLineManagerUKUserName, String FrontLineManagerUKPassword) throws InterruptedException {
        Constants.currentUserRole = "FrontLineManagerrUK";
        Constants.CurrentUserName = "Automation FrontLineManagerUK";
        String username = FrontLineManagerUKUserName;
        String password = FrontLineManagerUKPassword;
        login("autofrontlinemanageruk", "Automation123", "Login to NetReveal");
    }

    @When("^LoginAsQualityCheckingUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsQualityCheckingUK(String QACheckUKUserName, String QACheckUKPassword) throws InterruptedException {
        Constants.currentUserRole = "QualityCheckingUK";
        String username = QACheckUKUserName;
        String password = QACheckUKPassword;
        login("autoqualitycheckuk", "Automation123", "Login to NetReveal");
    }

    @When("^LoginAsSystemAdmin \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsSystemAdmin(String SystemAdminUserName, String SystemAdminPassword) throws InterruptedException {
        Constants.currentUserRole = "SystemAdmin";
        String username = SystemAdminUserName;
        String password = SystemAdminPassword;
        login("admin", "Oct@2019", "Login to NetReveal");
    }

    @When("^LoginAsAdmin \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsAdmin(String AdminUserName, String AdminPassword) throws InterruptedException {
        Constants.currentUserRole = "EIMAdmin";
        String username = AdminUserName;
        String password = AdminPassword;
        login("admin", "Oct@2019", "Login to NetReveal");
    }

    @When("^LoginAsReadonly \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsReadonly(String ReadOnlyUKUserName, String ReadOnlyUKPassword) throws InterruptedException {
        Constants.currentUserRole = "Readonly";
        String username = ReadOnlyUKUserName;
        String password = ReadOnlyUKPassword;
        login("autoreadonlyuk", "Automation123", "Login to NetReveal");
    }

    @When("^LoginAsReadonlyAddNote \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsReadonlyAddNote(String ReadOnlyAddNoteUserName, String ReadOnlyAddNotePAssword) throws InterruptedException {
        Constants.currentUserRole = "ReadonlyAddNote";
        String username = ReadOnlyAddNoteUserName;
        String password = ReadOnlyAddNotePAssword;
        login("autoreadonlyaddnote", "Automation123", "Login to NetReveal");
    }

    @When("^LoginAsTeamManagerUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsTeamManagerUK(String TeamMangerUKUserName, String TeamMangerUKPassword) throws InterruptedException {
        Constants.currentUserRole = "TeamManagerUK";
        Constants.CurrentUserName = "Automation TeamManagerUK";
        String username = TeamMangerUKUserName;
        String password = TeamMangerUKPassword;
        login("autoteammanageruk", "Automation123", "Login to NetReveal");
    }

    @When("^LoginAsMIUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsMIUK(String MIUserName, String MIPassword) throws InterruptedException {
        Constants.currentUserRole = "MIUK";
        String username = MIUserName;
        String password = MIPassword;
        login("MIUserName", "MIPassword", "Login to NetReveal");
    }

    @When("^LoginAsSuperAdmin \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void loginAsSuperAdmin(String Username, String Password) throws InterruptedException {
        String username = Username;
        String password = Password;
        login("admin", "Oct@2019", "Login to NetReveal");
    }


}

