#mvn clean verify -Dcucumber.filter.tags="@23_PassActionReasons" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTs
@WlmTsAlerts
@IDC-47947
@23_PassActionReasons
@QuickRegressionAlerts
@Regression

Feature: WLM - TS - 023 - Alert - Check Pass key action reasons

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if pass key action has all reasons in expected order
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "WLM->Alerted RT Transactions"
    And I click element by id: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I select today date for field: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I click element by id: "Search_spanicon"
    And I click on date column
    And I make sure that value is set to descending
    And I enter value: "<status>" to text field with title: "Consolidated Status"
    And I select the first not locked Transaction on Alerted RT Transactions
    And I select the first not locked "<status>" alert on Alerted RT Transactions
    And I see reason "False Positive - Clear" under "Pass" key action on "1" position on RBI Alert Details Page
    And I see reason "False Positive - Investigation" under "Pass" key action on "2" position on RBI Alert Details Page
    And I see reason "True Positive" under "Pass" key action on "3" position on RBI Alert Details Page
    And I see reason "True Positive + resident client" under "Pass" key action on "4" position on RBI Alert Details Page

    Examples:
      | user      | status |
      | rbi-admin | Hit    |