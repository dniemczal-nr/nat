@all
@common
@P2
@CheckAuditLog_Workflows
Feature: [BASE][P2] Common - Check Audit Log after workflow action

  Background:
    Given I open environment

  @DNBPLATMIG-2742
  Scenario Outline: [AC S2][DNBPLATMIG-2742] Audit log has duplicate record for Mass Assign to me CDD/ODD alert having status Under investigation
    When I log into application by login: "admin" and password: "password"
    And I go to any active alert with type: "<domain>" and status: "New"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click icon button with hint: "Assign To Me"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I see alert status: "Under Investigation"
    And I click on tab with label: "Audit Log"
    Then I see "1" rows in table with ID: "WLM_AlertAuditLog_EimInt_v46_listTable"
    And I see value: "Assign To Me (Mass Action)" in column: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    When I select tab: "Audit" in Assemble and View Alert Information menu
    And I select value: "Assign To Me (Mass Action)" from dropdown list: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see "1" rows in table with ID: "EIM_AlertAuditLogResults_listTable"
    And I see value: "Assign To Me (Mass Action)" in column: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application

    Examples:
      | domain                    |
      | CDD - ODD                 |
      | CDD - Customer Acceptance |

  @DNBPLATMIG-2742
  Scenario: [AC S2][DNBPLATMIG-2742] Audit log has duplicate record for Mass close WLM alerts - Under Investigation
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list: "DOMAIN_ID"
    And I select value: "Active" from dropdown list: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click WLM Key Action button with label: "Assign To Me"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click arrow icon button with hint: "Mass Close" and choose text link: "WLM - Close"
    And I click element by id: "DNB_WLM_AllAlerts_MassClosePopUpDNB_WLM_MassClose_SaveMassAction10_spanicon"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see alert status: "Closed"
    And I click on tab with label: "Audit Logs"
    And I see value: "Mass Close" in field: "cell_WLM_actionDescription_New_47" in row: "1" in section name: "Audit Logs"
    When I select tab: "Audit" in Assemble and View Alert Information menu
    And I select value: "Mass Close" from dropdown list: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see "1" rows in table with ID: "EIM_AlertAuditLogResults_listTable"
    And I see value: "Mass Close" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application

  @DNBPLATMIG-2742
  Scenario Outline: [AC S2][DNBPLATMIG-2742] Audit log has duplicate record for Mass assign to me CDD/ODD alerts Linked
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list: "DOMAIN_ID"
    And I select value: "Active" from dropdown list: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click on link with text: "Assign To Me"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I see alert status: "Linked"
    When I click on tab with label: "Audit Log"
    Then I see value: "Assign To Me (Mass Action)" in column: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    But I do not see value: "Assign To Me (Mass Action)" in column: "cell_EIM_AuditAction" in row: "2" in section name: "Audit Log"
    When I select tab: "Audit" in Assemble and View Alert Information menu
    And I select value: "Assign To Me (Mass Action)" from dropdown list: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see "1" rows in table with ID: "EIM_AlertAuditLogResults_listTable"
    And I see value: "Assign To Me (Mass Action)" in column: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application

    Examples:
      | domain    |
      | CDD - ODD |

  @DNBPLATMIG-3076
  @DNBPLATMIG-3279
  Scenario: [AC S2][AC S3][DNBPLATMIG-3076][DNBPLATMIG-3279] CDD - Audit log related Observation for CDD and WLM Case and Alert and exclusions
    When I log into application by login: "admin" and password: "password"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I assign to me the current Alert if it is not already assigned to me
    And I click Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    And I select value: "Assign" from dropdown list with name: "DNB_ACTION_ALERT"
    And I select performed current date from with hint performed between from
    And I select performed current date to with hint performed between to
    And I store value in field: "ACTION_DATE_ALERT_TO"
    And I click button with label: "Search"
    Then I see: "1" rows in section: "Audit Log"
    And I see value: "Assign" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I see value: "[ACTION_DATE_ALERT_TO]" in field: "cell_DNB_AuditAlertActionDate" in row: "1" in section: "Audit Log"
    When I select value: "Assign To Me" from dropdown list with name: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see: "1" rows in section: "Audit Log"
    And I see value: "Assign To Me" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    When I select value: "Link To New Case" from dropdown list with name: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see: "1" rows in section: "Audit Log"
    And I see value: "Link To New Case" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application

  @DNBPLATMIG-3076
  @DNBPLATMIG-3254
  @DNBPLATMIG-3279
  Scenario: [AC S2][AC S3][DNBPLATMIG-3076][DNBPLATMIG-3254][DNBPLATMIG-3279] WLM - Audit log related Observation for CDD and WLM Case and Alert and exclusions
    When I log into application by login: "admin" and password: "password"
    And I click element with label: "WLM Alerts CDD/ODD"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "WLM Alerts CDD/ODD"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    And I click WLM Key Action button with label: "Unlink"
    And I click button with label: "Save"
    And I select value: "Confirmed Self Declared PEP list" in row: "1" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click element with label: "PEP Risk Relationship Evaluation"
    And I select value: "HIGH RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I enter value: "Test" to text field: "COMMENT_TEXT"
    And I click button with label: "Update"
    And I click WLM Key Action button with label: "Match"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I click on tab with part of label: "SELF PEP Matches"
    And I select value: "Self Declared Not PEP list" in row: "1" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I enter value: "Test1" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click button with label: "Exclude anyway"
    And I click WLM Key Action button with label: "Disprove"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    And I select performed current date from with hint performed between from
    And I select performed current date to with hint performed between to
    And I store value in field: "ACTION_DATE_ALERT_TO"
    And I select value: "Assign" from dropdown list with name: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see: "1" rows in section: "Audit Log"
    And I see value: "Assign" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I see value: "[ACTION_DATE_ALERT_TO]" in field: "cell_DNB_AuditAlertActionDate" in row: "1" in section name: "Audit Log"
    When I select value: "Assign To Me" from dropdown list with name: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see: "1" rows in section: "EIM_AlertAuditLogResults"
    And I see value: "Assign To Me" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    When I select value: "Link To New Case" from dropdown list with name: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see: "5" rows in section: "EIM_AlertAuditLogResults"
    And I see value: "Link To New Case" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    When I select value: "Exclude" from dropdown list with name: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see: "2" rows in section: "EIM_AlertAuditLogResults"
    And I see value: "Exclude" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    When I select value: "Disprove" from dropdown list with name: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see: "3" rows in section: "EIM_AlertAuditLogResults"
    And I see value: "Disprove" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    When I select value: "Match" from dropdown list with name: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see: "3" rows in section: "EIM_AlertAuditLogResults"
    And I see value: "Match" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application

  @DNBPLATMIG-2742
  @DNBPLATMIG-3279
  Scenario: [AC S2][AC S3][DNBPLATMIG-2742][DNBPLATMIG-3279] Audit log has duplicate record for Mass assign to me CDD alerts Recommend To Reject
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list: "DOMAIN_ID"
    And I select value: "Active" from dropdown list: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click Key Action button with label: "Recommend To Reject"
    And I enter value: "Recommend to Reject Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    # Recommend to Reject not possible in Assign To Me (Mass Action)
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    Then I see alert status: "Recommend To Reject"
    When I click Key Action button with label: "Assign To Me"
    And I click on tab with label: "Audit Log"
    Then I see value: "Assign To Me" in field: "cell_EIM_AuditAction" in row: "1" in section id: "WLM_AlertAuditLog_EimInt_v46"
    And I see value: "Recommend To Reject" in field: "cell_EIM_AuditAction" in row: "2" in section id: "WLM_AlertAuditLog_EimInt_v46"
    When I select tab: "Audit" in Assemble and View Alert Information menu
    And I select value: "Assign To Me" from dropdown list: "DNB_ACTION_ALERT"
    And I select current date for field: "Performed between From Calendar Control"
    And I click button with label: "Search"
    Then I see "1" rows in table with ID: "EIM_AlertAuditLogResults_listTable"
    And I see value: "Assign To Me" in column: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application

  @DNBPLATMIG-2779
  Scenario: [AC S5][DNBPLATMIG-2779] Mass assign and mass close should only be available where the workflow charts (alert
  lifecycle) allows single-action assign or -close (WLM New/Under Investigation)
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list: "DOMAIN_ID"
    And I select value: "Active" from dropdown list: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click on select check box in row: "2" in section name: "Matching Alerts"
    And I click on link with text: "Assign To Me"
    Then I see success containing message: "Workflow action completed."
    When I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click on select check box in row: "2" in section name: "Matching Alerts"
    And I click on link with text: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    Then I see success containing message: "Workflow action completed."
    When I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "userek test" to text field: "AllAlerts.ASSIGNED_TO"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list: "DOMAIN_ID"
    And I select value: "Active" from dropdown list: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click on select check box in row: "2" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_WLM_MassCloseAlertDNB_AllAlerts_MassCLoseAlert5_spanicon"
    And I click element by id: "DNB_WLM_AllAlerts_MassClosePopUpDNB_WLM_MassClose_SaveMassAction10_spanicon"
    Then I see success containing message: "Workflow action completed."
    And I logout from application

  @DNBPLATMIG-2742
  @DNBPLATMIG-2779
  Scenario: [AC S2][AC S5][DNBPLATMIG-2742][DNBPLATMIG-2779] Audit log has duplicate record for Mass assign to me CDD/ODD alerts Linked
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list: "DOMAIN_ID"
    And I select value: "Active" from dropdown list: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click on link with text: "Assign To Me"
    And I see warning containing message: "WRN5598 - You can only mass assign CDD alerts in a status of 'New' or 'Under Investigation'."
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see alert status: "Linked"
    And I click on tab with label: "Audit Log"
    And I do not see value: "Assign To Me (Mass Action)" in column: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application

  @DNBPLATMIG-2742
  Scenario: [AC S2][DNBPLATMIG-2742] Audit log has duplicate record for Mass assign to me CDD/ODD alerts Linked
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - ODD" from dropdown list: "DOMAIN_ID"
    And I select value: "Active" from dropdown list: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click on link with text: "Assign To Me"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I see alert status: "Linked"
    And I click on tab with label: "Audit Log"
    And I see value: "Assign To Me (Mass Action)" in column: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    When I select tab: "Audit" in Assemble and View Alert Information menu
    And I select value: "Assign To Me (Mass Action)" from dropdown list: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see "1" rows in table with ID: "EIM_AlertAuditLogResults_listTable"
    And I see value: "Assign To Me (Mass Action)" in column: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application

  @DNBPLATMIG-2779
  Scenario Outline: Preparing data - alerts with status Awaiting Information
    When I log into application by login: "<user>" and password: "<password>"
    And I change user: "<user>" settings if there is force change password screen
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list: "DOMAIN_ID"
    And I select value: "Active" from dropdown list: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Request For Information"
    And I enter random value to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | user      | password  |
      | wlm_batch | Password1 |
      | wlm_batch | Password1 |

  @DNBPLATMIG-2779
  Scenario: [AC S5][DNBPLATMIG-2779] Mass assign and mass close should only be available where the workflow charts (alert
  lifecycle) allows single-action assign or -close (WLM Awaiting Information)
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list: "DOMAIN_ID"
    And I select value: "Active" from dropdown list: "ACTIVE_FLAG"
    And I select value: "Awaiting Information" from dropdown list: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click on select check box in row: "2" in section name: "Matching Alerts"
    And I click on link with text: "Assign To Me"
    Then I see warning containing message: "You can only mass assign WLM alerts in a status of 'New' or 'Under Investigation'."
    When I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list: "DOMAIN_ID"
    And I select value: "Active" from dropdown list: "ACTIVE_FLAG"
    And I select value: "Awaiting Information" from dropdown list: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click on select check box in row: "2" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_WLM_MassCloseAlertDNB_AllAlerts_MassCLoseAlert5_spanicon"
    And I click element by id: "DNB_WLM_AllAlerts_MassClosePopUpDNB_WLM_MassClose_SaveMassAction10_spanicon"
    Then I see warning containing message: "You have chosen alerts which can't be closed from a current status. Please select an alert in a status of 'Under Investigation'."
    And I logout from application

  @DNBPLATMIG-3399
  Scenario Outline: [AC S7][DNBPLATMIG-3399] The Reason value populated in Audit log for mass close action is not displayed correctly
    When I log into application by login: "<user>" and password: "Password1"
    And I change user: "<user>" settings if there is force change password screen
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Triage" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click on select check box in row: "2" in section name: "Matching Alerts"
    And I click on select check box in row: "3" in section name: "Matching Alerts"
    And I store value in field: "ALERT_IDENTIFIER" in row: "3" in section name: "Matching Alerts"
    And I click arrow icon button with hint: "Mass Close" and choose text link: "AML - Close"
    And I select value: "Duplicate" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_AML_AllAlerts_MassClosePopUpDNB_AML_MassClose_SaveMassAction10_spanicon"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    Then I see value: "Mass Close" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application

    Examples:
      | user                         |
      | dnb_norwegian_aml_controller |