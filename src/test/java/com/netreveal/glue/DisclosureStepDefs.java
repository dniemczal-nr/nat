package com.netreveal.glue;

import com.netreveal.pages.menuItems.groupWork.AllDisclosuresPage;
import com.netreveal.pages.other.DisclosureDetailsPage;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class DisclosureStepDefs {
    private AllDisclosuresPage allDisclosuresPage;
    private DisclosureDetailsPage disclosureDetailsPage;

    @Then("I verify user is present on edit disclosure page")
    public  void iVerifyUserIsPresentOnEditDisclosurePage() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.verifyUserIsPresentOnEditDisclosurePage();
    }

    @When("^I change search view to \"(.*)\" on All Disclosures Page$")
    public void iChangeSearchViewToOnAllDisclosuresPage(String view) {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.changeSearchView(view);
    }

    @When("I am searching for all disclosures created today")
    public void iAmSearchingForAllDisclosuresCreatedToday() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.searchDisclosuresCreatedToday();
        allDisclosuresPage.clickSearch();
    }

    @When("I click on search button on all disclosures page")
    public void iClickOnSearchButtonOnAllDisclosuresPage() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.clickSearch();
    }

    @When("I click on Preview button for the first disclosure in the list")
    public void iClickOnPreviewButtonForTheFirstDisclosureInTheList() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.clickPreviewButtonForFirstDisclosure();
    }

    @Then("I Validate that report pdf is downloaded successfully")
    public void iValidateThatReportPdfIsDownloadedSuccessfully() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.validateReportPdfIsDownloadedSuccessfully();
    }
}
