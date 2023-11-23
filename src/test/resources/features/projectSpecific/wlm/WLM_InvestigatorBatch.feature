@all
@wlm
@P1
@WLMBatchInvestigator
Feature: [BASE][P1] WLM - Investigator Batch

  Background:
    Given I open environment

  @DNBPLATMIG-1994
    @DNBPLATMIG-2730
    @DNBPLATMIG-2462
  Scenario Outline: [DNBPLATMIG-2462][DNBPLATMIG-1994][DNBPLATMIG-2730] Test for user <user> Read and Write Access + WLM Case Read Only role - Main Menu
    When I log into application by login: "<user>" and password: "Password1"
    # Requirements changed by DNBPLATMIG-5505
    Then I see menu option: "<menuOption>"
    And I logout from application

    Examples:
      | user             | menuOption                                    |
      | wlm_batch_invest | Home Page                                     |
      | wlm_batch_invest | Logout                                        |
      | wlm_batch_invest | My Work->Home                                 |
      | wlm_batch_invest | My Work->My Alerts->My Active Alerts          |
      | wlm_batch_invest | My Work->My Tasks->Daily View                 |
      | wlm_batch_invest | My Work->My Tasks->Weekly View                |
      | wlm_batch_invest | My Work->My Tasks->Weekly View                |
      | wlm_batch_invest | My Work->My Tasks->Overdue                    |
      | wlm_batch_invest | My Work->My Notifications->Inbox              |
      | wlm_batch_invest | My Work->My Notifications->Sent Items         |
      | wlm_batch_invest | My Work->My Notifications->Deleted Items      |
      | wlm_batch_invest | Group Work->All Alerts                        |
      | wlm_batch_invest | Group Work->WLM Historical Alerts             |
      | wlm_batch_invest | Group Work->All Cases                         |
      | wlm_batch_invest | Group Work->All Minor Groups                  |
      | wlm_batch_invest | Back Office->Subjects->Customers              |
      | wlm_batch_invest | Back Office->Subjects->Associated Parties     |
      | wlm_batch_invest | Back Office->Subjects->Counterparties         |
      | wlm_batch_invest | Back Office->Accounts                         |
      | wlm_batch_invest | Back Office->Transactions                     |
      | wlm_batch_invest | Back Office->Cards                            |
      | wlm_batch_invest | Back Office->Events                           |
      | wlm_batch_invest | Back Office->Risk Evaluated Relationships     |
      | wlm_batch_invest | Back Office->Risk Non Evaluated Relationships |
      | wlm_batch_invest | Help->About                                   |
      | wlm_batch        | Home Page                                     |
      | wlm_batch        | My Work->My Alerts->My Active Alerts          |
      | wlm_batch        | My Work->My Tasks->Daily View                 |
      | wlm_batch        | My Work->My Tasks->Weekly View                |
      | wlm_batch        | My Work->My Tasks->Overdue                    |
      | wlm_batch        | My Work->My Notifications->Inbox              |
      | wlm_batch        | My Work->My Notifications->Sent Items         |
      | wlm_batch        | My Work->My Notifications->Deleted Items      |
      | wlm_batch        | Group Work->All Alerts                        |
      | wlm_batch        | Group Work->WLM Historical Alerts             |
      | wlm_batch        | Group Work->All Minor Groups                  |
      | wlm_batch        | Back Office->Subjects->Customers              |
      | wlm_batch        | Back Office->Subjects->Counterparties         |
      | wlm_batch        | Back Office->Accounts                         |
      | wlm_batch        | Back Office->Transactions                     |
      | wlm_batch        | Back Office->Cards                            |
      | wlm_batch        | Back Office->Events                           |
      | wlm_batch        | Back Office->Risk Evaluated Relationships     |
      | wlm_batch        | Back Office->Risk Non Evaluated Relationships |
      | wlm_batch        | Help->About                                   |

  @DNBPLATMIG-5505
  Scenario Outline: [DNBPLATMIG-2462][DNBPLATMIG-1994][DNBPLATMIG-2730] Test for user <user> Read and Write Access + WLM Case Read Only role - Main Menu
    When I log into application by login: "<user>" and password: "<password>"
    Then I do not see menu option: "<menuOption>"
    And I logout from application

    Examples:
      | user             | password  | menuOption      |
      | wlm_batch_invest | Password1 | Change Password |
      | admin            | password  | Change Password |
