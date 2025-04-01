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

    @Given("^User logs into NetReveal PP L1UKUser$")
    public void userLogsIntoNetRevealPpL1UkUser() throws Throwable {
        String role = "InvestigatorL1UK";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal PP L2UKUser$")
    public void userLogsIntoNetRevealPpL2UkUser() throws Throwable {
        String role = "InvestigatorL2UK";
        Constants.currentUserRole = role;
        Constants.currentUsername = "L2 Investigator UK";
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal PP SupervisorUKUser$")
    public void userLogsIntoNetRevealPpSupervisorUkUser() throws Throwable {
        String role = "SupervisorUK";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal PP TechOpsManagerUKUser$")
    public void userLogsIntoNetRevealPpTechOpsManagerUkUser() throws Throwable {
        String role = "FrontLineManagerUK";
        Constants.currentUserRole = role;
        Constants.currentUsername = "Tech Ops UK";
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal PP QACheckUKUser$")
    public void userLogsIntoNetRevealPpQaCheckUkUser() throws Throwable {
        String role = "QualityCheckingUK";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal PP AdminUsername$")
    public void userLogsIntoNetRevealPpAdminUsername() throws Throwable {
        String role = "Admin";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal PP HRCM$")
    public void userLogsIntoNetRevealPpHrcm() throws Throwable {
        String role = "HRCM";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal PP ReadOnlyUKUsername$")
    public void userLogsIntoNetRevealPpReadOnlyUkUsername() throws Throwable {
        String role = "ReadOnlyUK";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal PP TeamMangerUKUsername$")
    public void userLogsIntoNetRevealPpTeamMangerUkUsername() throws Throwable {
        String role = "TeamManagerUK";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal PP ReadOnlyAddNoteUsername$")
    public void userLogsIntoNetRevealPpReadOnlyAddNoteUsername() throws Throwable {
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal PP Consent L1UKUser$")
    public void userLogsIntoNetRevealPpConsentL1UkUser() throws Throwable {
        String role = "ConsentL1";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal PP Consent L2UKUser$")
    public void userLogsIntoNetRevealPpConsentL2UkUser() throws Throwable {
        String role = "l2invconsents l2invconsents";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal PP Consent TLUKUser$")
    public void userLogsIntoNetRevealPpConsentTlUkUser() throws Throwable {
        String role = "ConsentTL";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal PP Consent TMUKUser$")
    public void userLogsIntoNetRevealPpConsentTmUkUser() throws Throwable {
        String role = "ConsentTM";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal CBL1User$")
    public void userLogsIntoNetRevealCbL1User() throws Throwable {
        String role = "CBL1";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal CBL1CNL1User$")
    public void userLogsIntoNetRevealCbL1CnL1User() throws Throwable {
        String role = "CBL1CNL1";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal CBL1CNL2User$")
    public void userLogsIntoNetRevealCbL1CnL2User() throws Throwable {
        String role = "CBL1CNL2";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal CBL2User$")
    public void userLogsIntoNetRevealCbL2User() throws Throwable {
        String role = "CBL2";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal CBL2CNL1User$")
    public void userLogsIntoNetRevealCbL2CnL1User() throws Throwable {
        String role = "CBL2CNL1";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal CBL2CNL2User$")
    public void userLogsIntoNetRevealCbL2CnL2User() throws Throwable {
        String role = "CBL2CNL1";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal CNL1User$")
    public void userLogsIntoNetRevealCnL1User() throws Throwable {
        String role = "CNL1";
        Constants.currentUserRole = role;
        driver = getDriver();
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        Thread.sleep(3000);
        driver.get("http://wcsduv028c.machine.test.group:10000/netreveal/loginPerform.do");
        Thread.sleep(6000);
        driver.findElement(LoginPage.username).sendKeys("TMUL2CL1");
        driver.findElement(LoginPage.password).sendKeys("Systest@2");
        driver.findElement(By.xpath("//*[@id='loginForm']/button")).click();
    }

    @Given("^User logs into NetReveal LbgDevUser$")
    public void userLogsIntoNetRevealLbgDevUser() throws Throwable {
        String role = "lbgdev";
        Constants.currentUserRole = role;
        Constants.currentUsername = "LBG Developer";
        driver = getDriver();
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        url = property.getProperty("URL");
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                driver.findElement(LoginPage.username).sendKeys("lbgdev");
                driver.findElement(LoginPage.password).sendKeys("Password1");
                driver.findElement(By.xpath("//*[@id='loginForm']/button")).click();
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal HRCMUKHybridUser$")
    public void userLogsIntoNetRevealHrcmUkHybridUser() throws Throwable {
        String role = "";
        Constants.currentUserRole = role;
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                driver.findElement(LoginPage.username).sendKeys("hrcmukhybrid");
                driver.findElement(LoginPage.password).sendKeys("Password1");
                driver.findElement(By.xpath("//*[@id='loginForm']/button")).click();
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal LBGBasicHybridUser$")
    public void userLogsIntoNetRevealLbgBasicHybridUser() throws Throwable {
        String role = "lbgbasichybrid";
        Constants.currentUserRole = role;
        Constants.currentUsername = "LBG Basic Hybrid";
        driver = getDriver();
        url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                driver.findElement(LoginPage.username).sendKeys("lbgbasichybrid");
                driver.findElement(LoginPage.password).sendKeys("Password1");
                driver.findElement(By.xpath("//*[@id='loginForm']/button")).click();
                break;
            } catch (Exception e) {
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
    }

    @Given("^User logs into NetReveal \"([^\"]*)\"$")
    public void userLogsIntoNetReveal(String username) throws Throwable {
        driver = getDriver();
        String url = property.getProperty("URL");
        driver.manage().timeouts().pageLoadTimeout(20, TimeUnit.SECONDS);
        driver.manage().timeouts().implicitlyWait(20, TimeUnit.SECONDS);
        driver.get(url);
        Element.Wait(LoginPage.username);
        while (true) {
            try {
                visibilityOfElement(LoginPage.username);
                Element.enterText(LoginPage.username, "UserName", username);
                if (username.equalsIgnoreCase("adminfiu") || username.equalsIgnoreCase("adminuk")) {
                    String password1 = property.getProperty("Password1");
                    Element.enterText(LoginPage.password, "UserName", password1);
                } else if (username.equalsIgnoreCase("lbghybridbasic")) {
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
                visibilityOfElement(HomePage.userIcon);
                HomePageComponents.logout();
            }
        }
        visibilityOfElement(HomePage.userIcon);
        switch (username) {
            case "teamleaderuk":
                Constants.currentUserRole = "SupervisorUK";
                Constants.currentUsername = "Team Leader UK";
                break;
            case "l2investigatoruk":
                Constants.currentUserRole = "InvestigatorL2UK";
                Constants.currentUsername = "L2 Investigator UK";
                break;
            case "l1investigatoruk":
                Constants.currentUserRole = "InvestigatorL1UK";
                Constants.currentUsername = "L1 Investigator UK";
                break;
            case "qauk":
                Constants.currentUserRole = "QAUK";
                Constants.currentUsername = "QAUK";
                break;
            case "l2invconsents":
                Constants.currentUserRole = "l2invconsents";
                Constants.currentUsername = "l2invconsents l2invconsents";
                break;
            case "L2investigatorfmuk":
                Constants.currentUserRole = "L2 FM Investigator";
                Constants.currentUsername = "L2 FM Investigator";
                break;
            case "Techopsuk":
                Constants.currentUserRole = "Tech Ops UK";
                Constants.currentUsername = "Tech Ops UK";
                break;
            case "l2investigatorplusl2cb":
                Constants.currentUserRole = "l2investigatorplusl2cb l2investigatorplusl2cb";
                Constants.currentUsername = "l2investigatorplusl2cb l2investigatorplusl2cb";
                break;
            case "l2investigatoris":
                Constants.currentUserRole = "L2 Investigator IS";
                Constants.currentUsername = "L2 Investigator IS";
        }
    }
}