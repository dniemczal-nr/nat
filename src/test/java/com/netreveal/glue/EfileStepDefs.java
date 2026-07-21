package com.netreveal.glue;

import com.netreveal.pages.menuItems.groupWork.AllEFilesPage;
import com.netreveal.pages.other.EFileAuditLogPage;
import com.netreveal.pages.other.EfileDetailsPage;
import com.netreveal.support.ScenarioDataContainer;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.util.List;
import java.util.Map;

public class EfileStepDefs {
    private AllEFilesPage allEFilesPage;
    private EfileDetailsPage efileDetailsPage;
    private EFileAuditLogPage efileAuditLogPage;


    @When("^I search E-File with text field \"(.*)\" and value \"(.*)\"$")
    public void iSearchEFileWithTextFieldAndValue(String textField, String value) {
        String valueToFilter = value;
        if (textField.equals("E-File ID") && value.isEmpty()) {
            ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
            valueToFilter = scenarioDataContainer.getValue("eFileIdRTM");
        }
        allEFilesPage = AllEFilesPage.initAllEFilesPage();
        allEFilesPage.searchDisclosureWithTextFieldAndValue(textField, valueToFilter);
        allEFilesPage.clickSearch();
    }

    @When("I click on first E-File id from All E-Files Page")
    public void iClickOnFirstEFileIdFromAllEFilesPage() {
        allEFilesPage = AllEFilesPage.initAllEFilesPage();
        allEFilesPage.clickFirstEFileIdFromAllEFilesTable();
        efileDetailsPage = EfileDetailsPage.initEfileDetailsPage();
        efileDetailsPage.validateUserPresentOnEfileDetailsPage();
    }

    @When("I click on Reject E-File Button on E-File details page")
    public void iClickOnRejectEFileButtonOnEFileDetailsPage() {
        efileDetailsPage = EfileDetailsPage.initEfileDetailsPage();
        efileDetailsPage.iClickRejectEFileButton();
    }

    @Then("^I validate status of E-File is \"(.*)\"$")
    public void iValidateStatusOfEFileIs(String status) {
        efileDetailsPage = EfileDetailsPage.initEfileDetailsPage();
        efileDetailsPage.validateEFileStatus(status);
    }

    @Then("^I assert E-File audit log row \"(.*)\" if \"(.*)\"$")
    public void iAssertEFileAuditLogRow(String rowNum, String isReqd, DataTable dataTable) {
        if (Boolean.parseBoolean(isReqd)) {
            efileDetailsPage = EfileDetailsPage.initEfileDetailsPage();
            efileDetailsPage.iClickOnAuditLogTab();
            efileAuditLogPage = EFileAuditLogPage.initEFileAuditLogPage();
            List<Map<String, String>> data = dataTable.asMaps(String.class, String.class);
            efileAuditLogPage.assertAuditLogRow(rowNum, data);
        }
    }

    @When("I click on Add Comment Tab")
    public void iClickOnAddCommentTab() {
        efileDetailsPage = EfileDetailsPage.initEfileDetailsPage();
        efileDetailsPage.iClickOnAddCommentTab();
    }

    @When("^I enter comment as \"(.*)\" and click on save$")
    public void iEnterCommentAs(String comment) {
        efileDetailsPage = EfileDetailsPage.initEfileDetailsPage();
        efileDetailsPage.addCommentToEFile(comment);
        efileDetailsPage.iClickOnSaveCommentButton();
    }

    @When("^I get the Acknowledgement file filename and enter as BSA Tracking Id as \"(.*)\"$")
    public void iGetTheAcknowledgementFileFilenameAndEnterAsBsaTrackingId(String value) {
        efileDetailsPage = EfileDetailsPage.initEfileDetailsPage();
        efileDetailsPage.getAckFileName();
        efileDetailsPage.incrementAckFilenameAndSave();
        String valueToFilter = value;
        if (value.isEmpty()) {
            ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
            valueToFilter = scenarioDataContainer.getValue("ackFilenameWithoutExtRTM");
        }
        efileDetailsPage.enterBsaTrackingId(valueToFilter);
    }

    @When("I click on Add BSA Tracking ID button")
    public void iClickOnAddBSATrackingIdButton() {
        efileDetailsPage = EfileDetailsPage.initEfileDetailsPage();
        efileDetailsPage.clickAddBSATrackingIdButton();
    }

    @When("I upload Acknowledgement file on E-File details page")
    public void iUploadAcknowledgementFileOnEFileDetailsPage() {
        efileDetailsPage = EfileDetailsPage.initEfileDetailsPage();
        efileDetailsPage.iClickOnEFileDetailsTab();
        efileDetailsPage.uploadAckFile();
    }

    @When("I click on save button on E-File details page")
    public void iClickOnSaveButtonOnEFileDetailsPage() {
        efileDetailsPage = EfileDetailsPage.initEfileDetailsPage();
        efileDetailsPage.iClickOnSaveCommentButton();
    }
}
