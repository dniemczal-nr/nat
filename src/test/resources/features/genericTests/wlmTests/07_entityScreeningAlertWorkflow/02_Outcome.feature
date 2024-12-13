#mvn clean verify -Dcucumber.filter.tags="@02_Outcome" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmEs
@WlmEsAlerts
@02_Outcome
@QuickRegressionAlerts
  @WIP

Feature: WLM - ES - 002 - Alert - Outcome

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Outcome action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "WLM->Alerted Entities"
    And I click element by id: "WLMRB_CustomerFilter__WLMRB_Work_AlertDateBetween_DATE__FROM"
    And I select today date for field: "WLMRB_CustomerFilter__WLMRB_Work_AlertDateBetween_DATE__FROM"
    And I enter value: "AVAL" to alerted entities organization unit text field
    And I enter value: "1" to text field with Id: "WLMRB_SelectedCustomer_interactiveListTable_WLMRB_TransactionWorklistNumberOfAlerts_E_filterCell_0"
    And I enter value: "1" to text field with Id: "WLMRB_SelectedCustomer_interactiveListTable_WLMRB_TransactionWorklistNumberOfAlerts_E_filterCell_1"
    And I click element by id: "Search_spanicon"
    And I enter value: "<status>" to text field with title: "Consolid. Status"
    And I wait for end of the processing
    And I click link with title: "Linked Alerts: ∇"
    And I wait for end of the processing
    And I select the first not locked alert on Alerted Entities All Alerts Page
    And I perform an Outcome action in All Matches tab on Alerted Entities Alert Details Page
    And I enter value: "Test" to text field with Id: "WLMRB_OutcomeActionFromAllMatches__WLMRB_Outcome_CommentMass"
    And I click element by id: "WLMRB_OutcomeActionFromAllMatchesWLMRB_SaveOutcomeActionFromAllMatches5"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is exactly "Passed" on Alert Details Page

    Examples:
      | user      | status |
      | rbi-admin | Hit    |