#  @DNBPLATMIG-2462 - TO DO !!!
#  Scenario: WLM Batch Read and Write Access + WLM Case Read Only role - Home Page
#    When I log into application by login: "wlm_batch_invest" and password: "Password1"
#    Then I can see Home Page with sections: "WLM Batch Alerts", "WLM Alerts CDD/ODD", "New Relationships To Evaluate"
#    And I click on tab with name: "WLM Batch Alerts"
#    Then I can see icon buttons like: "Attach new Note to selected alert(s)", "Send notification", "Create new task and associate with selected alert(s)"
#    And I can see links with name like:"Assign", "Assign To Me", "WLM - Batch Mass Action"
#    And I select first check box and I click on link "Assign"
#    And I enter value: "WLMbatch Investigator" to text field with name: "USER_NAME"
#    And I click button with label: "Search"
#    And I click on link with user name: WLMbatch Investigator
#    And I click button with label "Save"
#    Then I can see message: "Workflow action completed."
#    And I select second check box and I click on link "Assign To Me"
#    Then I can see message: "Workflow action completed."
#    And I select check box with Alert in status "Under Investigation" and I click on link "WLM -Batch Mass Action"
#    And I select value: "Link To Current Case" from dropdown list with name: "Action"
#    And I select first reason from dropdown list with name: "Reason"
#    And I click button with label: "Save"
#    And I select check box with Alert in status "Under Investigation" and I click on link "WLM -Batch Mass Action"
#    Then I see warning message: "Could not process the workflow action ... due to lack of permissions."
#    And I select value: "Link to Existing Case" from dropdown list with name: "Action"
#    And I select first reason from dropdown list with name: "Reason"
#    And I click button with label: "Save"
#    Then I see warning message: "Could not process the workflow action ... due to lack of permissions."
#    Then I see warning message: "Could not process the workflow action ... due to lack of permissions."
#    And I select value: "Link to New Case" from dropdown list with name: "Action"
#    And I select first reason from dropdown list with name: "Reason"
#    And I click button with label: "Save"
#    Then I see warning message: "Could not process the workflow action ... due to lack of permissions."
#    And I can see "Home Page" icon button on the top-left corner of the screen
#    And I can see links with name: "My Alerts", "My Tasks", "My Notifications"
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-2462
  Scenario: [DNBPLATMIG-2462] WLM Batch Read and Write Access + WLM Case Read Only role - Check domain
    When I log into application by login: "wlm_batch_invest" and password: "Password1"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    When I run test for following jira stories: "DNBPLATMIG-2603"
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I logout from application

  @DNBPLATMIG-2462
  Scenario: [DNBPLATMIG-2462] WLM Batch Read and Write Access + WLM Case Read Only role - Alerts/Cases Key actions
    When I log into application by login: "wlm_batch_invest" and password: "Password1"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.WLM_BATCH.ALERT.CASE_RO.STATUS.UNDER_INVESTIGATION.ACTIONS"
    And I select menu option: "Group Work->All Cases" to call screen
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I do not see any key actions
    And I logout from application

  @DNBPLATMIG-2462
  Scenario: [DNBPLATMIG-2462] WLM Batch Read and Write Access + WLM Case Read Only role - Alerts/Cases sections
    When I log into application by login: "wlm_batch_invest" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I enter value: "CLOONEY" to filter field: "Main Customer"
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
#    Then I click icon button with hint: "Link another transaction to the Alert"
#    And I enter value: "* " to text field: "SOURCE_TXN_NUM"
#    And I click button with label: "Search"
#    And I click on select check box in row: "1" in section name: "List View"
#    Then I click icon button with hint: "Link transaction(s) to current alert"
#    And I click icon button with hint: "Linked As", in row: "1" in field " LINK_TYPE" in section name: "Transactions"
#    Then I click button with label: "Save" in popup section
#    And I click icon button with hint: "Unlink Transaction From Alert", in row: "1" in field " UNLINK_IMG_SRC_IMG" in section name: "Transactions"
#    And I click element with label: "Accounts"
#    Then I do not see icon button with hint: "Create cases on selected account(s)"
#    Then I do not see icon button with hint: "Link selected accouts(s) to the current case"
#    Then I do not see icon button with hint: "Link selected account(s) to an existing case"
#    Then I do not see icon button with hint: "Create new alert on selected account(s)"
#    Then I click icon button with hint: "Link an account to the Alert"
#    And I click button with label: "Cancel"
#    And I click icon button with hint: "Linked As", in row: "1" in field " LINK_TYPE" in section name: "Transactions"
#    Then I click button with label: "Save" in popup section
#    Then I click icon button with hint: "Unlink Account from Alert", in row: "1" in field " UNLINK_IMG_SRC_IMG" in section name: "Accounts"