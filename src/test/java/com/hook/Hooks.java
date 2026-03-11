package com.hook;

import io.cucumber.java.Before;
import io.cucumber.java.After;

import com.netreveal.glue.StepDefs;
import com.netreveal.glue.GenericStepDefs;
import com.netreveal.glue.GroupWorkStepDefs;
import com.netreveal.support.Utils;

public class Hooks {

    private StepDefs stepDefs = new StepDefs();
    private GenericStepDefs genericStepDefs = new GenericStepDefs(new Utils());
    private GroupWorkStepDefs groupWorkStepDefs = new GroupWorkStepDefs();

    @Before("@CreateAlertInCloseRequestedStatusRT")
    public void setUpAlertInCloseRequestedStatusRT() throws Throwable {
        System.out.println("Setting up alerts before scenario");
        stepDefs.iOpenNetRevealEnvironment();
        stepDefs.iLogIntoNetRevealAs("admin");
        stepDefs.iAmOnMainMenu();
        stepDefs.iOpenMenuItem("Group Work->All Alerts"); // or whatever menu item is needed
        genericStepDefs.iClickButtonWithLabel("Select View");
        genericStepDefs.iClickOnLinkWithText("Watch List Manager");
        genericStepDefs.iOpenSectionWithTextIfItIsNotOpened("Assignment Attributes");
        genericStepDefs.iOpenSectionWithTextIfItIsNotOpened("Supplementary Attributes");
        genericStepDefs.iClickButtonWithLabelName("Clear");
        genericStepDefs.iEnterValueToTextField("01/05/2025", "CREATION_TIMESTAMP_FROM");
        genericStepDefs.iClickRadioButtonWithLabel("Unassigned");
        genericStepDefs.iSelectValueFromDropdownListWithName("Active", "ACTIVE_FLAG");
        genericStepDefs.iSelectValueFromDropdownListWithName("Real Time" , "SOURCE_SYSTEM");
        genericStepDefs.iSelectValueFromDropdownListWithName("New" , "STATUS_ID");
        genericStepDefs.iSelectValueFromDropdownListWithName("Operations WLM" , "DOMAIN_ID");
        genericStepDefs.iClickButtonWithLabelName("Search");
        genericStepDefs.iScrollToElementWithId("outerSectionSNB_WLM_AlertsSearchResults");
        groupWorkStepDefs.iClickOnAssignToMeButtonOnTheAllAlertsPage();
        groupWorkStepDefs.iSelectKeyActionType("Request to Close");
        groupWorkStepDefs.iSearchAndSelectForUserInGroupOnTheSearchEimUserPageSupOnly("SNB Operations Super*",  "Operations Supervisory Group");
        groupWorkStepDefs.iAddAndSaveCommentOnTheReasonAndCommentPage();
        groupWorkStepDefs.iNavigateToAlertManagementOnAlertDetailsPage();
        groupWorkStepDefs.iAmGettingAlertIDFromMainContentOnAlertDetailsPage();
        genericStepDefs.iLogout();

        stepDefs.iLogIntoNetRevealAs("opssupervisor");
        stepDefs.iAmOnMainMenu();
        stepDefs.iOpenMenuItem("Group Work->All Alerts");
        genericStepDefs.iClickButtonWithLabel("Select View");
        genericStepDefs.iClickOnLinkWithText("Watch List Manager");
        groupWorkStepDefs.iAmSearchingForAnAlertWithARememberedIdOnAllAlertsPage();
        genericStepDefs.iScrollToElementWithId("outerSectionSNB_WLM_AlertsSearchResults");
        groupWorkStepDefs.iSelectTheFirstAvailableAlertOnAllAlertsPage();
        genericStepDefs.iClickKeyActionsButton();
        groupWorkStepDefs.iSelectKeyActionType("Escalate To Sanctions");
        genericStepDefs.iClickButtonWithLabel("Confirm");
        groupWorkStepDefs.iSearchAndSelectForUserInGroupOnTheSearchEimUserPage("SNB Sanctions Investigator*",  "Sanctions Investigation Group");
        groupWorkStepDefs.iAddAndSaveCommentOnTheReasonAndCommentPage();
        genericStepDefs.iLogout();

        stepDefs.iLogIntoNetRevealAs("sanctinvestigator");
        stepDefs.iAmOnMainMenu();
        stepDefs.iOpenMenuItem("Group Work->All Alerts");
        genericStepDefs.iClickButtonWithLabel("Select View");
        genericStepDefs.iClickOnLinkWithText("Watch List Manager");
        groupWorkStepDefs.iAmSearchingForAnAlertWithARememberedIdOnAllAlertsPage();
        genericStepDefs.iScrollToElementWithId("outerSectionSNB_WLM_AlertsSearchResults");
        groupWorkStepDefs.iSelectTheFirstAvailableAlertOnAllAlertsPage();
        genericStepDefs.iClickKeyActionsButton();
        groupWorkStepDefs.iSelectKeyActionType("Ops Investigation Required (Close Requested)");
        groupWorkStepDefs.iSearchAndSelectForUserInGroupOnTheSearchEimUserPageSupOnly("SNB Operations Super*",  "Operations Supervisory Group");
        groupWorkStepDefs.iAddAndSaveCommentOnTheReasonAndCommentPage();
        genericStepDefs.iLogout();

    }

