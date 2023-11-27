@all
@aml
@P3
@AML_Alert_Workflows

Feature: [AML][P1] AML Alert Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-2934
  Scenario Outline: [AC S1][DNBPLATMIG-2934] Check 'AML - External' and 'AML - External Employee' domains while creating a New Minor Group and Linking a Case to a new minor group.
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Minor Groups->Create Minor Group" to call screen
    And I enter value: "<value>" to text field: "NAME"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGUNIT"
    And I click button with label: "Save"
    And I select menu option: "Group Work->All Minor Groups" to call screen
    And I click button with label: "Clear"
    And I enter value: "<value>" to text field: "MINORGROUP_NAME"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    Then I see value: "<domain>" in field: "cell_EIM_TypeSubTypeCode_Internationalized" in row: "1" in section: "Matching Minor Groups"
    When I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I select Entities tab in Assemble and View Case Information menu and go to: "Minor Groups"
    And I click icon button with hint: "Link Minor Group"
    And I click button with label: "Clear"
    And I enter value: "<value>" to text field: "MINORGROUP_NAME"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    Then I see value: "<domain>" in field: "cell_EIM_TypeSubTypeCode_Internationalized" in row: "1" in section: "Matching Minor Group"
    When I click on link in row: "1" in field "cell_EIM_Name" in section name: "Matching Minor Group"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway LC"
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Cases" to call screen
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Cases"
    And I click icon button with hint: "Link to existing Minor Group"
    And I click button with label: "Clear"
    And I enter value: "<value>" to text field: "MINORGROUP_NAME"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    Then I see value: "<domain>" in field: "cell_EIM_TypeSubTypeCode_Internationalized" in row: "1" in section: "Matching Minor Group"
    When I click on link in row: "1" in field "cell_EIM_Name" in section name: "Matching Minor Group"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | value                                    | domain                  |
      | Test AML - External Employee Minor Group | AML - External Employee |
      | Test AML - External Minor Group          | AML - External          |

  @DNBPLATMIG-2856
    @DNBPLATMIG-3151
    @DNBPALTMIG-3099
  Scenario Outline: [AC S3][DNBPLATMIG-2856][DNBPLATMIG-3151][DNBPALTMIG-3099] I check Mass Close for AML Alerts (All Alerts) - Create alert
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I create new Alert with alertDescription: "Alert for the next scenario", type: "<type>", organizationUnit: "Norway Eiendom", score: "99"
    And I logout from application

    Examples:
      | type                      |
      | AML - Suspicious Activity |


  @DNBPLATMIG-2856
    @DNBPLATMIG-3151
    @DNBPALTMIG-3099
  Scenario Outline: [AC S3][DNBPLATMIG-2856][DNBPLATMIG-3151][DNBPALTMIG-3099] I check Mass Close for AML Alerts (All Alerts)
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<type>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Triage" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I run test for following jira stories: "DNBPLATMIG-3151"
    And I click arrow icon button with hint: "Mass Close" and choose text link: "AML - Close"
    And I select value: "Duplicate" from dropdown list with name: "REASON_CODE" in popup section
    And I select value: "Erroneous" from dropdown list with name: "REASON_CODE" in popup section
    Then I do not see following values in field
      | VALUE                                                          | FIELD NAME  |
      | Activity that warrants close follow-up.                        | REASON_CODE |
      | Customer behavior appears normal.                              | REASON_CODE |
      | Previously MT-reported. Awaiting submitting additional report. | REASON_CODE |
      | Suspicious activity. Sent to AMLU for further investigation.   | REASON_CODE |
    When I clear step specific jiras
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_AML_AllAlerts_MassClosePopUpDNB_AML_MassClose_SaveMassAction10_spanicon"
    Then I see success containing message: "Workflow action completed."
    When I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I run test for following jira stories: "DNBPLATMIG-3099"
    Then I see value: "Closed" in field: " STATUS_RESOURCE_KEY" in row: "1" in section name: "Matching Alerts"
    And I see value: "aml controller" in field: " ASSIGNED_TO" in row: "1" in section name: "Matching Alerts"
    When I clear step specific jiras
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click button with label: "Audit"
    Then I see value: "Mass Close" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application

    Examples:
      | type                      |
      | AML - Suspicious Activity |

  @DNBPLATMIG-3328
  Scenario: [AC S4][DNBPLATMIG-3328] The closed date on external alerts is missing
    When I log into application by login: "admin" and password: "password"
    And I go to any active alert with type: "AML - External" and status: "New"
    And I click on tab with label: "Alert Management"
    Then I see empty value in field with name: "pairRight fieldspan_AML__AlertClosedOn"
    When I click AML Key Action button with label: "Close"
    And I select first value from dropdown list with name: "REASON_CODE"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see alert status: "Closed"
    When I select value: "TO_CHAR(SYSDATE, 'DD/MM/YYYY')" from "DUAL" where "1=1"
    Then I see value: "[TO_CHAR(SYSDATE, 'DD/MM/YYYY')]" in field: "pairRight fieldspan_AML__AlertClosedOn"
    When I click AML Key Action button with label: "Reopen"
    And I click button with label: "Save"
    Then I see alert status: "Triage"
    And I see empty value in field with name: "pairRight fieldspan_AML__AlertClosedOn"
    When I click AML Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I store value in field: "CASE_NAME"
    Then I see value: "Linked" in field: " STATUS_RESOURCE_KEY" in row: "1" in section name: "Current Alerts"
    When I click Key Action button with label: "Close"
    And I click button with label: "Save"
    Then I see case status: "Closed"
    And I see value: "Linked Closed" in field: " STATUS_RESOURCE_KEY" in row: "1" in section name: "Current Alerts"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    Then I see alert status: "Linked Closed"
    And I see value: "[TO_CHAR(SYSDATE, 'DD/MM/YYYY')]" in field: "pairRight fieldspan_AML__AlertClosedOn"
    When I click on link with text: "[CASE_NAME]"
    And I click Key Action button with label: "Re-Open"
    And I click button with label: "Save"
    Then I see case status: "Under Investigation"
    And I see value: "Linked" in field: " STATUS_RESOURCE_KEY" in row: "1" in section name: "Current Alerts"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    Then I see alert status: "Linked"
    And I see empty value in field with name: "pairRight fieldspan_AML__AlertClosedOn"
    And I logout from application