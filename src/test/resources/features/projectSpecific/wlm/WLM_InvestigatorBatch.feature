@all
@wlm
@P1
@WLMBatchInvestigator
Feature: [BASE][P1] WLM - Investigator Batch

  Background:
    Given I open environment
    And I log into application by login: "wlm_batch_invest" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"

  @DNBPLATMIG-2462
  Scenario: [DNBPLATMIG-2462] WLM Batch Read and Write Access + WLM Case Read Only role - Alerts/Cases Key actions
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.CASE_RO.STATUS.UNDER_INVESTIGATION.ACTIONS"
    When I select menu option: "Group Work->All Cases" to call screen
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    Then I do not see any key actions
    And I logout from application

  @DNBPLATMIG-2462
  Scenario: [DNBPLATMIG-2462] WLM Batch Read and Write Access + WLM Case Read Only role - Alerts/Cases sections
    When I scroll to element with id: "outerSectionEIM_AlertsSearchResults"
    When I enter value: "CLOONEY" to filter field: "Main Customer"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select Entities tab in Assemble and View Alert Information menu and go to: "Related Alerts"
    And I click on select check box in row: "1" in section name: "Related Alerts"
    And I click icon button with hint: "Send notification"
    And I enter value: "WLMbatch Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_SelectEIMUserResults_userName_1" in section name: "Matching Users"
    And I enter value: "WLM Batch Investigator notification" to text field: "NOTIFICATION"
    And I click button with label: "Send"
    And I click on select check box in row: "1" in section name: "Related Alerts"
    And I click icon button with hint: "Send Email"
    And I click button with label: "Cancel"
    And I click on select check box in row: "1" in section name: "Related Alerts"
    And I click icon button with hint: "Create new task and associated with selected alert(s)"
    And I enter value: "test" to text field: "DESCRIPTION"
    And I enter value: "03/08/2028 12:00:00 AM" to text field: "DUEDATE"
    And I click button with label: "Save"
    And I click on select check box in row: "1" in section name: "Related Alerts"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "WLMbatch Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I do not see icon button with hint: "Link alert(s) to a new case"
    And I do not see icon button with hint: "Link selected alert(s) to the current case"
    And I do not see icon button with hint: "Link alert(s) to an existing case"
    When I click element with label: "Related Cases"
    Then I do not see icon button with hint: "Send notification"
    And I do not see icon button with hint: "Send Email"
    And I do not see icon button with hint: "Create New Task"
    And I do not see icon button with hint: "Link selected cases to current case"
    And I do not see icon button with hint: "Create New Minor Group on selected Cases"
    And I do not see icon button with hint: "Link to existing Minor Group"
    And I do not see icon button with hint: "Assign"
    When I click element with label: "Cards"
    Then I do not see icon button with hint: "Create a new case on selected card(s)"
    And I do not see icon button with hint: "Create a new alert  on selected card(s)"
    And I click icon button with hint: "Link a card to the Alert"
    When I enter value: "* " to text field: "CARD_HOLDER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CARD" in section name: "Matching Cards"
    And I click icon button with hint: "Unlink Card from Alert", in row: "1" in field " UNLINK_IMG_SRC_IMG" in section name: "Cards"
    And I click element with label: "Transactions"
    Then I do not see icon button with hint: "Create a new case on selected Transaction(s)"
    And I do not see icon button with hint: "Link selected Transaction(s) to the current case"
    And I do not see icon button with hint: "Link selected Transaction(s) to an existing case"
    And I do not see icon button with hint: "Create a new alert  on selected Transaction(s)"
    And I logout from application