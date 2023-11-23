@ignore
@P2
@WatchlistManager
Feature: [BASE][P2] Screen Common - Watchlist Manager

  Background:
    Given I open environment

  @DNBPLATMIG-3022
  Scenario: [AC S1][DNBPLATMIG-3022] Check PEP Category Column value correct and PEP category index in self PEP exclusion lists
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
    And I enter value: "Confirmed Self Declared PEP list" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I click button with label: "List Name: Confirmed Self Declared PEP list"
    And I do not see certain value: "pep_category_index" in column name: "Index Name" in section: "Search Indexes"
    And I select value: "PEP_CATEGORY" from dropdown list with name: "COLUMN_NAME"
    And I enter value: "FAMPEP" to text field: "COLUMN_VALUE"
    And I click button with label: "OK"
    And I see value: "FAMPEP" in row: "1" in column with text: "PEP_NAME" in section name: "List Data"
    And I enter value: "BUSPEP" to text field: "COLUMN_VALUE"
    And I click button with label: "OK"
    And I see value: "BUSPEP" in row: "1" in column with text: "PEP_NAME" in section name: "List Data"
    And I enter value: "SLFPEP" to text field: "COLUMN_VALUE"
    And I click button with label: "OK"
    And I see value: "SLFPEP" in row: "1" in column with text: "PEP_NAME" in section name: "List Data"
    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
    And I enter value: "Self Declared Not PEP list" to text field with Id: "sys_wlm_section_leftbar_interactiveListTable_sys_wlm_field_listName_filterCell_0"
    And I click button with label: "List Name: Self Declared Not PEP list"
    And I do not see certain value: "pep_category_index" in column name: "Index Name" in section: "Search Indexes"
    And I select value: "PEP_CATEGORY" from dropdown list with name: "COLUMN_NAME"
    And I enter value: "FAMPEP" to text field: "COLUMN_VALUE"
    And I click button with label: "OK"
    And I see value: "FAMPEP" in row: "1" in column with text: "PEP_NAME" in section name: "List Data"
    And I enter value: "BUSPEP" to text field: "COLUMN_VALUE"
    And I click button with label: "OK"
    And I see value: "BUSPEP" in row: "1" in column with text: "PEP_NAME" in section name: "List Data"
    And I enter value: "SLFPEP" to text field: "COLUMN_VALUE"
    And I click button with label: "OK"
    And I see value: "SLFPEP" in row: "1" in column with text: "PEP_NAME" in section name: "List Data"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-3390
  Scenario: [AC S7][DNBPLATMIG-3390] Comments entered in PEP Risk Evaluation (WLM Alerts) are validated and get cleared when validation
  warning is thrown
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "0101070008B" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "PEP Risk Relationship Evaluation"
    And I click on select check box in row: "1" in section name: "PEP Risk Relationship Evaluation"
    And I enter long text into text field: "COMMENT_TEXT
    And I click button with label: "Update"
    And I see value: "The copy warned the Little Blind Text, that " in text field: "COMMENT_TEXT"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-3436
  Scenario: [AC S7][DNBPLATMIG-3436] Screen for Single Lookup alerts in WLM Filtering Transactions contains incorrect section with Key Actions
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I select menu option: "Watchlist Manager->Processing->Single Lookup" to call screen
    And I select value: "DS_NO" from dropdown list with name: "DS_ID"
    And I click button with label: "Change"
    And I enter value: "Bin Laden" to text field: "othername"
    And I click button with label: "Perform"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Filtering Transactions" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Single Lookup" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I click element with label: "Alert Details"
    And I store value in field: "ALERT_IDENTIFIER"
    And I select value: "Assign To Me" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I see success containing message: "Workflow action completed."
    And I select value: "Add comment" from dropdown list with name: "workflowActionId"
    And I enter value: "Test comment" to text field: "workflowAuditComment"
    And I click button with label: "Perform"
    And I see success containing message: "Workflow action completed."
    And I select value: "Request Block" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I see success containing message: "Workflow action completed."
    And I select value: "Assign" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_DNB_WLM_AlertUserNameResults" in section name: "Matching Users"
    And I see success containing message: "Workflow action completed."
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I select value: "Reassign for Investigation" from dropdown list with name: "workflowActionId"
    And I click button with label: "Perform"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_DNB_WLM_AlertUserNameResults" in section name: "Matching Users"
    And I see success containing message: "Workflow action completed."
    And I logout from application