package com.netreveal.glue.projectSpecific.lbgProject;

import java.io.IOException;
import java.util.concurrent.TimeUnit;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import org.openqa.selenium.By;

import com.netreveal.glue.projectSpecific.lbgProject.reusable.Constants;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.Element;

import io.cucumber.java.en.Given;

public class LoginStepDefs extends Common {

    String url;

    public LoginStepDefs() throws IOException {

    }

    @Given("^User logs into Netreveal Application PP L1UKUser$")
    public void userLogsIntoNetrevealApplicationPPL1UKUser() throws Throwable { // Modified method name
        String role = "InvestigatorL1UK";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "l1investigatoruk");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application PP L2UKUser$")
    public void userLogsIntoNetrevealApplicationPPL2UKUser() throws Throwable { // Modified method name
        String role = "InvestigatorL2UK";
        Constants.currentUserRole = role;
        Constants.CurrentUserName = "L2 Investigator UK";
        driver = getDriver();
        url = property.getProperty("URL");

        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "l2investigatoruk");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application PP SupervisorUKUser$")
    public void userLogsIntoNetrevealApplicationPPSupervisorUKUser() throws Throwable { // Modified method name

        String role = "SupervisorUK";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "teamleaderuk");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application PP TechOpsManagerUKUser$")
    public void userLogsIntoNetrevealApplicationPPTechOpsManagerUKUser() throws Throwable { // Modified method name

        String role = "FrontLineManagerUK";
        Constants.currentUserRole = role;
        Constants.CurrentUserName = "Tech Ops UK";
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "techopsuk");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application PP QACheckUKUser$")
    public void userLogsIntoNetrevealApplicationPPQACheckUKUser() throws Throwable { // Modified method name

        String role = "QualityCheckingUK";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "qauk");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application PP AdminUserName$")
    public void userLogsIntoNetrevealApplicationPPAdminUserName() throws Throwable { // Modified method name

        String role = "Admin";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "adminuk");
                Element.enterText(LoginPage.password, "UserName", "LBGPassword1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application PP HRCM$")
    public void userLogsIntoNetrevealApplicationPPHRCM() throws Throwable { // Modified method name

        String role = "HRCM";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        Thread.sleep(3000);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "hrcmuk");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application PP ReadOnlyUKUserName$")
    public void userLogsIntoNetrevealApplicationPPReadOnlyUKUserName() throws Throwable { // Modified method name
        String role = "ReadOnlyUK";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "readonlyuk");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application PP TeamMangerUKUserName$")
    public void userLogsIntoNetrevealApplicationPPTeamMangerUKUserName() throws Throwable { // Modified method name

        String role = "TeamManagerUK";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "teammanageruk");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application PP ReadOnlyAddNoteUserName$")
    public void userLogsIntoNetrevealApplicationPPReadOnlyAddNoteUserName() throws Throwable { // Modified method name
        String role = "ReadOnlyAddNote";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "readonlynotesuk");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application PP Consent L1UKUser$")
    public void userLogsIntoNetrevealApplicationPPConsentL1UKUser() throws Throwable { // Modified method name
        String role = "ConsentL1";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);

        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "l2plusl1consents");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application PP Consent L2UKUser$")
    public void userLogsIntoNetrevealApplicationPPConsentL2UKUser() throws Throwable { // Modified method name
        String role = "l2invconsents l2invconsents";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);

        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "l2invconsents");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application PP Consent TLUKUser$")
    public void userLogsIntoNetrevealApplicationPPConsentTLUKUser() throws Throwable { // Modified method name
        String role = "ConsentTL";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "teamleaderconsents");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application PP Consent TMUKUser$")
    public void userLogsIntoNetrevealApplicationPPConsentTMUKUser() throws Throwable { // Modified method name
        String role = "ConsentTM";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "teammanagerconsents");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application CBL1User$")
    public void userLogsIntoNetrevealApplicationCBL1User() throws Throwable { // Modified method name
        String role = "CBL1";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "l2investigatorplusl1cb");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application CBL1CNL1User$")
    public void userLogsIntoNetrevealApplicationCBL1CNL1User() throws Throwable { // Modified method name
        String role = "CBL1CNL1";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "l1cbplusl1consents");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application CBL1CNL2User$")
    public void userLogsIntoNetrevealApplicationCBL1CNL2User() throws Throwable { // Modified method name
        String role = "CBL1CNL2";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "l1cbplusl2consents");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application CBL2User$")
    public void userLogsIntoNetrevealApplicationCBL2User() throws Throwable { // Modified method name
        String role = "CBL2";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "l2investigatorplusl2cb");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application CBL2CNL1User$")
    public void userLogsIntoNetrevealApplicationCBL2CNL1User() throws Throwable { // Modified method name
        String role = "CBL2CNL1";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "l2cbplusl1consents");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application CBL2CNL2User$")
    public void userLogsIntoNetrevealApplicationCBL2CNL2User() throws Throwable { // Modified method name
        String role = "CBL2CNL1";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", "l2cbplusl2consents");
                Element.enterText(LoginPage.password, "UserName", "Password1");
                Element.javaScriptClick(LoginPage.submit, "Login");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application CNL1User$")
    public void userLogsIntoNetrevealApplicationCNL1User() throws Throwable { // Modified method name
        String role = "CNL1";
        Constants.currentUserRole = role;
        driver = getDriver();
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        Thread.sleep(3000);

        driver.get("http://wcsduv028c.machine.test.group:10000/netreveal/loginPerform.do");
        Thread.sleep(6000);

        driver.findElement((By) LoginPage.username).sendKeys("TMUL2CL1");
        driver.findElement((By) LoginPage.password).sendKeys("Systest@2");
        driver.findElement(By.xpath("//*[@id='loginForm']/button")).click();
    }

    @Given("^User logs into Netreveal Application lbgdev User$")
    public void userLogsIntoNetrevealApplicationLbgdevUser() throws Throwable { // Modified method name
        String role = "lbgdev";
        Constants.currentUserRole = role;
        Constants.CurrentUserName = "LBG Developer";
        driver = getDriver();
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        url = property.getProperty("URL");

        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                driver.findElement((By) LoginPage.username).sendKeys("lbgdev");
                driver.findElement((By) LoginPage.password).sendKeys("Password1");
                driver.findElement(By.xpath("//*[@id='loginForm']/button")).click();
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application hrcmukhybrid User$")
    public void userLogsIntoNetrevealApplicationHrcmukhybridUser() throws Throwable { // Modified method name
        String role = "";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                driver.findElement((By) LoginPage.username).sendKeys("hrcmukhybrid");
                driver.findElement((By) LoginPage.password).sendKeys("Password1");
                driver.findElement(By.xpath("//*[@id='loginForm']/button")).click();
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application lbgbasichybrid User$")
    public void userLogsIntoNetrevealApplicationLbgbasichybridUser() throws Throwable { // Modified method name
        String role = "lbgbasichybrid";
        Constants.currentUserRole = role;
        Constants.CurrentUserName = "LBG Basic Hybrid";
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                driver.findElement((By) LoginPage.username).sendKeys("lbgbasichybrid");
                driver.findElement((By) LoginPage.password).sendKeys("Password1");
                driver.findElement(By.xpath("//*[@id='loginForm']/button")).click();
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);
    }

    @Given("^User logs into Netreveal Application\"([^\"]*)\"$")
    public void userLogsIntoNetrevealApplication(String UserName) throws Throwable { // Modified method name
        driver = getDriver();
        String url = property.getProperty("URL");

        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);// Webpage
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        Element.wait(LoginPage.username);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", UserName);
                if (UserName.equalsIgnoreCase("adminfiu") || UserName.equalsIgnoreCase("adminuk")) {
                    String password1 = property.getProperty("Password1");
                    Element.enterText(LoginPage.password, "UserName", password1);
                } else if (UserName.equalsIgnoreCase("lbghybridbasic")) {
                    String password2 = property.getProperty("Password");
                    Element.enterText(LoginPage.password, "UserName", password2);
                } else {
                    String password = property.getProperty("Password");
                    Element.enterText(LoginPage.password, "UserName", password);
                }
                Element.javaScriptClick(LoginPage.submit, "Login");
                By okBTN = By.xpath("//*[text()='OK']");
                Element.click(okBTN, "OkayButton");
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.User_Icon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.User_Icon);

        switch (UserName) {
            case "teamleaderuk":
                Constants.currentUserRole = "SupervisorUK";
                Constants.CurrentUserName = "Team Leader UK";
                break;
            case "l2investigatoruk":
                Constants.currentUserRole = "InvestigatorL2UK";
                Constants.CurrentUserName = "L2 Investigator UK";
                break;
            case "l1investigatoruk":
                Constants.currentUserRole = "InvestigatorL1UK";
                Constants.CurrentUserName = "L1 Investigator UK";
                break;
            case "qauk":
                Constants.currentUserRole = "QAUK";
                Constants.CurrentUserName = "QAUK";
                break;
            case "l2invconsents":
                Constants.currentUserRole = "l2invconsents";
                Constants.CurrentUserName = "l2invconsents l2invconsents";
                break;
            case "L2investigatorfmuk":
                Constants.currentUserRole = "L2 FM Investigator";
                Constants.CurrentUserName = "L2 FM Investigator";
                break;
            case "Techopsuk":
                Constants.currentUserRole = "Tech Ops UK";
                Constants.CurrentUserName = "Tech Ops UK";
                break;
            case "l2investigatorplusl2cb":
                Constants.currentUserRole = "l2investigatorplusl2cb l2investigatorplusl2cb";
                Constants.CurrentUserName = "l2investigatorplusl2cb l2investigatorplusl2cb";
                break;
            case "l2investigatoris":
                Constants.currentUserRole = "L2 Investigator IS";
                Constants.CurrentUserName = "L2 Investigator IS";
                break;
            default:
                // Handle unknown UserName cases, perhaps log a warning or set default values.
                Constants.currentUserRole = "Unknown";
                Constants.CurrentUserName = "Unknown User";
                System.out.println("Warning: Unknown UserName '" + UserName + "'. Setting default values.");
                break;
        }
    }
}
