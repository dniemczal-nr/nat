@all
@aml
@P2
@ReadOnlyFunctionalities
Feature: [AML][P3] Check Read Only User

  Background:
    Given I open environment

    # Case created in prerequirements

  @DNBPLATMIG-980
  @amlWithAdmin
  Scenario: [DNBPLATMIG-980] Read Only Functionalities - Check if Narrative and External Comment fields are disabled for readonly user
    When I log into application by login: "admin" and password: "password"
    And I go to Case with alternate identifier: "DNBPLATMIG-980"
    And I store value in field: "CASE_NAME"
    And I hove over element with title: "Case Details"
    And I click on link with text: "External Comment"
    And I enter value: "External Comment" to text field: "DNB_EXTERNAL_COMMENT"
    And I click button with label: "Save"
    And I logout from application
    And I log into application by login: "test_aml_control" and password: "Password1"
    And I go to Case with id: "[CASE_NAME]"
    Then Field with name: "CASE_NARRATIVE" is disabled
    When I run test for following jira stories: "DNBPLATMIG-1024"
    And I hove over element with title: "Case Details"
    And I click element with label: "Narrative"
    Then Field with name: "CASE_NARRATIVE" is disabled
    And I hove over element with title: "Case Details"
    And I click on link with text: "External Comment"
    Then Field with name: "DNB_EXTERNAL_COMMENT" is disabled
    And I logout from application

    # Alert created in prerequirements

  @DNBPLATMIG-1115
  Scenario: [DNBPLATMIG-1115] User - Read access user able to link employee in Alert
    When I log into application by login: "user_readonlyalertcase" and password: "Password1"
    And I go to Alert with description: "DNBPLATMIG-1115"
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Employees"
    Then I do not see icon button with hint: "Link Employee"
    And I logout from application

  @DNBPLATMIG-3119
  Scenario: [AC S3][DNBPLATMIG-3119] Change of presentation in audit log and group work-all alerts for permission read only on alerts: Name of controller/investigator to be hidden
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click AML Key Action button with label: "Assign To Me"
    And I logout from application
    When I log into application by login: "aml_readonly" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I see value: "Permission denied" in field: "ASSIGNED_TO" in row: "1" in section name: "Matching Alerts"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Audit Log"
    Then I see value: "Permission denied" in field: "cell_EIM_AuditPerformedBy_2" in row: "1" in section name: "Audit Log"
    When I select tab: "Audit" in Assemble and View Alert Information menu
    And I select performed current date to with hint performed between to
    And I click button with label: "Search"
    Then I see value: "Permission denied" in field: "cell_DNB_AuditAlertPerformedBy" in row: "1" in section name: "Audit Log"
    And I logout from application

  @DNBPLATMIG-2847
  Scenario Outline: [DNBPLATMIG-2847] Check if Case permission only is able to see the Comments from previous Investigation tab
    When I log into application by login: "user_case_all_dom" and password: "Password1"
    And I go to Case with alternate identifier: "<altID>"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    Then I do not see tab with label: "Comments from previous investigations"
    And I logout from application

    Examples:
      | altID           |
      | DNBPLATMIG-2847 |