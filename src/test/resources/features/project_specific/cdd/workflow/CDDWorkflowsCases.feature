@all
@common
@P1
@CDDWorkflow_Case
Feature: [BASE][P1] CDD Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-3065
  Scenario: [AC S1] Create Case: Narrative field should be pre-populated with comment from investigator (CDD)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I enter value: "Norway" to filter field: "Organization Unit"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign"
    And I enter value: "Aml Investigator" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "4" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I enter value: "Assign to dnb_norwegian_aml_investigator" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click on tab with label: "Audit Log"
    And I see value: "Assign to dnb_norwegian_aml_investigator" in field: "cell_EIM_AuditComment" in row: "1" in section: "Audit Log"
    And I logout from application
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I click Key Action button with label: "Link To New Case"
    Then I see value: "Assign to dnb_norwegian_aml_investigator" in field: "CASE_NARRATIVE"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    Then I see value: "Assign to dnb_norwegian_aml_investigator" in field: "CASE_NARRATIVE"
    And I click icon button with hint: "Create New Case"
    And I do not see value: "Assign to dnb_norwegian_aml_investigator" in field: "CASE_NARRATIVE"
    Then I logout from application

#  # Known bug, will work when fixed
#  @DNBPLATMIG-1849
#  Scenario: Check if Close/report to regulator works correctly for CDD Cases
#    Then I am on login page
#    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
#    Then I click on tab with label: "CDD Alerts"
#    When I enter value: "New" to filter field: "Status"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
#    And I click Key Action button with label: "Assign To Me"
#    And I click Key Action button with label: "Link To New Case"
#    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
#    And I click button with label: "Save"
#    And I store value in field: "CASE_NAME"
#    When I select menu option: "Group Work->All Cases" to call screen
#    And I click element by id: "EIM_SearchOtherAttributes"
#    And I select current date to
#    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
#    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
#    And I enter value: "[CASE_NAME]" to text field: "NAME"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
#    And I see case status: "Under Investigation"
#    #    And I click Key Action button with label: "Report to Regulator"
#    And I click Key Action button with label: "Close"
#    And I run test for following jira stories: "DNBPLATMIG-2227"
#    And I see following values in dropdown field
#      | VALUE               | DROPDOWN FIELD NAME |
#      | Not suspicious      | REASON_CODE         |
#      | Other               | REASON_CODE         |
#      | Previously reported | REASON_CODE         |
#    And I enter value: "Test1234" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I see case status: "Closed"
#    And I click Key Action button with label: "Re-Open"
#    And I click button with label: "Save"
#    And I click Key Action button with label: "Assign"
#    And I enter value: "%test 1%" to text field: "USER_NAME"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
#    And I see following values in dropdown field
#      | VALUE                            | DROPDOWN FIELD NAME |
#      | Case Officer Absent              | REASON_CODE         |
#      | Case Officer Left                | REASON_CODE         |
#      | Case Officer return from absence | REASON_CODE         |
#      | Change in responsibility         | REASON_CODE         |
#    And I click button with label: "Save"
#    And I clear step specific jiras
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-2138
  Scenario: Check if Link to New Case works correctly for CDD Cases
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on link in row: "2" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    When I run test for following jira stories: "DNBPLATMIG-1851"
    And I select value: "Suspicious Presentation" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I select value: "Suspicious behaviour" from dropdown list with name: "DOM_REP_REASON_CODE"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1852"
    And I select value: "Rolf Fred Hatledal, AB Number: BA86762" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "Institution" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    And I see following values in field
      | VALUE       | FIELD NAME                |
      | BA86762     | DNB_REPORTING_EMPLOYEE    |
      | 000017      | DNB_REPORTING_BRANCH      |
      | BRANCH 0017 | DNB_REPORTING_BRANCH_NAME |
    And I clear step specific jiras
    And I click on link in row: "1" in field " UNLINK_IMG_SRC" in section name: "Current Alerts"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2290
  Scenario: Check if Link to Link to New Case works correctly for CDD Cases for Controller user
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "GEORGE CLOONEY" to text field: "CUSTOMER_NAME"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I see alert status: "Under Investigation"
    And I click Key Action button with label: "Link To New Case"
    And I enter value: "Test1234" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Rolf Fred Hatledal, AB Number: BA86762" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "Internal" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I click Key Action button with label: "Assign"
    And I click button with label: "Cancel"
    And I see value: "aml controller" in field: "ASSIGNED_TO"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I click Key Action button with label: "Assign"
    And I click button with label: "Cancel"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2847
  Scenario: Check if Case permission only is able to see the Comments from previous Investigation tab
    Then I am on login page
    When I log into application by login: "user_case_all_dom" and password: "Password1"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I do not see tab with label: "Comments from previous investigations"
    And I logout from application
    Then I am on login page
