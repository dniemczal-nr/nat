package com.netreveal.glue;

import com.netreveal.pages.menuItems.watchlistManager.BusinessAreaProcessingPage;
import com.netreveal.support.SimpleSupport;
import cucumber.api.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

public class WatchlistManagerStepDefs {
    private Logger logger = LogManager.getLogger(AdministrationStepDefs.class);
    private SimpleSupport simpleSupport;
    private BusinessAreaProcessingPage businessAreaProcessingPage;

    @When("^I select \"(.*)\" from Business Area dropdown on Business Area Processing page$")
    public void iSelectFromBusinessAreaDropdownOnBusinessAreaProcessingPage(String businessAreaOption) {
        businessAreaProcessingPage = BusinessAreaProcessingPage.initBusinessAreaProcessingPage();
    }
}
