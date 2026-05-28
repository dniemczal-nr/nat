package com.netreveal.glue;

import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.ReasonAndCommentPage;
import com.netreveal.pages.alert.CreateAlertStepOnePage;
import com.netreveal.pages.alert.CreateAlertStepTwoPage;
import com.netreveal.pages.alert.SearchEimUserToAssignAlertPage;
import com.netreveal.pages.alert.WlmManagementDatasourceAlertDetailsPage;
import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import com.netreveal.pages.other.AlertAuditLogPage;
import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.Utils;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.commons.lang.StringUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.openqa.selenium.WebDriverException;

import java.time.LocalDate;
import java.util.HashSet;
import java.util.List;

import static com.google.common.truth.Truth.assertThat;

public class AlertStepDefs {
    private static final Logger logger = LogManager.getLogger();
    private final Utils utils = new Utils();
    private AlertDetailsManualPage alertDetailsManualPage;
    private AllAlertsPage allAlertsPage;
    private CreateAlertStepOnePage createAlertStepOnePage;
    private CreateAlertStepTwoPage createAlertStepTwoPage;
    private AlertAuditLogPage alertAuditLogPage;

    @When("^I choose group: \"(.*)\", fill description: \"(.*)\" and score: \"(.*)\"")
    public void iChooseGroupFillDescriptionAndScore(String group, String description, String score) {
        var searchEimUserToAssignAlertPage = SearchEimUserToAssignAlertPage.initSearchEimUserToAssignAlertPage();
        searchEimUserToAssignAlertPage.chooseUserGroup(group);
        searchEimUserToAssignAlertPage.chooseUser();
        createAlertStepOnePage = CreateAlertStepOnePage.initCreateAlertStepOnePage();
        createAlertStepOnePage.fillAlertDescription(description);
        createAlertStepOnePage.clickNextPageButton();
        createAlertStepTwoPage = CreateAlertStepTwoPage.initCreateAlertStepTwoPage();
        createAlertStepTwoPage.fillScore(score);
        createAlertStepTwoPage.clickNextPageButton();
    }

    @When("^I fill description: \"(.*)\" type: \"(.*)\" orgunit: \"(.*)\" and score: \"(.*)\"")
    public void iFillDescriptionAndScore(String description, String type, String orgunit, String score) {
        createAlertStepOnePage = CreateAlertStepOnePage.initCreateAlertStepOnePage();
        createAlertStepOnePage.fillAlertDescription(description);
        createAlertStepOnePage.selectType(type);
        createAlertStepOnePage.selectOrgUnit(orgunit);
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

    @Then("^I select first alert and choose icon Assign \\(Mass Action\\) in Open AML Alerts Tab on Alert Details " + "Page$")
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
    public void iAssertThatAlertIsAssignedToInOpenAMLAlertsTab(String assignment) {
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

    @When("I edit Alert {string} field on Alert Details Page")
    public void iEditAlertFieldOnAlertDetailsPage(String fieldName) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.editAlertField(fieldName);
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
        alertDetailsManualPage.clickAuditButton();
    }

    @When("^I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page$")
    public void iFillDateFromFieldWithTodayDateToGatherTheNewestLogEntryOnAlertAuditLogPage() {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        alertAuditLogPage.fillDateFromFieldWithTodayDate();
    }

    @Then("^I assert that following comment: \"(.*)\" is present on Alert Audit Log page$")
    public void iAssertThatFollowingCommentIsPresentOnAlertAuditLogPage(String message) {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        assertThat(alertAuditLogPage.getLastComment().contains(message)
                   || alertAuditLogPage.getSecondLastComment().contains(message)
                   || alertAuditLogPage.getThirdLastComment().contains(message)).isTrue();
    }

    @Then("^I assert that following reason: \"(.*)\" is present on Alert Audit Log page$")
    public void iAssertThatFollowingReasonIsPresentOnAlertAuditLogPage(String reason) {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        assertThat(alertAuditLogPage.getLastReason().contains(reason)
                   || alertAuditLogPage.getSecondLastReason().contains(reason)
                   || alertAuditLogPage.getThirdLastReason().contains(reason)).isTrue();
    }

    @Then("^I assert that following action: \"(.*)\" is present on Alert Audit Log page$")
    public void iAssertThatFollowingActionIsPresentOnAlertAuditLogPage(String action) {
        alertAuditLogPage = AlertAuditLogPage.initAlertAuditLogPage();
        assertThat(alertAuditLogPage.getLastAction().contains(action)
                   || alertAuditLogPage.getSecondLastAction().contains(action)
                   || alertAuditLogPage.getThirdLastAction().contains(action)).isTrue();
    }

    @When("^I assign alert to \"(.*)\" using Mass Action Assign on All Alerts Page$")
    public void iAssignAlertToUsingMassActionAssignOnAllAlertsPage(String username) {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.assignAlertUsingMassActionAssign(username);
    }

    @When("I click on assign alerts button on All Alerts Page")
    public void iClickOnAssignAlertsButtonOnAllAlertsPage() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickMassActionAssignButton();
    }

