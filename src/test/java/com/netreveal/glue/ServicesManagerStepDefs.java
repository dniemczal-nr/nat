package com.netreveal.glue;

import com.netreveal.pages.menuItems.servicesManager.AcquisitionProgressPage;
import com.netreveal.support.ScenarioDataContainer;
import io.cucumber.java.en.When;

public class ServicesManagerStepDefs {
    private AcquisitionProgressPage aquisitionProgressPage;
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    @When("I am getting endofday value from Acquisition Progress page")
    public void iAmGettingEndofdayValueFromAcquisitionProgressPage() {
        aquisitionProgressPage = AcquisitionProgressPage.initAcquisitionProgressPage();
        aquisitionProgressPage.storeEndOfDay();
    }

    @When("I increment the latest endofday from Acquisition Progress page by one")
    public void iIncrementTheLatestEndofdayFromAquisitionProgressPageByOne() {
        aquisitionProgressPage = AcquisitionProgressPage.initAcquisitionProgressPage();
        String endOfDayPlusOne = aquisitionProgressPage.incrementDateByOne();
        scenarioDataContainer.putValue("envelopEndofdayPlusOne", endOfDayPlusOne);
    }
}