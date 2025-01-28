package com.netreveal.glue;

import com.netreveal.pages.LoginQuicknavHelperPage;
import io.cucumber.java.en.When;

public class QuickNavHelperStepDefs {
    @When("I go search all alerts using driver and check the time")
    public void iGoSearchAllAlertsUsingDriverAndCheckTheTime() {
        long currentTime = System.currentTimeMillis();
        LoginQuicknavHelperPage.initMyTempPage().searchAllAlerts();
        long timeTaken = System.currentTimeMillis() - currentTime;
        System.out.println("Time taken to search all alerts: " + timeTaken + " milliseconds");
    }

    @When("I go search all alerts using normal methods and check time")
    public void iGoSearchAllAlertsUsingNormalMethodsAndCheckTime() {
        var defs = new StepDefs();
        long currentTime = System.currentTimeMillis();
        defs.iLogIntoNetRevealAs("admin");
        defs.iAssertThatHomeHeaderIsAvailable();
        defs.iLogOut();
        defs.iAssertThatIAmOnTheNetRevealLoginPage();
        long timeTaken = System.currentTimeMillis() - currentTime;
        System.out.println("Time taken to search all alerts: " + timeTaken + " milliseconds");
    }
}
