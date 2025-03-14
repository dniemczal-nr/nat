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




public class LoginPageComponents extends Common
{

    @Given("^LoginOne \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LoginOne(String Username,String Password,String LoginPageHeaderText) throws InterruptedException {
        String username = Username;
        String password = Password;


    String header_text = Element.getText(LoginPage.header_text);
    if (header_text.equals(LoginPageHeaderText))
    {
    Element.verifyText(LoginPage.header_text, "Login Page", LoginPageHeaderText);
    Element.enterText(LoginPage.username, "UserName", username);
    Element.enterText(LoginPage.password, "Password", password);
    Element.click(LoginPage.submit, "Submit");
    }
    else
    {
        HomePageComponents.logout();
        Element.verifyText(LoginPage.header_text, "Verify Login Page", LoginPageHeaderText);
        Element.enterText(LoginPage.username, "UserName", username);
        Element.enterText(LoginPage.password, "Password", password);
        Element.click(LoginPage.submit, "Submit");
    }
    }

    @Given("^Login \"([^\\\"]*)\",\"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void Login(String username,String password,String LoginPageHeaderText) throws InterruptedException {

        String header_text = Element.getText(LoginPage.header_text);
        if(header_text.equals(LoginPageHeaderText))
        {
        Element.verifyText(LoginPage.header_text, "Login Page", LoginPageHeaderText);
        Element.enterText(LoginPage.username, "UserName", username);
        Element.enterText(LoginPage.password, "Password", password);
        Element.click(LoginPage.submit, "Submit");
        }
        else
        {
            HomePageComponents.logout();
            Element.verifyText(LoginPage.header_text, "Verify Login Page", LoginPageHeaderText);
            Element.enterText(LoginPage.username, "UserName", username);
            Element.enterText(LoginPage.password, "Password", password);
            Element.click(LoginPage.submit, "Submit");
        }
    }

    @When("^LoginAsInvestigatorL1UK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
        public void LoginAsInvestigatorL1UK(String L1UKUserName,String L1UKPassword) throws InterruptedException {
        Constants.currentUserRole ="InvestigatorL1UK";
        Constants.CurrentUserName="Automation InvestigatorL1UK";
        String username = L1UKUserName;
        String password = L1UKPassword;
        Login("autoinvestigatorl1uk","Automation123","Login to NetReveal");
    }

    @When("^LoginAsInvestigatorL2UK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LoginAsInvestigatorL2UK(String L2UKUserName,String L2UKPassword) throws InterruptedException {
        Constants.currentUserRole ="InvestigatorL2UK";
        Constants.CurrentUserName="Automation InvestigatorUKL2";
        String username = L2UKUserName;
        String password = L2UKPassword;
        Login("autoinvestigatorl2uk","Automation123","Login to NetReveal");
    }

    @When("^LoginAsSupervisorUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LoginAsSupervisorUK(String SupervisorUKUserName,String SupervisorUKPassword) throws InterruptedException {
        Constants.currentUserRole ="SupervisorUK";
        Constants.CurrentUserName="Automation SupervisorUK";
        String username = SupervisorUKUserName;
        String password = SupervisorUKPassword;
        Login("autosupervisoruk","Automation123","Login to NetReveal");
    }

    @When("^LoginAsFrontLineManagerrUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LoginAsFrontLineManagerrUK(String FrontLineManagerUKUserName,String FrontLineManagerUKPassword) throws InterruptedException {
        Constants.currentUserRole ="FrontLineManagerrUK";
        Constants.CurrentUserName="Automation FrontLineManagerUK";
        String username = FrontLineManagerUKUserName;
        String password = FrontLineManagerUKPassword;
        Login("autofrontlinemanageruk","Automation123","Login to NetReveal");
    }

    @When("^LoginAsQualityCheckingUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LoginAsQualityCheckingUK(String QACheckUKUserName,String QACheckUKPassword) throws InterruptedException {
        Constants.currentUserRole ="QualityCheckingUK";
        String username = QACheckUKUserName;
        String password = QACheckUKPassword;
        Login("autoqualitycheckuk","Automation123","Login to NetReveal");
    }

    @When("^LoginAsSystemAdmin \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LoginAsSystemAdmin(String SystemAdminUserName,String SystemAdminPassword) throws InterruptedException {
        Constants.currentUserRole ="SystemAdmin";
        String username = SystemAdminUserName;
        String password = SystemAdminPassword;
        Login("admin","Oct@2019","Login to NetReveal");
    }

    @When("^LoginAsAdmin \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LoginAsAdmin(String AdminUserName,String AdminPassword) throws InterruptedException {
        Constants.currentUserRole ="EIMAdmin";
        String username = AdminUserName;
        String password = AdminPassword;
        Login("admin","Oct@2019","Login to NetReveal");
    }

    @When("^LoginAsReadonly \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LoginAsReadonly(String ReadOnlyUKUserName,String ReadOnlyUKPassword) throws InterruptedException {
        Constants.currentUserRole ="Readonly";
        String username = ReadOnlyUKUserName;
        String password = ReadOnlyUKPassword;
        Login("autoreadonlyuk","Automation123","Login to NetReveal");
    }

    @When("^LoginAsReadonlyAddNote \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LoginAsReadonlyAddNote(String ReadOnlyAddNoteUserName,String ReadOnlyAddNotePAssword) throws InterruptedException {
        Constants.currentUserRole ="ReadonlyAddNote";
        String username = ReadOnlyAddNoteUserName;
        String password = ReadOnlyAddNotePAssword;
        Login("autoreadonlyaddnote","Automation123","Login to NetReveal");
    }

    @When("^LoginAsTeamManagerUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LoginAsTeamManagerUK(String TeamMangerUKUserName,String TeamMangerUKPassword) throws InterruptedException {
        Constants.currentUserRole ="TeamManagerUK";
        Constants.CurrentUserName="Automation TeamManagerUK";
        String username = TeamMangerUKUserName;
        String password = TeamMangerUKPassword;
        Login("autoteammanageruk","Automation123","Login to NetReveal");
    }

    @When("^LoginAsMIUK \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LoginAsMIUK(String MIUserName,String MIPassword) throws InterruptedException {
        Constants.currentUserRole ="MIUK";
        String username = MIUserName;
        String password = MIPassword;
        Login("MIUserName","MIPassword","Login to NetReveal");
    }

    @When("^LoginAsSuperAdmin \"([^\\\"]*)\",\"([^\\\"]*)\"$")
    public void LoginAsSuperAdmin(String Username,String Password) throws InterruptedException {
        String username = Username;
        String password = Password;
        Login("admin","Oct@2019","Login to NetReveal");
    }



}

