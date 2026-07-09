package com.netreveal.glue;

import com.netreveal.pages.ReasonAndCommentPage;
import com.netreveal.pages.menuItems.groupWork.AllDisclosuresPage;
import com.netreveal.pages.menuItems.myWork.myCases.CreateCasePage;
import com.netreveal.pages.other.CaseDetailsPage;
import com.netreveal.pages.other.DisclosureDetailsPage;
import com.netreveal.support.ScenarioDataContainer;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

public class DisclosureStepDefs {
    private AllDisclosuresPage allDisclosuresPage;
    private DisclosureDetailsPage disclosureDetailsPage;
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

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

    @When("I create a disclosure and validate it")
    public void iCreateADisclosureAndValidateIt() {
        CreateCasePage createCasePage = CreateCasePage.initCreateCasePage();
        createCasePage.createCaseRTM();
        CaseDetailsPage caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.createDisclosure();
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.getDisclosureIdRTM();
        disclosureDetailsPage.validateDisclosureForRTM();
    }

    @When("^I search disclosure with text field \"(.*)\" and value \"(.*)\"$")
    public void iSearchDisclosureWithTextFieldAndValue(String textField, String value) {
        String valueToFilter = value;
        if (textField.equals("Disclosure ID") && value.isEmpty()) {
            valueToFilter = scenarioDataContainer.getValue("disclosureIdRTM");
        }
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.searchDisclosureWithTextFieldAndValue(textField, valueToFilter);
        allDisclosuresPage.clickSearchDisclosureButton();
    }

    @Then("^I validate status of first disclosure is \"(.*)\"$")
    public void iValidateStatusOfFirstDisclosureIs(String status) {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.validateFirstDisclosureStatus(status);
    }

    @When("I click on edit button for disclosure")
    public void iClickOnEditButtonForDisclosure() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.clickDisclosureEditButton();
    }

    @When("I click on Submit Disclosure For Review button on disclosure details page")
    public void iClickOnSubmitButtonForDisclosure() {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.clickDisclosureDetailsSubmitButton();
    }

    @When("^I fill reason as \"(.*)\" and reviewer as \"(.*)\" on Submit Disclosure For Review page$")
    public void iFillReasonAsAndReviewerAsOnSubmitDisclosureForReviewPage(String reason, String reviewer) {
        ReasonAndCommentPage reasonAndCommentPage = new ReasonAndCommentPage();
        reasonAndCommentPage.validateReasonFillCommentIfMandatorySelectReviewerAndClickOnPerform(reason, reviewer);
    }
}