    @Before("@CreateAlertInCloseRequestedStatusSL")
    public void setUpAlertInCloseRequestedStatusSL() throws Throwable {
        System.out.println("Setting up alerts before scenario");
        stepDefs.iOpenNetRevealEnvironment();
        stepDefs.iLogIntoNetRevealAs("admin");
        stepDefs.iAmOnMainMenu();
        stepDefs.iOpenMenuItem("Group Work->All Alerts"); // or whatever menu item is needed
        genericStepDefs.iClickButtonWithLabel("Select View");
        genericStepDefs.iClickOnLinkWithText("Watch List Manager");
        genericStepDefs.iOpenSectionWithTextIfItIsNotOpened("Assignment Attributes");
        genericStepDefs.iOpenSectionWithTextIfItIsNotOpened("Supplementary Attributes");
        genericStepDefs.iClickButtonWithLabelName("Clear");
        genericStepDefs.iEnterValueToTextField("01/05/2025", "CREATION_TIMESTAMP_FROM");
        genericStepDefs.iClickRadioButtonWithLabel("Unassigned");
        genericStepDefs.iSelectValueFromDropdownListWithName("Active", "ACTIVE_FLAG");
        genericStepDefs.iSelectValueFromDropdownListWithName("Single Lookup" , "SOURCE_SYSTEM");
        genericStepDefs.iSelectValueFromDropdownListWithName("New" , "STATUS_ID");
        genericStepDefs.iSelectValueFromDropdownListWithName("Operations WLM" , "DOMAIN_ID");
        genericStepDefs.iClickButtonWithLabelName("Search");
        genericStepDefs.iScrollToElementWithId("outerSectionSNB_WLM_AlertsSearchResults");
        groupWorkStepDefs.iClickOnAssignToMeButtonOnTheAllAlertsPage();
        groupWorkStepDefs.iSelectKeyActionType("Request to Close");
        groupWorkStepDefs.iSearchAndSelectForUserInGroupOnTheSearchEimUserPageSupOnly("SNB Operations Super*",  "Operations Supervisory Group");
        groupWorkStepDefs.iAddAndSaveCommentOnTheReasonAndCommentPage();
        groupWorkStepDefs.iNavigateToAlertManagementOnAlertDetailsPage();
        groupWorkStepDefs.iAmGettingAlertIDFromMainContentOnAlertDetailsPage();
        genericStepDefs.iLogout();

        stepDefs.iLogIntoNetRevealAs("opssupervisor");
        stepDefs.iAmOnMainMenu();
        stepDefs.iOpenMenuItem("Group Work->All Alerts");
        genericStepDefs.iClickButtonWithLabel("Select View");
        genericStepDefs.iClickOnLinkWithText("Watch List Manager");
        groupWorkStepDefs.iAmSearchingForAnAlertWithARememberedIdOnAllAlertsPage();
        genericStepDefs.iScrollToElementWithId("outerSectionSNB_WLM_AlertsSearchResults");
        groupWorkStepDefs.iSelectTheFirstAvailableAlertOnAllAlertsPage();
        genericStepDefs.iClickKeyActionsButton();
        groupWorkStepDefs.iSelectKeyActionType("Escalate To Sanctions");
        genericStepDefs.iClickButtonWithLabel("Confirm");
        groupWorkStepDefs.iSearchAndSelectForUserInGroupOnTheSearchEimUserPage("SNB Sanctions Investigator*",  "Sanctions Investigation Group");
        groupWorkStepDefs.iAddAndSaveCommentOnTheReasonAndCommentPage();
        genericStepDefs.iLogout();

        stepDefs.iLogIntoNetRevealAs("sanctinvestigator");
        stepDefs.iAmOnMainMenu();
        stepDefs.iOpenMenuItem("Group Work->All Alerts");
        genericStepDefs.iClickButtonWithLabel("Select View");
        genericStepDefs.iClickOnLinkWithText("Watch List Manager");
        groupWorkStepDefs.iAmSearchingForAnAlertWithARememberedIdOnAllAlertsPage();
        genericStepDefs.iScrollToElementWithId("outerSectionSNB_WLM_AlertsSearchResults");
        groupWorkStepDefs.iSelectTheFirstAvailableAlertOnAllAlertsPage();
        genericStepDefs.iClickKeyActionsButton();
        groupWorkStepDefs.iSelectKeyActionType("Ops Investigation Required (Close Requested)");
        groupWorkStepDefs.iSearchAndSelectForUserInGroupOnTheSearchEimUserPageSupOnly("SNB Operations Super*",  "Operations Supervisory Group");
        groupWorkStepDefs.iAddAndSaveCommentOnTheReasonAndCommentPage();
        genericStepDefs.iLogout();
    }

    @After("@After")
    public void tearDown() {
        System.out.println("After scenario cleanup");
    }
}