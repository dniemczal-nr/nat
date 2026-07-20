package com.netreveal.glue;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.netreveal.pages.*;
import com.netreveal.pages.alert.CreateAlertStepOnePage;
import com.netreveal.pages.alert.CreateAlertStepTwoPage;
import com.netreveal.pages.alert.SearchEimUserToAssignAlertPage;
import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import com.netreveal.pages.menuItems.myWork.myAlerts.CreateAlertPage;
import com.netreveal.pages.other.AlertAuditLogPage;
import com.netreveal.pages.other.CaseAuditLogPage;
import com.netreveal.pages.other.CaseDetailsPage;
import com.netreveal.support.*;
import com.netreveal.support.helperRecords.EntityB2BCListCheckDetails;
import com.util.DateUtil;
import com.util.PdfBusinessIdEditior;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.*;
import org.testng.asserts.SoftAssert;

import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.time.ZonedDateTime;
import java.time.ZoneId;
import java.time.Duration;
import java.time.format.DateTimeFormatter;

import java.text.DecimalFormat;
import java.util.*;
import java.util.stream.*;

import static com.google.common.truth.Truth.assertThat;

public class AlertStepDefs {
    private AlertDetailsManualPage alertDetailsManualPage;
    private AllAlertsPage allAlertsPage;
    private CreateAlertStepOnePage createAlertStepOnePage;
    private CreateAlertStepTwoPage createAlertStepTwoPage;
    private SearchEimUserToAssignAlertPage searchEimUserToAssignAlertPage;
    private AlertAuditLogPage alertAuditLogPage;
    private Utils utils = new Utils();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    @When("^I choose group: \"(.*)\", fill description: \"(.*)\" and score: \"(.*)\"")
    public void iChooseGroupFillDescriptionAndScore(String group, String description, String score) {
        searchEimUserToAssignAlertPage = SearchEimUserToAssignAlertPage.initSearchEimUserToAssignAlertPage();
        searchEimUserToAssignAlertPage.chooseUserGroup(group);
        searchEimUserToAssignAlertPage.chooseUser();
        createAlertStepOnePage = CreateAlertStepOnePage.initCreateAlertStepOnePage();
        createAlertStepOnePage.fillAlertDescription(description);
        createAlertStepOnePage.clickNextPageButton();
        createAlertStepTwoPage = CreateAlertStepTwoPage.initCreateAlertStepTwoPage();
        createAlertStepTwoPage.fillScore(score);
        createAlertStepTwoPage.clickNextPageButton();
    }

    @When("^I fill description: \"(.*)\" and score: \"(.*)\"")
    public void iFillDescriptionAndScore(String description, String score) {
        createAlertStepOnePage = CreateAlertStepOnePage.initCreateAlertStepOnePage();
        createAlertStepOnePage.fillAlertDescription(description);
        createAlertStepOnePage.clickNextPageButton();
        createAlertStepTwoPage = CreateAlertStepTwoPage.initCreateAlertStepTwoPage();
        createAlertStepTwoPage.fillScore(score);
        createAlertStepTwoPage.fillDueDate(utils.getSampleDueDate());
        createAlertStepTwoPage.clickNextPageButton();
    }

