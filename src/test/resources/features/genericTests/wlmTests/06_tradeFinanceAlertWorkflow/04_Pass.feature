#mvn clean verify -Dcucumber.filter.tags="@04_Pass" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTf
@WlmTfAlerts
@04_Pass
@QuickRegressionAlerts
@Regression
@WIP

Feature: WLM - TF - 004 - Alert - Pass key action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Pass action (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Trade Finance Alerted Transactions"
    And I enter value: "<status>" to trade finance status text field
    And I enter value: "AVAL" to trade finance organization unit text field
    And I click element by id: "WLMRB_TFBOLookupTransactionsWorklist_1__WLMRB_ReferenceNumber_E_TEXT_2"
    And I click element by id: "WLMRB_TFBOLookupTransactionsWorklist_1__WLMRB_Work_AlertDateBetween_E_DATE_1__FROM"
    And I select today date for field: "WLMRB_TFBOLookupTransactionsWorklist_1__WLMRB_Work_AlertDateBetween_E_DATE_1__FROM"
    And I click element by id: "Search_spanicon"
    And I enter value: "<status>" to text field with title: "Consolid. Status"
    And I enter value: "1" to text field with title: "No. of Alerts From"
    And I enter value: "1" to text field with title: "No. of Alerts To"
    And I click link with title: "Linked Alerts: ∇"
    And I wait for end of the processing
    And I enter value: "<status>" to text field with Id: "WLMRB_TFBOLookupAssociatedAlerts_1_interactiveListTable_WLMRB_StatusName_E_TEXT_1_filterCell_0"
    And I select the first not locked alert on Trade Finance All Alerts Page
    And I select key action "Pass" and reason "Not mentioned" on RBI Alert Details Page
    And I click save on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is exactly "Passed" on Alert Details Page

    Examples:
      | user      | status |
      | rbi-admin | Hit    |
#      | rbi-admin | Hit    |
#      | rbi-admin | Hit    |
#      | rbi-admin | Hit    |