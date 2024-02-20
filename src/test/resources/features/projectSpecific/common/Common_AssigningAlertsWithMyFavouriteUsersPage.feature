@all
@common
@P2
@Common_MyFavouriteUsers

Feature: [Common][P2][DNBPLATMIG-5546][POC] Assigning alerts - to be able to prioritize/favorite certain users

  Background:
    Given I open environment

  @DNBPLATMIG-5546
  Scenario Outline: Sending message
    When I log into application by login: "admin" and password: "password"
    And I send "20" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | fileName            |
      | DNBPLATMIG-5546.xml |

  @DNBPLATMIG-5546
  Scenario: Permission edition
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authorisation->Permission Editor" to call screen
    And I select value: "DNB_MAIN" from dropdown list with name: "APPLICATION_ID"
    And I click button with label: "Submit"
    And I click on link with text: "/Administration/MyFavouriteUsers"
    And I select all values from multi-choice dropdown list with name: "LIST_FROM"
    And I click icon button with hint: "Move option to the right select list"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-10058 - Action completed successfully."
    And I logout from application

  @DNBPLATMIG-5546
  Scenario Outline: Adding <value> users to favourite for <user>
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Administration->Authentication->My Favourite Users" to call screen
    And I click button with label: "Add New Favourite Users"
    And I enter value: "<value>" to filter field: "Username"
    And I click on select check box in row: "1" in section name: "Add Favourite Users"
    And I click on select check box in row: "2" in section name: "Add Favourite Users"
    And I click on select check box in row: "3" in section name: "Add Favourite Users"
    And I click on select check box in row: "4" in section name: "Add Favourite Users"
    And I click on select check box in row: "5" in section name: "Add Favourite Users"
    And I click button with label: "Add"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I see at least: "3" rows in section name: "Users"
    And I logout from application

    Examples:
      | value | user                           | password  |
      | AML   | admin                          | password  |
      | WLM   | admin                          | password  |
      | AML   | dnb_norwegian_aml_investigator | Password1 |
      | WLM   | dnb_norwegian_aml_investigator | Password1 |

  @DNBPLATMIG-5546
  Scenario: Filtering users
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->My Favourite Users" to call screen
    And I store value in field: "USER_NAME" in row: "1" in section name: "Users"
    And I enter value: "[USER_NAME]" to filter field: "Username"
    Then I am validating filtering for column with fieldname: "USER_NAME" and value: "[USER_NAME]"
    And I logout from application

  @DNBPLATMIG-5546
  Scenario: Sorting users
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->My Favourite Users" to call screen
    Then I sort and validate sorted values for column: "Username" with field "USER_NAME" in section: "Users"
    And I logout from application

  @DNBPLATMIG-5546
  Scenario Outline: Deleting <value> users from favourite for <user>
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Administration->Authentication->My Favourite Users" to call screen
    And I enter value: "<value>" to filter field: "Username"
    And I click on select check box in row: "1" in section name: "Users"
    And I click on select check box in row: "2" in section name: "Users"
    And I click button with label: "Delete"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I clear filters on interactive section
    Then I see "<numberOfRows>" rows in table with ID: "DNB_FavouriteUsers_interactiveListTable"
    And I logout from application

    Examples:
      | value | user                           | password  | numberOfRows |
      | AML   | admin                          | password  | 8            |
      | WLM   | admin                          | password  | 6            |
      | AML   | dnb_norwegian_aml_investigator | Password1 | 8            |
      | WLM   | dnb_norwegian_aml_investigator | Password1 | 6            |

  @DNBPLATMIG-5546
  Scenario: Searching for an alert: Active, DS_NO, WLM - Filtering Transactions alert
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "DS_NO" from dropdown list with name: "AT_DATASOURCE_ID"
    And I select value: "WLM - Filtering Transactions" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I click on tab with label: "Alert Details"
    And I am getting Alert ID from main content on Alert Details Page
    And I logout from application

  @DNBPLATMIG-5546
  Scenario: Validation of section My Favourite Users after Reassign for Dual Control key action
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select value: "Reassign for Dual Control" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    Then I do not see value: "AML" in field: "USER_NAME"
    # Filtering
    When I store value in field: "USER_NAME" in row: "1" in section name: "Users"
    And I enter value: "[USER_NAME]" to filter field: "Select User"
    Then I am validating filtering for column with fieldname: "USER_NAME" and value: "[USER_NAME]"
    When I clear filters on interactive section
    # Sorting
    Then I sort and validate sorted values for column: "Select User" with field "USER_NAME" in section: "My Favourite Users"
    When I click on link in row: "1" in field "USER_NAME" in section name: "My Favourite Users"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

  @DNBPLATMIG-5546
  Scenario: Validation of section My Favourite Users after Assign key action
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select value: "Assign" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    Then I see value: "AML" in field: "USER_NAME" in the table
    # 2 WLM users and 2 AML users = 4
    And I see at least: "4" rows in section name: "My Favourite Users"
    When I enter value: "AML" to filter field: "Select User"
    And I store value in field: "USER_NAME" in row: "1" in section name: "My Favourite Users"
    # Filtering
    And I enter value: "[USER_NAME]" to filter field: "Select User"
    Then I am validating filtering for column with fieldname: "USER_NAME" and value: "[USER_NAME]"
    When I clear filters on interactive section
    # Sorting
    Then I sort and validate sorted values for column: "Select User" with field "USER_NAME" in section: "My Favourite Users"
    # Attempt to select inappropriate user
    When I enter value: "AML" to filter field: "Select User"
    And I store value in field: "USER_NAME" in row: "1" in section name: "My Favourite Users"
    And I click on link in row: "1" in field "USER_NAME" in section name: "My Favourite Users"
    Then I see message with text: "CFG-41003 - [USER_NAME] does not have sufficient permission to execute function"
     # Attempt to select appropriate user
    When I enter value: "WLM" to filter field: "Select User"
    And I remember favourite user for Assign key action
    And I click on link in row: "1" in field "USER_NAME" in section name: "My Favourite Users"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

  @DNBPLATMIG-5546
  Scenario: Validation if Reassign to Dual Control and Assign key actions were performed successfully (status and user)
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click on tab with label: "Alert Details"
    Then I see value: "Reassigned for Dual Control" in field: "pairRight fieldspan_WLM_AlertDetails_Status"
    And I assert that alert was assigned to the correct favourite user
    And I logout from application