    @When("I assign Alert to me \\(using hyperlink) on Alert Details Page")
    public void iAssignAlertToMeUsingHyperlinkOnAlertDetailsPage() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        alertDetailsManualPage.clickAssignToMe();
    }

    @Then("^I assert that Alert is assigned to \"(.*)\"$")
    public void iAssertThatAlertIsAssignedToUserRememberedUserOnAlertDetailsPage(String expectedAssignee) {
        var page = AlertDetailsManualPage.initAlertDetailsManualPage();
        page.clickOnAlertManagementTabPage();
        String assignedToUser = page.getAssignedToUser();
        assertThat(assignedToUser.trim().toLowerCase()).contains(expectedAssignee.toLowerCase());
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
        if (StringUtils.isNotBlank(expectedAssignee)) {
            var page = AlertDetailsManualPage.initAlertDetailsManualPage();
            page.clickOnAlertManagementTabPage();
            String assignedToUser = page.getAssignedToUser();
            assertThat(assignedToUser).isEqualTo(expectedAssignee);
        }
    }

    @Then("I assert that the assignee did not change")
    public void iAssertThatTheAssigneeDidNotChange() {
        String expectedAssignee = CommonDataHolder.getInstance().getAssignedToUser();
        var page = AlertDetailsManualPage.initAlertDetailsManualPage();
        page.clickOnAlertManagementTabPage();
        String assignedToUser = page.getAssignedToUser();
        if (!expectedAssignee.isBlank()) {
            assertThat(assignedToUser).isEqualTo(expectedAssignee);
        } else {
            assertThat(assignedToUser.isBlank());
        }
    }

    @Then("I assert that the assigner did not change")
    public void iAssertThatTheAssignerDidNotChange() {
        String expectedAssigner = CommonDataHolder.getInstance().getAssignedByUser();
        var page = AlertDetailsManualPage.initAlertDetailsManualPage();
        page.clickOnAlertManagementTabPage();
        String assignedByUser = page.getAssignedToUser();
        if (!expectedAssigner.isBlank()) {
            assertThat(assignedByUser).isEqualTo(expectedAssigner);
        } else {
            assertThat(assignedByUser.isBlank());
        }
    }


    @Then("^I assert that the alert is assigned to a \"(.*)\" if it was unassigned$")
    public void iAssertThatTheAlertIsAssignedToAIfItWasUnassigned(String currentUser) {
        String expectedAssignee = CommonDataHolder.getInstance().getAssignedToUser();
        if (expectedAssignee.isBlank()) {
            var page = AlertDetailsManualPage.initAlertDetailsManualPage();
            page.clickOnAlertManagementTabPage();
            String assignedToUser = page.getAssignedToUser();
            assertThat(assignedToUser.toLowerCase().trim()).contains(currentUser.toLowerCase().trim());
        }
    }

    @Then("^I assert that the alert is assigned by a \"(.*)\" if it was unassigned$")
    public void iAssertThatTheAlertIsAssignedByAIfItWasUnassigned(String currentUser) {
        String expectedAssigner = CommonDataHolder.getInstance().getAssignedToUser();
        if (expectedAssigner.isBlank()) {
            var page = AlertDetailsManualPage.initAlertDetailsManualPage();
            page.clickOnAlertManagementTabPage();
            String assignedByUser = page.getAssignedByUser();
            assertThat(assignedByUser.toLowerCase().trim()).contains(currentUser.toLowerCase().trim());
        }
    }

    @Then("I assert that the assigner did not change if the alert was assigned already")
    public void iAssertThatTheAssignerDidNotChangeIfTheAlertWasAssignedAlready() {
        String expectedAssigner = CommonDataHolder.getInstance().getAssignedByUser();
        var page = AlertDetailsManualPage.initAlertDetailsManualPage();
        page.clickOnAlertManagementTabPage();
        String assignedByUser = page.getAssignedByUser();
        try {
            if (!expectedAssigner.isBlank()) {
                assertThat(
                        !StringUtils.isBlank(assignedByUser)
                ).isTrue();
            }
        } catch (AssertionError e) {
            String message = """
                    assigned by was: %s
                    expected: %s
                    """.formatted(assignedByUser, expectedAssigner);
            logger.error(message);
            throw new AssertionError(message);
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

    @When("I fill the comment, reason and hit save on Reason and Comment screen")
    public void iFillTheCommentReasonAndHitSaveOnReasonAndCommentScreen() {
        iFillTheCommentReasonAndHitSaveOnReasonAndCommentScreen("Other");
    }

    @When("^I fill the comment, reason and hit save on \"(.*)\" and Comment screen$")
    public void iFillTheCommentReasonAndHitSaveOnReasonAndCommentScreen(String reason) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initAlertDetailsManualPage();
        reasonAndCommentPage.selectReason(reason).writeComment().submitWorkflowAndStayOnThisAlert();
    }

    @When("^I fill the comment, reason and hit save on Reason and Comment screen not providing reason$")
    public void iFillTheCommentReasonAndHitSaveReasonAndCommentScreenNotProvidingReason() {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initAlertDetailsManualPage();
        reasonAndCommentPage.writeComment().submitWorkflowAndStayOnThisAlert();
    }
    
    @When("I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen")
    public void iFillTheCommentReasonSaveNotProvidingReasonOrChoosingRadioOnReasonAndCommentScreen() {
        ReasonAndCommentPage
                .initAlertDetailsManualPage()
                .writeComment()
                .submitWorkflowAndStayOnThisAlert();
    }
    
    @When("^I fill the comment, reason and go to next alert from Reason and Comment screen$")
    public void iFillTheCommentReasonAndGoToNextAlertFromReasonAndCommentScreen() {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initAlertDetailsManualPage();
        reasonAndCommentPage.writeComment().submitWorkflowAndGetNextAlert();
    }

    @When("^I verify the reasons available$")
    public void iVerifyTheReasonsAvailable(List<String> expectedReasons) {
        HashSet<String> expectedReasonsSet = new HashSet<>(expectedReasons);
        HashSet<String> actualReasons = ReasonAndCommentPage.initAlertDetailsManualPage().getReasons();
        if (!actualReasons.equals(expectedReasonsSet)) {
            LogManager.getLogger().error("Incorrect reasons");
            LogManager.getLogger().error("Expected: " + expectedReasonsSet);
            LogManager.getLogger().error("Actual: " + actualReasons);
        }
    }

    @When("^I fill the comment, reason, flag \"(.*)\" and hit save on \"(.*)\" and Comment screen$")
    public void iFillTheCommentReasonFlagAndHitSaveOnReasonAndCommentScreen(String flag, String reason) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initAlertDetailsManualPage();
        reasonAndCommentPage.selectFlag(flag);
        reasonAndCommentPage.selectReason(reason).writeComment().submitWorkflowAndStayOnThisAlert();
    }
    
    @When("^I fill the comment, reason, flag \"(.*)\" and hit save on \"(.*)\" and Comment screen, hitting get next alert$")
    public void iFillTheCommentReasonFlagAndHitSaveOnReasonAndCommentScreenHittingGetNextAlert(String flag, String reason) {
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initAlertDetailsManualPage();
        reasonAndCommentPage.selectFlag(flag);
        reasonAndCommentPage.selectReason(reason).writeComment().submitWorkflowAndGetNextAlert();
    }

    @When("I click on stay on this alert checkbox")
    public void iClickOnStayOnThisAlertCheckbox() {
        AlertDetailsManualPage.initAlertDetailsManualPage().clickOnStayOnThisAlert();
    }

    @When("^I fill the comment, reason and hit save on \"(.*)\" and Comment screen, staying on the alert$")
    public void iFillTheCommentReasonAndHitSaveOnAndCommentScreenStayingOnTheAlert(String reason) {
        AlertDetailsManualPage.initAlertDetailsManualPage();
        ReasonAndCommentPage reasonAndCommentPage = ReasonAndCommentPage.initAlertDetailsManualPage();
        reasonAndCommentPage.selectReason(reason).writeComment().submitWorkflowAndStayOnThisAlert();
    }

    @When("I search for the first remembered alert on All alerts screen and open it")
    public void iSearchForTheFirstRememberedAlertOnAllAlertsScreenAndOpenIt() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickClearButtonToClearSearchCriteria();
        allAlertsPage.fillAlertIdField(CommonDataHolder.getInstance().getFirstAlertId());
        allAlertsPage.clickSearch();
        try {
            allAlertsPage.waits.waitForSeconds(5);
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }
        allAlertsPage.selectFirstAvailableAlert();
    }

    @When("I search for the second remembered alert on All alerts screen and open it")
    public void iSearchForTheSecondRememberedAlertOnAllAlertsScreenAndOpenIt() {
        allAlertsPage = AllAlertsPage.initAllAlertsPage();
        allAlertsPage.clickClearButtonToClearSearchCriteria();
        allAlertsPage.fillAlertIdField(CommonDataHolder.getInstance().getSecondAlertId());
        allAlertsPage.clickSearch();
        try {
            allAlertsPage.waits.waitForSeconds(5);
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }
        allAlertsPage.selectFirstAvailableAlert();
    }

    @When("I remember assignedBy, assignedTo and lastBy fields")
    public void iRememberAssignedByAssignedToAndLastByFields() {
        var commonDataHolder = CommonDataHolder.getInstance();
        var page = AlertDetailsManualPage.initAlertDetailsManualPage();
        page.clickOnAlertManagementTabPage();
        commonDataHolder.setAssignedToUser(page.getAssignedToUser());
        commonDataHolder.setAssignedByUser(page.getAssignedByUser());
    }

    @When("I remember alert Id")
    public void iRememberAlertId() {
        var commonDataHolder = CommonDataHolder.getInstance();
        var page = AlertDetailsManualPage.initAlertDetailsManualPage();
        page.clickOnAlertManagementTabPage();
        commonDataHolder.setCurrentAlertId(page.getAlertIdFromAlertManagement());
    }
    
    @Then("I assert that the alert changed")
    public void iAssertThatTheAlertChanged() {
        var commonDataHolder = CommonDataHolder.getInstance();
        var page = AlertDetailsManualPage.initAlertDetailsManualPage();
        page.clickOnAlertManagementTabPage();
        String currentAlertId = page.getAlertIdFromAlertManagement();
        assertThat(currentAlertId).isNotEqualTo(commonDataHolder.getFirstAlertId());
    }
    
    @Then("I assert that the alert did not change")
    public void iAssertThatTheAlertDidNotChange() {
        var commonDataHolder = CommonDataHolder.getInstance();
        var page = AlertDetailsManualPage.initAlertDetailsManualPage();
        page.clickOnAlertManagementTabPage();
        String currentAlertId = page.getAlertIdFromAlertManagement();
        assertThat(currentAlertId).isEqualTo(commonDataHolder.getFirstAlertId());
    }
    
    @When("I remember alert status")
    public void iRememberAlertStatus() {
        var commonDataHolder = CommonDataHolder.getInstance();
        var page = AlertDetailsManualPage.initAlertDetailsManualPage();
        commonDataHolder.setAlertStatus(page.getAlertStatus());
    }

    @When("^I update due date with a date \"(.*)\" days from now$")
    public void iUpdateDueDateWithADateDaysFromNow(String daysFromNow) {
        var page = WlmManagementDatasourceAlertDetailsPage.initWlmManagementDatasourceAlertDetailsPage();
        var targetDate = LocalDate.now().plusDays(Long.parseLong(daysFromNow));
        try {
            page.changeDueDate(targetDate).clickUpdate();
        } catch (WebDriverException e) {
            page.openManagamentTab().openManagamentTab().changeDueDate(targetDate).clickUpdate();
        }
    }

    @When("^I check due date with for a date \"(.*)\" days from now$")
    public void iCheckDueDateForADateDaysFromNow(String daysFromNow) {
        var page = WlmManagementDatasourceAlertDetailsPage.initWlmManagementDatasourceAlertDetailsPage();
        var targetDate = LocalDate.now().plusDays(Long.parseLong(daysFromNow));
        String dateFormatted = String.format("%02d/%02d/%04d", targetDate.getDayOfMonth(),
                targetDate.getMonth().getValue(), targetDate.getYear());
        assertThat(page.getDueDate()).isEqualTo(dateFormatted);
    }
}
