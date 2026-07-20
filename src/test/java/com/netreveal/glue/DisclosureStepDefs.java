package com.netreveal.glue;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.ReasonAndCommentPage;
import com.netreveal.pages.menuItems.groupWork.AllDisclosuresPage;
import com.netreveal.pages.menuItems.myWork.myCases.CreateCasePage;
import com.netreveal.pages.other.CaseDetailsPage;
import com.netreveal.pages.other.DisclosureAuditLogPage;
import com.netreveal.pages.other.DisclosureDetailsPage;
import com.netreveal.pages.other.EfileDetailsPage;
import com.netreveal.support.ScenarioDataContainer;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.List;
import java.util.Map;

public class DisclosureStepDefs {
    private AllDisclosuresPage allDisclosuresPage;
    private DisclosureDetailsPage disclosureDetailsPage;
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private CaseDetailsPage caseDetailsPage;
    private DisclosureAuditLogPage disclosureAuditLogPage;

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
        caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.createDisclosure();
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.getDisclosureIdRTM();
        disclosureDetailsPage.validateDisclosureForRTM();
    }

    @When("^I create a disclosure if \"(.*)\"$")
    public void iCreateADisclosureIf(String isCreateReqd) {
        if (Boolean.parseBoolean(isCreateReqd)) {
            CreateCasePage createCasePage = CreateCasePage.initCreateCasePage();
            createCasePage.createCaseRTM();
            caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
            caseDetailsPage.createDisclosure();
            disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
            disclosureDetailsPage.getDisclosureIdRTM();
        }
    }

    @When("^I validate the disclosure if \"(.*)\"$")
    public void iValidateTheDisclosureIf(String isValidationReqd) {
        if (Boolean.parseBoolean(isValidationReqd)) {
            disclosureDetailsPage.validateDisclosureForRTM();
        }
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

    @When("I click on Revoke Approval button for disclosure")
    public void iClickOnRevokeApprovalButtonForDisclosure() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.clickDisclosureRevokeApprovalButton();
    }

    @When("I click on \"Submit Disclosure For Review\" button on disclosure details page")
    public void iClickOnSubmitButtonForDisclosure() {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.clickDisclosureDetailsSubmitButton();
    }

    @When("I click on \"Submit Disclosure for Approval\" button on disclosure details page")
    public void iClickOnSubmitDisclosureForApprovalButtonOnDisclosureDetailsPage() {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.clickSubmitDisclosureForApprovalButtonOnDisclosureDetailsPage();
    }

    @When("I click on \"Approve\" button on disclosure details page")
    public void iClickOnApproveDisclosureButtonOnDisclosureDetailsPage() {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.clickApproveDisclosureButtonOnDisclosureDetailsPage();
    }

    @When("I click on \"Delete\" button on disclosure details page")
    public void iClickOnDeleteButtonOnDisclosureDetailsPage() {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.clickDisclosureDetailsDeleteButton();
    }

    @When("I click on \"Rework from Pending Review\" button on disclosure details page")
    public void iClickOnReworkFromPendingReviewButtonOnDisclosureDetailsPage() {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.clickDisclosureDetailsReworkDisclosureButton();
    }

    @When("I click on \"Decline from Pending Review\" button on disclosure details page")
    public void iClickOnDeclineFromPendingReviewButtonOnDisclosureDetailsPage() {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.clickDisclosureDetailsDeclineDisclosureButton();
    }

    @When("I click on \"Rework from Pending Approval\" button on disclosure details page")
    public void iClickOnReworkFromPendingApprovalButtonOnDisclosureDetailsPage() {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.clickDisclosureDetailsReworkFromDpaDisclosureButton();
    }

    @When("I click on \"Decline from Pending Approval\" button on disclosure details page")
    public void iClickOnDeclineFromPendingApprovalButtonOnDisclosureDetailsPage() {
        disclosureDetailsPage = DisclosureDetailsPage.initDisclosureDetailsPage();
        disclosureDetailsPage.clickDisclosureDetailsDeclineFromDpaDisclosureButton();
    }

    @When("^I fill reason as \"(.*)\" and \"(.*)\" as \"(.*)\" on Submit Disclosure For Review page$")
    public void iFillReasonAsAndReviewerAsOnSubmitDisclosureForReviewPage(String reason, String role, String user) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        if (role.equalsIgnoreCase("reviewer")) {
            reasonAndCommentPage.fillReasonFillCommentIfMandatorySelectReviewerAndClickOnPerform(reason, user);
        } else if (role.equalsIgnoreCase("approver")) {
            reasonAndCommentPage.fillReasonFillCommentIfMandatorySelectApproverAndClickOnPerform(reason, user);
        } else if (role.isEmpty()) {
            reasonAndCommentPage.fillReasonFillCommentIfMandatoryAndClickOnApprove(reason);
        }
    }

    @When("^I fill reason as \"(.*)\" and comment if mandatory on Reason and Comment page$")
    public void iFillReasonAsAndCommentIfMandatoryOnReasonAndCommentPage(String reason) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        reasonAndCommentPage.fillReasonFillCommentIfMandatoryAndClickOnSave(reason);
    }

    @When("^I fill reason as \"(.*)\" and comment if mandatory on Reason and Comment page and click on \"Revoke\" button$")
    public void iFillReasonAsAndCommentIfMandatoryOnReasonAndCommentPageAndClickOnRevokeButton(String reason) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        reasonAndCommentPage.fillReasonFillCommentIfMandatoryAndClickOnRevoke(reason);
    }

    @When("^I fill reason as \"(.*)\" and comment if mandatory on Reason and Comment page and click on \"Rework\" button$")
    public void iFillReasonAsAndCommentIfMandatoryOnReasonAndCommentPageAndClickOnReworkButton(String reason) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        reasonAndCommentPage.fillReasonFillCommentIfMandatoryAndClickOnRework(reason);
    }

    @When("^I fill reason as \"(.*)\" and comment if mandatory on Reason and Comment page and click on \"Decline\" button$")
    public void iFillReasonAsAndCommentIfMandatoryOnReasonAndCommentPageAndClickOnDeclineButton(String reason) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        reasonAndCommentPage.fillReasonFillCommentIfMandatoryAndClickOnDecline(reason);
    }


    @Then("^I validate disclosure linked case status is \"(.*)\" if \"(.*)\"$")
    public void iValidateDisclosureLinkedCaseStatusIs(String status, String isStatusValidationReqd) {
        if (Boolean.parseBoolean(isStatusValidationReqd)) {
            allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
            allDisclosuresPage.clickDisclosureLinkedCaseName();
            caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
            caseDetailsPage.iWaitUntilUserIsPresentOnCaseDetails();
            String actualCaseStatus = caseDetailsPage.getCaseStatus();
            if (!actualCaseStatus.equalsIgnoreCase(status)) {
                throw new RuntimeException("Actual case status: " + actualCaseStatus + " does not match expected status: " + status);
            }
            CommonNetRevealPage commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
            commonNetRevealPage.clickBackButton();
        }
    }

    @Then("^I assert disclosure audit log row \"(.*)\" if \"(.*)\"$")
    public void iAssertDisclosureAuditLogRow(String rowNum, String isReqd, DataTable dataTable) {
        if (Boolean.parseBoolean(isReqd)) {
            allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
            allDisclosuresPage.clickDisclosureAuditLogButton();
            disclosureAuditLogPage = DisclosureAuditLogPage.initDisclosureAuditLogPage();
            List<Map<String, String>> data = dataTable.asMaps(String.class, String.class);
            disclosureAuditLogPage.searchAuditLogByPerformedToday();
            disclosureAuditLogPage.assertAuditLogRow(rowNum, data);
        }
    }

    @When("I select first disclosure checkbox from All Disclosures page")
    public void iSelectFirstDisclosureCheckboxFromAllDisclosuresPage() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.selectFirstDisclosureCheckbox();
    }

    @When("I click on Assign button in All Disclosures page")
    public void iClickOnAssignButtonInAllDisclosuresPage() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.clickAssignButton();
    }

    @When("I click on Add To E-File button in All Disclosures page")
    public void iClickOnAddToEFileButtonInAllDisclosuresPage() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.clickAddToEFileButton();
    }

    @When("^I search and select user \"(.*)\" on the Search EIM User Page for Assign Disclosure$")
    public void iSearchAndSelectUserOnTheSearchEIMUserPageForAssignDisclosure(String user) {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.searchAndSelectEimUserToAssignDisclosureTo(user);
    }

    @When("^I create a disclosure, validate it and change status to \"Disclosure Pending Review\"$")
    public void iCreateADisclosureValidateItAndChangeStatusToDisclosurePendingReview() {
        StepDefs stepDefs = new StepDefs();
        iCreateADisclosureAndValidateIt();
        iClickOnSubmitButtonForDisclosure();
        iFillReasonAsAndReviewerAsOnSubmitDisclosureForReviewPage("SAR requiring review", "reviewer", "B2BC AML Compliance Officer 01 Test");
    }

    @When("^I create a disclosure, validate it and change status to \"Disclosure Pending Approval\"$")
    public void iCreateADisclosureValidateItAndChangeStatusToDisclosurePendingApproval() {
        StepDefs stepDefs = new StepDefs();
        iCreateADisclosureValidateItAndChangeStatusToDisclosurePendingReview();
        stepDefs.iAmOnMainMenu();
        stepDefs.iOpenMenuItem("Group Work->All Disclosures");
        iChangeSearchViewToOnAllDisclosuresPage("FinCEN");
        iSearchDisclosureWithTextFieldAndValue("Disclosure ID", "");
        iClickOnEditButtonForDisclosure();
        iClickOnSubmitDisclosureForApprovalButtonOnDisclosureDetailsPage();
        iFillReasonAsAndReviewerAsOnSubmitDisclosureForReviewPage("Approval to Disclose", "approver", "B2BC AML SAR approver/efiling/admin 01 Test");
    }

    @When("^I create a disclosure, validate it and change status to \"Disclosure Approved\"$")
    public void iCreateADisclosureAndValidateItAndChangeStatusToDisclosureApproved() {
        StepDefs stepDefs = new StepDefs();
        iCreateADisclosureValidateItAndChangeStatusToDisclosurePendingApproval();
        stepDefs.iLogOut();
        stepDefs.iLogIntoNetRevealAs("test_b2bc_aml_sar_01");
        stepDefs.iAmOnMainMenu();
        stepDefs.iOpenMenuItem("Group Work->All Disclosures");
        iChangeSearchViewToOnAllDisclosuresPage("FinCEN");
        iSearchDisclosureWithTextFieldAndValue("Disclosure ID", "");
        iClickOnEditButtonForDisclosure();
        iClickOnApproveDisclosureButtonOnDisclosureDetailsPage();
        iFillReasonAsAndReviewerAsOnSubmitDisclosureForReviewPage("Approve Disclosure", "", "");
    }

    @When("^I create a disclosure, validate it and change status to \"Added to E-File\"$")
    public void iCreateADisclosureAndValidateItAndChangeStatusToAddedToEfile() {
        StepDefs stepDefs = new StepDefs();
        iCreateADisclosureAndValidateItAndChangeStatusToDisclosureApproved();
        stepDefs.iAmOnMainMenu();
        stepDefs.iOpenMenuItem("Group Work->All Disclosures");
        iChangeSearchViewToOnAllDisclosuresPage("FinCEN");
        iSearchDisclosureWithTextFieldAndValue("Disclosure ID", "");
        try {
            allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
            allDisclosuresPage.validateFirstDisclosureStatus("Disclosure Approved");
            allDisclosuresPage.selectFirstDisclosureCheckbox();
            allDisclosuresPage.clickAddToEFileButton();
            if (allDisclosuresPage.isErrorMessageDisplayed()) {
                throw new RuntimeException("Batch Add to E-file completed automatically, hence E-File id will be taken from All disclosures page");
            }
            EfileDetailsPage efileDetailsPage = EfileDetailsPage.initEfileDetailsPage();
            efileDetailsPage.getEfileId();
        } catch (RuntimeException e) {
            allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
            allDisclosuresPage.validateFirstDisclosureStatus("Added To E-File");
            allDisclosuresPage.getEfileIdFromAllDisclosures();
        }
    }
}