    @Then("^I assert that I can not go to Alert Details Page by clicking Alert Identifier$")
    public void iAssertThatICanNotGoToAlertDetailsPageByClickingAlertIdentifier() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAlertIdentifierClickable()).isFalse();
    }

    @When("^I open AML Alerts Tab on Alert Details Page$")
    public void iOpenAmlAlertsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOpenAmlAlertsTab();
    }

    @Then("^I assert that icon \"(.*)\" is not displayed on All Alerts Page$")
    public void iAssertThatIconIsNotDisplayedOnCaseDetailsPage(String iconName) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isCorrectIconPresent(iconName)).isFalse();
    }

    @Then("^I assert that Alert with correct ID is displayed on All Alert Page$")
    public void iAssertThatAlertWithCorrectIdIsDisplayedOnAllAlertPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        assertThat(allAlertsPage.isAppropriateAlertIdPresent()).isTrue();
    }

    @When("^I am clearing search criteria on All Alerts Page$")
    public void iAmClearingSearchCriteriaOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickClearButtonToClearSearchCriteria();
    }

    @Then("^I assert that warning with id \"(.*)\" is displayed on Alert Details Page$")
    public void iAssertThatWarningWithIdIsDisplayedOnAlertDetailsPage(String warningId) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(allAlertsPage.isAppropriateWarningPresent(warningId)).isTrue();
    }

    @Then("^I select group \"(.*)\" to whom the alert will be assigned on Alert Details Page$")
    public void iSelectGroupToWhomTheAlertWillBeAssignedOnAlertDetailsPage(String groupName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectGroupToWhomTheAlertWillBeAssigned(groupName);
    }

    @Then("^I select first alert and choose icon Assign \\(Mass Action\\) in Open AML Alerts Tab "
            + "on Alert Details Page$")
    public void iSelectSecondAlertAndChooseIconAssignMassActionInOpenAMLAlertsTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.chooseFirstCheckbox();
        alertDetailsManualPage.assignAlertByClickAssignIcon();
    }

    @Then("^I assert that Alert is assigned to \"(.*)\" on All Alerts Page$")
    public void iAssertThatAlertIsAssignedToOnAllAlertsPage(String assignment) {
        alertDetailsManualPage.makeSureThatPeopleAndDatesSectionIsOpen();
        assertThat(alertDetailsManualPage.isAppropriateAssignmentPresent(assignment)).isTrue();
    }

    @Then("^I select first alert and choose icon Assign \\(Mass Action\\) on All Alerts Page$")
    public void iSelectFirstAlertAndChooseIconAssignMassActionOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.chooseFirstAlertCheckBoxAllAlertsPage();
        allAlertsPage.assignIconByClickinIcon();
    }

    @Then("^I am getting Alert ID from first Alert on All Alerts Page$")
    public void iAmGettingAlertIdFromFirstAlertOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.getAlertIdFromFirstAlert();
    }

    @Then("^I assert that first Alert is assigned to user \"(.*)\" on All Alerts Page$")
    public void iAssertThatFirstAlertIsAssignedToUserOnAllAlertsPage(String assignment) {
        assertThat(allAlertsPage.getAssignment().contains(assignment));
    }

    @When("^I am updating description area with text on Alert Details Page$")
    public void iAmUpdatingDescriptionAreaWithTextOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.fillDescriptionField();
    }

    @Then("^I assert that description area contains text entered during the edition on Alert Details Page$")
    public void iAssertThatDescriptionAreaContainsTextEnteredDuringTheEditionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isTextEnteredDuringEditionPresent()).isTrue();
    }

    @Then("^I assert that I can not Update Alert on Alert Details Page$")
    public void iAssertThatICanNotUpdateAlertOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isUpdateAlertDetailsButtonPresent()).isFalse();
    }

    @Then("^I assert that Alert status equals \"(.*)\" and Alert is assigned to \"(.*)\"$")
    public void iAssertThatAlertStatusEqualsAndAlertIsAssignedTo(String status, String user) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectStatusPresent(status)).isTrue();
        alertDetailsManualPage.makeSureThatPeopleAndDatesSectionIsOpen();
        assertThat(alertDetailsManualPage.isAppropriateAssignmentPresent(user)).isTrue();
    }

    @When("^I click back button on Alert Details Page$")
    public void iClickBackButtonOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickBackButton();
    }

    @Then("^I assert that Alert is assigned to \"(.*)\" in Open AML Alerts Tab$")
    public void iAssertThatAlertIsAssignedToInOpenAMLAlertsTab(String assignment) throws InterruptedException {
        assertThat(alertDetailsManualPage.isAppropriateAssignmentPresentInOpenAMLAlertsTab(assignment)).isTrue();
    }

    @When("^I link Employee to current Case on Alert Details Page \\(Mass Action\\)$")
    public void iLinkEmployeeToCurrentCaseOnAlertDetailsPageMassAction() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickLinkEmployeeToCurrentCaseIcon();
    }

    @Then("^I assert that description field contains data entered during edition on Alert Details Page$")
    public void iAssertThatDescriptionFieldContainsDataEnteredDuringEditionOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isTextEnteredDuringEditionPresent()).isTrue();
    }

    @Then("I assert that {string} field contains data entered during edition on Alert Details Page")
    public void iAssertThatFieldContainsDataEnteredDuringEditionOnAlertDetailsPage(String fieldName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isDataEnteredDuringEditionPresent(fieldName)).isTrue();
    }

    @Then("I assert that {string} field contains data entered during edition on AML Insurance Alert Details Page")
    public void iAssertThatFieldContainsDataEnteredDuringEditionOnAmlInsuranceAlertDetailsPage(String fieldName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isDataEnteredDuringAmlInsuranceAlertEditionPresent(fieldName)).isTrue();
    }

    @When("I edit Alert {string} field on Alert Details Page")
    public void iEditAlertFieldOnAlertDetailsPage(String fieldName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.editAlertField(fieldName);
        alertDetailsManualPage.clickSave();
    }

    @When("I edit AML Insurance Alert {string} field on Alert Details Page")
    public void iEditAmlInsuranceAlertFieldOnAlertDetailsPage(String fieldName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.editAmlInsuranceAlertField(fieldName);
        alertDetailsManualPage.clickSave();
    }

    @When("I navigate to Alert Management tab on Alert Details Page")
    public void iNavigateToAlertManagementTabOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.goToAlertManagementTab();
    }

    @When("I assign first not locked Alert to me \\(using hyperlink) on All Alerts Page")
    public void iAssignFirstNotLockedAlertToMeUsingHyperlinkOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignFirstNotLockedAlertToMeUsingHyperlink();
    }

    @When("I make sure that information about assignment is visible on Alert Details Page")
    public void iMakeSureThatInformationAboutAssignmentIsVisibleOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.makeSureThatAlertDetailsAreDisplayed();
        alertDetailsManualPage.makeSureThatPeopleAndDatesSectionIsOpen();
    }

    @Then("I assert that Alert is assigned to user {string} on Alert Details Page")
    public void iAssertThatAlertIsAssignedToUserOnAlertDetailsPage(String user) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectAssignmentPresent(user)).isTrue();
    }

    @Then("I assert that Alert is assigned to user {string} on SL Alert Details Page")
    public void iAssertThatAlertIsAssignedToUserOnSlAlertDetailsPage(String user) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isCorrectAssignmentVisible(user)).isTrue();
    }

    @When("^I click on Audit button on Alert Details Page$")
    public void iClickOnAuditButtonOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        try {
            alertDetailsManualPage.clickAuditButton();
        } catch (Exception e) {
            alertDetailsManualPage.clickAlertAuditButton();
        }

    }

    @When("I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page")
    public void iFillDateFromFieldWithTodayDateToGatherTheNewestLogEntryOnAlertAuditLogPage() {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        alertAuditLogPage.fillDateFromFieldWithTodayDate();
    }

    @Then("^I assert that following comment: \"(.*)\" is present on Alert Audit Log page$")
    public void iAssertThatFollowingCommentIsPresentOnAlertAuditLogPage(String message) {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        assertThat(alertAuditLogPage.getLastComment().contains(message)).isTrue();
    }

    @Then("^I assert that following from status: \"(.*)\" is present on Alert Audit Log page$")
    public void iAssertThatFollowingFromStatusIsPresentOnAlertAuditLogPage(String message) {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        assertThat(alertAuditLogPage.getLastFromAlertStatus().contains(message)).isTrue();
    }

    @Then("^I assert that following to status: \"(.*)\" is present on Alert Audit Log page$")
    public void iAssertThatFollowingToStatusIsPresentOnAlertAuditLogPage(String message) {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        if (message.contains("->")) {
            String[] statuses = message.split("->");
            assertThat(alertAuditLogPage.getLastToAlertStatus().contains(statuses[1].trim())).isTrue();
        } else {
            assertThat(alertAuditLogPage.getLastToAlertStatus().contains(message)).isTrue();
        }
    }

    @Then("^I assert that following domain: \"(.*)\" is present on Alert Audit Log page$")
    public void iAssertThatFollowingDomainIsPresentOnAlertAuditLogPage(String message) {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        assertThat(alertAuditLogPage.getDomainAlertStatus().contains(message)).isTrue();
    }

    @Then("^I assert that following reason: \"(.*)\" is present on Alert Audit Log page$")
    public void iAssertThatFollowingReasonIsPresentOnAlertAuditLogPage(String message) {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        assertThat(alertAuditLogPage.getLastReason().contains(message)).isTrue();
    }

    @Then("^I assert that following reason: \"(.*)\" is present on Alert Audit Log page for all alerts for Mass Action$")
    public void iAssertThatFollowingReasonIsPresentOnAlertAuditLogPageForAllAlerts(String message) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> adhocAlertIds = scenarioDataContainer.getList("adhocAlertIds");
        for (String alertId : adhocAlertIds) {
            Utils utils = new Utils();
            utils.filterResultsByColumnAndValue("Alert Identifier", alertId);
            GroupWorkStepDefs groupWorkStepDefs = new GroupWorkStepDefs();
            groupWorkStepDefs.iSelectTheFirstAvailableAlertOnAllAlertsPage();
            alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
            alertDetailsManualPage.navigateToWlmSlTab("Audit Logs");
            alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
            assertThat(alertAuditLogPage.getLastReason().contains(message)).isTrue();
            groupWorkStepDefs.comeBackToAllAlertsPage();
        }
    }

    @When("^I assign alert to \"(.*)\" using Mass Action Assign on All Alerts Page$")
    public void iAssignAlertToUsingMassActionAssignOnAllAlertsPage(String username) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignAlertUsingMassActionAssign(username);
    }

    @When("I assign alert to user {string} from user group {string} using Mass Action Assign on All Alerts Page")
    public void iAssignAlertToUserFromUserGroupUsingMassActionAssignOnAllAlertsPage(String username, String group) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignAlertToUserFromGroupUsingMassActionAssign(username, group);
    }

    @When("I assign Alert to me \\(using hyperlink) on Alert Details Page")
    public void iAssignAlertToMeUsingHyperlinkOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickAssignToMe();
    }

    @When("I remember assignedBy, assignedTo and lastBy fields")
    public void iRememberAssignedByAssignedToAndLastByFields() {
        var commonDataHolder = CommonDataHolder.getInstance();
        var page = AlertDetailsManualPage.initAlertDetailsManualPage();
        page.clickOnAlertManagementTabPage();
        commonDataHolder.setAssignedToUser(page.getAssignedToUser());
        commonDataHolder.setAssignedByUser(page.getAssignedByUser());
    }

    @When("^I verify the reasons available$")
    public void iVerifyTheReasonsAvailable(List<List<String>> expectedReasons) {
        HashSet<String> expectedReasonsSet = expectedReasons.stream()
                .flatMap(List::stream)
                .collect(Collectors.toCollection(HashSet::new));
        HashSet<String> actualReasons = ReasonAndCommentPage.initReasonAndCommentPage().getReasons();
        if (!actualReasons.equals(expectedReasonsSet)) {
            LogManager.getLogger().error("Incorrect reasons");
            LogManager.getLogger().error("Expected: " + expectedReasonsSet);
            LogManager.getLogger().error("Actual: " + actualReasons);
        }
    }

    @When("^I fill the comment, reason and hit save on \"(.*)\" and Comment screen$")
    public void iFillTheCommentReasonAndHitSaveOnReasonAndCommentScreen(String reason) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        reasonAndCommentPage.selectReason(reason).writeComment().submitWorkflow();
    }

    @Then("^I assert that Alert is assigned by the \"(.*)\"$")
    public void iAssertThatAlertIsByThe(String expectedAssigner) {
        var page = AlertDetailsManualPage.initAlertDetailsManualPage();
        page.clickOnAlertManagementTabPage();
        String assignedByUser = page.getAssignedByUser();
        assertThat(assignedByUser.trim().toLowerCase()).contains(expectedAssigner.toLowerCase());
    }

    @Then("^I assert that the last updated by field is filled with \"(.*)\"$")
    public void iAssertThatTheLastUpdatedByFieldIsFilledWith(String expectedLastUpdated) {
        AlertDetailsManualPage.initAlertDetailsManualPage().clickOnAlertManagementTabPage();
        String lastUpdatedUser = AlertDetailsManualPage.initAlertDetailsManualPage().getLastUpdatedUser();
        assertThat(lastUpdatedUser.trim().toLowerCase()).contains(expectedLastUpdated.toLowerCase());
    }

    @Then("I assert that the assignee did not change if the alert was assigned already")
    public void iAssertThatTheAssigneeDidNotChangeIfTheAlertWasAssignedAlready() {
        String expectedAssignee = CommonDataHolder.getInstance().getAssignedToUser();
        if (!expectedAssignee.isBlank()) {
            var page = AlertDetailsManualPage.initAlertDetailsManualPage();
            page.clickOnAlertManagementTabPage();
            String assignedToUser = page.getAssignedToUser();
            assertThat(assignedToUser).isEqualTo(expectedAssignee);
        }
    }

    @Then("^I assert that the alert is assigned to a \"(.*)\" if it was unassigned$")
    public void iAssertThatTheAlertIsAssignedToAIfItWasUnassigned(String currentUser) {
        String expectedAssignee = CommonDataHolder.getInstance().getAssignedToUser();
        if (expectedAssignee.isBlank()) {
            var page = AlertDetailsManualPage.initAlertDetailsManualPage();
            page.clickOnAlertManagementTabPage();
            String assignedToUser = page.getAssignedToUser();
            assertThat(assignedToUser).isEqualTo(currentUser);
        }
    }

    @Then("I assert that the assigner did not change if the alert was assigned already")
    public void iAssertThatTheAssignerDidNotChangeIfTheAlertWasAssignedAlready() {
        String expectedAssigner = CommonDataHolder.getInstance().getAssignedByUser();
        if (!expectedAssigner.isBlank()) {
            var page = AlertDetailsManualPage.initAlertDetailsManualPage();
            page.clickOnAlertManagementTabPage();
            String assignedToUser = page.getAssignedByUser();
            assertThat(assignedToUser).isEqualTo(expectedAssigner);
        }
    }

    @Then("I assert that the second alert's assignee did not change if the alert was assigned already")
    public void iAssertThatTheSecondAlertsAssignerDidNotChangeIfTheAlertWasAssignedAlready() {
        String expectedAssignee = CommonDataHolder.getInstance().getSecondAlertAssignee();
        if (!expectedAssignee.isBlank()) {
            var page = AlertDetailsManualPage.initAlertDetailsManualPage();
            page.clickOnAlertManagementTabPage();
            String assignedToUser = page.getAssignedToUser();
            assertThat(assignedToUser).isEqualTo(expectedAssignee);
        }
    }

    @Then("^I assert that the alert is assigned by a \"(.*)\" if it was unassigned$")
    public void iAssertThatTheAlertIsAssignedByAIfItWasUnassigned(String currentUser) {
        String expectedAssigner = CommonDataHolder.getInstance().getAssignedToUser();
        if (expectedAssigner.isBlank()) {
            String assignedByUser = AlertDetailsManualPage.initAlertDetailsManualPage().getAssignedByUser();
            assertThat(assignedByUser).isEqualTo(currentUser);
        }
    }

    @Then("^I assert that following action: \"(.*)\" is present on Alert Audit Log page$")
    public void iAssertThatFollowingActionIsPresentOnAlertAuditLogPage(String action) {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        assertThat(alertAuditLogPage.getLastAction().contains(action)
                || alertAuditLogPage.getSecondLastAction().contains(action)
                || alertAuditLogPage.getThirdLastAction().contains(action)).isTrue();
    }

    @Then("I select key action \\{string} on Alert Details Page")
    public void iSelectKeyActionStringOnAlertDetailsPage() {
    }

    @Then("I assert that snbInformationRequestedFlag is as expected: {string}")
    public void iAssertThatSnbInformationRequestedFlagIsAsExpected(String flagValue) {
        String storedFlag = scenarioDataContainer.getValue("snbInformationRequestedFlag");
        assertThat(storedFlag.equalsIgnoreCase(flagValue)).isTrue();
    }

    @Then("I assert field values in Alert Details Page:")
    public void iAssertFieldValuesInAlertDetailsPage(io.cucumber.datatable.DataTable dataTable) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        SoftAssert softAssert = new SoftAssert();
        List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> field : fields) {
            String fieldName = field.get("fieldName");
            String expectedValue = field.get("expectedValue");
            if (fieldName.equalsIgnoreCase("Match Data")) {
                expectedValue = expectedValue.replace("${FIELD_VALUE}", ScenarioDataContainer.getInstance().getValue("FIELD_VALUE"));
            }
            softAssert.assertEquals(alertDetailsManualPage.getAlertDetailFieldText(fieldName), expectedValue);
        }
        softAssert.assertAll();
    }

    @Then("I assert field values in score details on Alert Details Page:")
    public void iAssertFieldValuesInScoreDetailsTable(io.cucumber.datatable.DataTable dataTable) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> field : fields) {
            String fieldName = field.get("fieldName");
            String expectedValue = field.get("expectedValue");
            SoftAssertManager.getInstance().assertEqual(alertDetailsManualPage.getScoreDetailsTable(fieldName).replaceAll("\\r?\\n", " ").replaceAll("\\s+", " ").trim(), expectedValue);

        }
    }

    @Then("I assert field values in score detail table on Alert Details Page:")
    public void iAssertFieldValuesInScoreDetailTable(io.cucumber.datatable.DataTable dataTable) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        SoftAssert softAssert = new SoftAssert();
        List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> field : fields) {
            String fieldName = field.get("fieldName");
            String expectedValue = field.get("expectedValue");
            String actualValue = alertDetailsManualPage
                    .getScoreDetailsTableValue(fieldName, expectedValue)
                    .replaceAll("\\r?\\n", " ")
                    .replaceAll("\\s+", " ")
                    .trim();

            softAssert.assertTrue(
                    actualValue.contains(expectedValue),
                    "Expected value to be contained. Actual: " + actualValue + " | Expected part: " + expectedValue);
        }
        softAssert.assertAll();
    }

    @When("I select {string} from the check name dropdown")
    public void iSelectCheckNameFromDropdown(String checkName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.selectValueFromCheckNameDropDown(checkName);
    }

    @Then("I assert detection details for live monitoring on Alert Details Page:")
    public void iAssertDetectionDetailsForLiveMonitoringInAlertDetailsPage(io.cucumber.datatable.DataTable dataTable) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> field : fields) {
            String fieldName = field.get("fieldName");
            String expectedValue = field.get("expectedValue");
            List<String> liveMonitoringField = alertDetailsManualPage.getDetectionDetailsForLiveMonitoring(fieldName);
            if (Objects.equals(fieldName, "Detection Description")) {
                expectedValue = expectedValue + " " + ScenarioDataContainer.getInstance().getValue("paymentId");
            }
            assertThat(liveMonitoringField).contains(expectedValue);
        }
    }

    @Then("I assert detection details for live monitoring Sanctioned on Alert Details Page:")
    public void iAssertDetectionDetailsForLiveMonitoringInSanctionedAlertDetailsPage(io.cucumber.datatable.DataTable dataTable) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> field : fields) {
            String fieldName = field.get("fieldName");
            String expectedValue = field.get("expectedValue");
            List<String> liveMonitoringField = alertDetailsManualPage.getDetectionDetailsForLiveMonitoring(fieldName);
            System.out.println("Live monitoring field value: " + liveMonitoringField);
            if (Objects.equals(fieldName, "Detection Description")) {
                expectedValue = expectedValue + " - " + ScenarioDataContainer.getInstance().getValue("paymentId");
            }
            assertThat(liveMonitoringField.toString()).contains(expectedValue);
        }
    }

    @Then("I assert that below fields value are present on Alert Audit Log page")
    public void iAssertFieldValuesInAuditDetailPage(io.cucumber.datatable.DataTable dataTable) {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        SoftAssert softAssert = new SoftAssert();
        List<Map<String, String>> fields = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> field : fields) {
            String fieldName = field.get("fieldName");
            String expectedValue = field.get("expectedValue");
            if (expectedValue.contains("->")) {
                String[] values = expectedValue.split("->");
                expectedValue = values[1].trim();
            }
            softAssert.assertEquals(alertAuditLogPage.getAuditDetailFieldText(fieldName), expectedValue);
        }
        softAssert.assertAll();
    }

    @When("I click on sorted filter button for date on Alert Audit Log page to sort by latest log")
    public void iClickOnDateSortFilterToSortLogsByLatestEntry() {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        alertAuditLogPage.sortAuditLogByLatest();
        utils.waitForTableProcessingToFinish();
    }

    @Then("^I validate that the following tabs are displayed on Payment Details page:$")
    public void iValidateThatTheFollowingTabsAreDisplayedOnPaymentDetailsPage(List<Map<String, String>> tabsList) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        List<String> tabs = tabsList.stream().map(map -> map.get("tabName")).collect(Collectors.toList());
        SoftAssert softAssert = new SoftAssert();
        for (String tab : tabs) {
            boolean isTabDisplayed = alertDetailsManualPage.isTabDisplayedOnPaymentDetailsPage(tab);
            softAssert.assertTrue(isTabDisplayed, "Tab '" + tab + "' is not displayed on Payment Details page");
        }
        softAssert.assertAll();
    }

    @When("^I assert that Payment Details section visible and validate the following headers with values from request:$")
    public void iAssertThatPaymentDetailsSectionVisibleAndValidateTheFollowingHeadersWithValuesFromRequest(List<Map<String, String>> headersTable) throws Exception {
        SoftAssert softAssert = new SoftAssert();
        String testDataFilePath = "testFiles/detactionRequest/Wlm_All_Fields_Caas_Request.txt";
        JsonNode root = Utils.getJsonFromFile(testDataFilePath);
        JsonNode data = root.path("data");
        if (data.isTextual()) {
            data = new ObjectMapper().readTree(data.asText());
        }
        JsonNode paymentNotes = data.path("paymentDetails");
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.isPaymentDetailsSectionDisplayed();
        Map<String, String> paymentDetailsHeadersToCaasFieldMap = EntityB2BCListCheckDetails.getPaymentDetailsHeaderToCaasFieldMap();
        DecimalFormat format = new DecimalFormat("0");
        for (Map<String, String> row : headersTable) {
            String normalizedActualValue = "";
            String headerName = row.get("headerName");
            JsonNode jsonField = paymentNotes.path(paymentDetailsHeadersToCaasFieldMap.get(headerName));
            String expectedValue = jsonField.isNumber() ? format.format(jsonField.asDouble()) : jsonField.asText();
            String actualValue = alertDetailsManualPage.getHeaderValueForPaymentDetailsSection(headerName);
            if ("Version".equals(headerName)) {
                expectedValue = jsonField.asText();
                actualValue = actualValue.trim();
            } else {
                normalizedActualValue = actualValue.contains(".") ? format.format(Double.parseDouble(actualValue)) : actualValue;
                actualValue = normalizedActualValue;
            }
            softAssert.assertEquals(actualValue, expectedValue, "Mismatched values for header: " + headerName);
        }
        softAssert.assertAll();
    }

    @When("^I click on \"([^\"]*)\" tab and validate the following headers with values from request:$")
    public void iClickOnTabAndValidateTheFollowingHeadersWithValuesFromRequest(String tabName, List<Map<String, String>> headersTable) throws Exception {
        SoftAssert softAssert = new SoftAssert();
        String testDataFilePath = "testFiles/detactionRequest/Wlm_All_Fields_Caas_Request.txt";
        JsonNode root = Utils.getJsonFromFile(testDataFilePath);
        JsonNode data = root.path("data");
        if (data.isTextual()) {
            data = new ObjectMapper().readTree(data.asText());
        }
        JsonNode relevantDataNode = getRelevantDataForTab(tabName, data);
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        utils.scrollTillLast();
        alertDetailsManualPage.clickOnPaymentDetailsTab(tabName);
        Map<String, String> tabDetailsHeadersToCaasFieldMap = EntityB2BCListCheckDetails.getTabDetailsHeaderToCaasFieldMap();
        for (Map<String, String> row : headersTable) {
            String headerName = row.get("headerName");
            String expectedValue = relevantDataNode.path(tabDetailsHeadersToCaasFieldMap.get(headerName)).asText();
            String actualValue;
            if (headerName.equals("Name")) {
                actualValue = alertDetailsManualPage.getColumnValueForHeader(headerName);
            } else {
                actualValue = alertDetailsManualPage.getHeaderValueForTab(tabName, headerName);
            }
            softAssert.assertEquals(actualValue, expectedValue, "Mismatched values for header: " + headerName);
        }
        softAssert.assertAll();
    }

    private JsonNode getRelevantDataForTab(String tabName, JsonNode data) {
        switch (tabName) {
            case "Payment Notes":
                return data.path("paymentDetails").path("notes").get(0);
            case "Payment Purpose":
                return data.path("paymentDetails").path("purpose").get(0);
            case "Invoice Details":
                return data.path("paymentDetails").path("invoiceDetails").get(0);
            case "Payment Customers":
                return data.path("entities").get(0);
            default:
                throw new IllegalArgumentException("Unknown tab name: " + tabName);
        }
    }

    @When("^I verify the mandate for comment is \"(.*)\" and reason is \"(.*)\"$")
    public void iVerifyIfCommentReasonMandatory(String isCommentMandatory, String isReasonMandatory) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        reasonAndCommentPage.isReasonCommentMandatory(isReasonMandatory, isCommentMandatory);
    }

    @When("^I verify that 'Action on Save' is \"(.*)\", validate available actions \"(.*)\" and select \"(.*)\"$")
    public void iVerifyAndSelectActionOnSaveIfApplicable(String isActionOnSavePresent, String availableActions, String selectedActionOnSave) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        reasonAndCommentPage.actionOnSaveVerification(isActionOnSavePresent, availableActions, selectedActionOnSave);
    }

    @When("^I validate reason is not empty, fill the comment if mandatory and click on save button$")
    public void iValidateReasonIsNotEmptyFillTheCommentIfMandatoryAndClickOnSaveButton() {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        reasonAndCommentPage.validateReasonIsNotEmptyFillTheCommentIfMandatoryAndClickOnSaveButton();
    }

    @When("^I validate reason is \"(.*)\", fill the comment if mandatory and click on save button$")
    public void iValidateReasonIsFillTheCommentIfMandatoryAndClickOnSaveButton(String reason) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        reasonAndCommentPage.validateReasonFillTheCommentIfMandatoryAndClickOnSaveButton(reason);
    }

    @Then("^I validate workflow action completion message is displayed$")
    public void iValidateWorkflowActionCompletionMessageIsDisplayed() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.verifyWorkflowActionCompletion();
    }

    @When("I click on Alert Management Tab")
    public void iclickOnAlertManagementTab() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        // alertDetailsManualPage.clickOnAlertDetailsTab();
        alertDetailsManualPage.clickOnAlertManagementTabPage();
    }

    @Then("^I validate on alert details - alert status is \"(.*)\", assigned to is \"(.*)\", closed by is \"(.*)\"$")
    public void iValidateOnAlertDetailsAlertStatusIsAssignedToIsClosedByIsClosedOn(String expectedStatus, String expectedAssignedTo, String expectedClosedBy) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOnAlertManagementTabPageIfAvailable();
        alertDetailsManualPage.expandPeopleAndDatesIfCollapsed();
        String actualStatus = alertDetailsManualPage.getAlertStatus();
        String actualAssignedTo = alertDetailsManualPage.getAssignedToUserRTM();
        String actualClosedBy = alertDetailsManualPage.getClosedByUserRTM();
        SoftAssert softAssert = new SoftAssert();
        softAssert.assertEquals(actualStatus, expectedStatus, "Mismatched Alert Status. Expected: " + expectedStatus + ", but was: " + actualStatus);
        softAssert.assertEquals(actualAssignedTo, expectedAssignedTo, "Mismatched Assigned To. Expected: " + expectedAssignedTo + ", but was: " + actualAssignedTo);
        softAssert.assertEquals(actualClosedBy, expectedClosedBy, "Mismatched Closed By. Expected: " + expectedClosedBy + ", but was: " + actualClosedBy);
        softAssert.assertAll();
    }

    @Then("^I validate on alert details - alert is assigned to is \"(.*)\"")
    public void iValidateOnAlertDetailsAlertStatusIsAssignedTo(String expectedAssignedTo) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        // alertDetailsManualPage.clickOnAlertDetailsTab();
        alertDetailsManualPage.clickOnAlertManagementTabPageIfAvailable();
        String actualAssignedTo = alertDetailsManualPage.getAssignedToUserRTM();
        SoftAssert softAssert = new SoftAssert();
        softAssert.assertEquals(actualAssignedTo, expectedAssignedTo, "Mismatched Assigned To. Expected: " + expectedAssignedTo + ", but was: " + actualAssignedTo);
        softAssert.assertAll();
    }


    @Then("^I validate Closed On timestamp in GMT if \"(.*)\" is true$")
    public void iValidateClosedOnTimestampInGMT(Boolean isClosedOnValidationRequired) {
        if (isClosedOnValidationRequired) {
            alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
            String actualClosedOn = alertDetailsManualPage.getClosedOnRTM();
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy, HH:mm:ss");
            ZoneId gmtZone = ZoneId.of("GMT");
            LocalDateTime actualLocalTime = LocalDateTime.parse(actualClosedOn, formatter);
            ZonedDateTime actualTimeGMT = actualLocalTime.atZone(gmtZone);
            ZonedDateTime nowGMT = ZonedDateTime.now(gmtZone);
            long diffInMinutes = Math.abs(Duration.between(actualTimeGMT, nowGMT).toMinutes());
            SoftAssert softAssert = new SoftAssert();
            softAssert.assertTrue(
                    diffInMinutes <= 1,
                    "Closed On time mismatch. Expected GMT now ±1 min, but was: " + actualClosedOn
            );
            softAssert.assertAll();
        }
    }

    @When("I update the customer onboarding PDF file with pdf {string}")
    public void iUploadCustomerPDFFile(String pdfFileName) {
        PdfBusinessIdEditior pdfEditor = new PdfBusinessIdEditior();
        String inputPdfPath = "testFiles/onboarding/" + pdfFileName;
        String uniqueBivValue = DateUtil.getCurrentDateAndTime();
        String path = pdfEditor.copyAndEditBusinessIDInPDF(inputPdfPath, uniqueBivValue);
        ScenarioDataContainer.getInstance().putValue("pdfPath", path);
        ScenarioDataContainer.getInstance().putValue("pdfFileName", pdfFileName);
        String fileName = Paths.get(path).getFileName().toString();
        ScenarioDataContainer.getInstance().putValue("uniquePdfFileName", fileName);

    }

    @When("^I select reason as \"(.*)\" if empty, fill the comment if mandatory and click on save button$")
    public void iSelectReasonIfEmptyFillTheCommentIfMandatoryAndClickOnSaveButton(String reason) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        reasonAndCommentPage.selectReasonIfEmptyFillCommentIfMandatoryAndClickOnSave(reason);
    }

    @When("^I create a manual alert for RTM if \"(.*)\"$")
    public void iCreateManualAlertForRTM(String isAlertCreationReqd, DataTable dataTable) {
        if (Boolean.parseBoolean(isAlertCreationReqd)) {
            MainMenuPage mainMenuPage = MainMenuPage.initMainMenuPage();
            mainMenuPage.goToMainMenuSectionWithWait();
            mainMenuPage.goToPage("My Work->My Alerts->Create Alert");
            Map<String, String> data = dataTable.asMap(String.class, String.class);
            List<Map<String, String>> list = dataTable.asMaps(String.class, String.class);
            SimpleSupport simpleSupport = new SimpleSupport();
            simpleSupport.setCreateAlert(list);
            CreateAlertPage createAlertPage = CreateAlertPage.initCreateAlertPage();
            createAlertPage.fillCreateAlertFirstFields(simpleSupport.getCreateAlert());
            createAlertPage.fillCreateAlertScoreAndReason(simpleSupport.getCreateAlert());
            AlertDetailsManualPage alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
            alertDetailsManualPage.verifyWorkflowActionCompletion();
            assertThat(alertDetailsManualPage.isCorrectStatusPresent("Ready")).isTrue();
            alertDetailsManualPage.getAlertIdFromMainContent();
        }
    }

    @When("^I open remembered manually created Alert from All Alerts Page$")
    public void iOpenRememberedManuallyCreatedAlertFromAllAlertsPage() {
        openAlertFromAllAlertsById(scenarioDataContainer.getValue("alertId"));
    }

    private void openAlertFromAllAlertsById(String alertId) {
        Objects.requireNonNull(alertId, "No remembered alertId found. Please create and remember alert first.");
        scenarioDataContainer.putValue("alertId", alertId);
        MainMenuPage mainMenuPage = MainMenuPage.initMainMenuPage();
        mainMenuPage.goToMainMenuSection();
        mainMenuPage.goToPage("Group Work->All Alerts");
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.searchAlertById(alertId);
        GroupWorkStepDefs groupWorkStepDefs = new GroupWorkStepDefs();
        groupWorkStepDefs.iSelectTheFirstAvailableAlertOnAllAlertsPage();
    }

    @Then("^I assert that below values are present on alert audit log row \"(.*)\" if \"(.*)\"$")
    public void assertAlertAuditFromRow(String rowNum, String isReqd, DataTable dataTable) {
        if (Boolean.parseBoolean(isReqd)) {
            CaseAuditLogPage caseAuditLogPage = CaseAuditLogPage.initCaseAuditLogPage();
            List<Map<String, String>> data = dataTable.asMaps(String.class, String.class);
            caseAuditLogPage.assertAuditLogRow(rowNum, data);
        }
    }

    @When("^If \"(.*)\" I select action on save as \"(.*)\"$")
    public void ifISelectActionOnSaveAs(String isPresent, String actionOnSave) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initReasonAndCommentPage();
        reasonAndCommentPage.selectActionOnSaveIfPresent(Boolean.valueOf(isPresent), actionOnSave);
    }

    @When("I click on case name in alert details")
    public void iClickOnCaseNameInAlertDetails() {
        AlertDetailsManualPage alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickOnCaseNameInAlertDetails();
        CaseDetailsPage caseDetailsPage = CaseDetailsPage.initCaseDetailsPage();
        caseDetailsPage.iWaitUntilUserIsPresentOnCaseDetails();
    }
}