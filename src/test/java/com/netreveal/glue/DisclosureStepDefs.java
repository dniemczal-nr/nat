package com.netreveal.glue;

import com.netreveal.pages.menuItems.groupWork.AllDisclosuresPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Utils;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.junit.Assert;

import java.util.List;
import java.util.Map;

public class DisclosureStepDefs {
    private AllDisclosuresPage allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
    private Utils utils = new Utils();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    @When("^I am providing and submitting a search criteria on All Disclosures:$")
    public void iAmProvidingAndSubmittingASearchCriteriaOnAllDisclosures(DataTable dataTable) {
        List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.fillAllDisclosureFields(list);
        allDisclosuresPage.clickSearch();
    }

    @When("^I select the first available case on All Disclosures Page$")
    public void iSelectTheFirstAvailableCaseOnAllDisclosuresPage() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.selectFirstAvailableCase();
    }

    @When("^I select the first available case to edit on All Disclosures Page$")
    public void iSelectTheFirstAvailableCaseToEditOnAllDisclosuresPage() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.selectFirstAvailableCaseToEdit();
    }

    @When("^I select the first available case to review NCA Errors on All Disclosures Page$")
    public void iSelectTheFirstAvailableCaseToReviewNCAErrorsOnAllDisclosuresPage() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.selectFirstAvailableCaseToReviewNCAErrors();
    }

    @When("^I select the first available case to enter moratorium on All Disclosures Page$")
    public void iSelectTheFirstAvailableCaseToEditMoratoriumOnAllDisclosuresPage() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.selectFirstAvailableCaseToEditMoratorium();
    }

    @When("^I select the first available case to view on All Disclosures Page$")
    public void iSelectTheFirstAvailableCaseToViewOnAllDisclosuresPage() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.selectFirstAvailableCaseToView();
    }

    @When("^I select the first available case to see audit log on All Disclosures Page$")
    public void iSelectTheFirstAvailableCaseToSeeAuditLogOnAllDisclosuresPage() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.selectFirstAvailableCaseToSeeAuditLog();
    }

    @When("I remember first disclosure on All Disclosures Page")
    public void iRememberFirstDisclosureFromAllDisclosuresPage() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        scenarioDataContainer.putValue("disclosureID", allDisclosuresPage.getFirstDisclosureIDFromAllDisclosures());
        System.out.println(scenarioDataContainer.getValue("disclosureID"));
    }

    @When("I remember first case on All Disclosures Page")
    public void iRememberFirstCaseFromAllDisclosuresPage() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        scenarioDataContainer.putValue("caseID", allDisclosuresPage.getFirstCaseIDFromAllDisclosures());
        System.out.println(scenarioDataContainer.getValue("caseID"));
    }

    @Then("I assert that remembered disclosure has status {string}")
    public void iAssertThatRememberedDisclosureHasStatus(String expectedStatus) {
        String disclosureId = String.valueOf(scenarioDataContainer.getValue("disclosureID"));
        String actualStatus = allDisclosuresPage.getStatusForDisclosureId(disclosureId);
        Assert.assertEquals("Disclosure status does not match for ID: " + disclosureId, expectedStatus, actualStatus);
    }

    @When("I choose option Send File for remembered disclosure")
    public void iChooseOptionSendFileForRememberedDisclosure() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        String disclosureId = scenarioDataContainer.getValue("disclosureID").toString();
        allDisclosuresPage.chooseSendFileForDisclosure(disclosureId);
    }

    @When("I open audit log for remembered disclosure")
    public void iOpenAuditLogForRememberedDisclosure() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        String disclosureId = String.valueOf(scenarioDataContainer.getValue("disclosureID"));
        allDisclosuresPage.openAuditLogForDisclosure(disclosureId);
    }

    @Then("^I assert that I can click Edit option on All Disclosures page$")
    public void iAssertThatICanClickEditOptionOnAllDisclosuresPage() {
        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        allDisclosuresPage.assertEditOptionIsClickable();
    }

    @Then("^I assert that all links for Pending Approval are on All Disclosures page$")
    public void iAssertThatThereIsEditLink() {
        allDisclosuresPage.assertAllDisclosureLinksExist();
    }

    @When("I am searching for remembered disclosure on All Disclosures Page")
    public void iAmSearchingForRememberedDisclosureOnAllDisclosuresPage() {

        allDisclosuresPage = AllDisclosuresPage.initAllDisclosuresPage();
        String disclosureId = String.valueOf(scenarioDataContainer.getValue("disclosureID"));
        allDisclosuresPage.enterDisclosureId(disclosureId);
        allDisclosuresPage.clickSearch();
    }

}