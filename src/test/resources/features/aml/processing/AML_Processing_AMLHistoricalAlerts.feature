@all
@common
@aml
@P1
@AMLHistoricalAlerts
Feature: [AML][P1][DNBPLATMIG-931][DNBPLATMIG-3199][DNBPLATMIG-3280][DNBPLATMIG-3327] Processing - AML Historical Alerts

  Background:
    Given I open environment

  @DNBPLATMIG-931
  @DNBPLATMIG-3199
  @DNBPLATMIG-3280
  @DNBPLATMIG-3327
  Scenario: [AC S3] AML Historical Alerts
    When I run test for following jira stories: "DNBPLATMIG-933,DNBPLATMIG-1023"
    And I log into application by login: "historicalalerts_user" and password: "Password1"
    And I select menu option: "Group Work->AML Historical Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "19127342043" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
#    And I see following columns in section
#      | COLUMN NAME       | SECTION NAME    |
#      | Alert Identifier  | Matching Alerts |
#      | Customer ID       | Matching Alerts |
#      | Customer Name     | Matching Alerts |
#      | Created On        | Matching Alerts |
#      | Status            | Matching Alerts |
#      | Organization Unit | Matching Alerts |
#      | Domain            | Matching Alerts |
#      | Status Date       | Matching Alerts |
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I run test for following jira stories: "DNBPLATMIG-933"
    And I see page with title: "Historical alert: ExternalAlert0000000008"
    And I see following values in field
      | VALUE                            | FIELD NAME         |
      | ExternalAlert0000000008          | ALERT_IDENTIFIER   |
      | Assigned                         | ALERT_STATUS       |
      | admin lastname                   | ASSIGNED_TO        |
      | AML                              | ALERT_TYPE         |
      | DNB Asset Management AS (Norway) | ORGANIZATION_UNIT  |
      | Machine Alert Evaluation         | SCENARIO_NAME      |
      | 19127342043                      | CUSTOMER_SOURCE_ID |
      | C201911070026DNNO                | CASE_ID            |
      | DNNO2150002478347_0059_1599      | ACCOUNT_ID         |
      | 136357778_123909673              | TRANSACTION_REF_ID |
      | EXTERNAL                         | SOURCE_SYSTEM      |
    When I run test for following jira stories: "DNBPLATMIG-934,DNBPLATMIG-3199"
    And I click button with label: "Audit Log"
    And I see at least: "1" rows in section: "Audit Log"
    And I select value: "Assign" from dropdown list with name: "ACTION_AML_HISTORICAL"
    And I click button with label: "Search"
    And I see following values in table in section with following id
      | VALUE                     | FIELD NAME                  | ROW NUMBER | SECTION ID                      |
      | Assign                    | cell_DNB_EIM_65_AuditAction | 1          | DNB_EIM_65_AlertAuditLogResults |
      | Alert Ready for Treatment | cell_DNB_EIM_65_AuditReason | 1          | DNB_EIM_65_AlertAuditLogResults |
    And I click button with label: "Clear"
    And I select value: "Information Received" from dropdown list with name: "ACTION_AML_HISTORICAL"
    And I click button with label: "Search"
    And I see following values in table in section with following id
      | VALUE                | FIELD NAME                  | ROW NUMBER | SECTION ID                      |
      | Information Received | cell_DNB_EIM_65_AuditAction | 1          | DNB_EIM_65_AlertAuditLogResults |
      | Received Information | cell_DNB_EIM_65_AuditReason | 1          | DNB_EIM_65_AlertAuditLogResults |
    And I click button with label: "Clear"
    And I select value: "Link To Existing Case" from dropdown list with name: "ACTION_AML_HISTORICAL"
    And I click button with label: "Search"
    And I see following values in table in section with following id
      | VALUE                 | FIELD NAME                  | ROW NUMBER | SECTION ID                      |
      | Link To Existing Case | cell_DNB_EIM_65_AuditAction | 1          | DNB_EIM_65_AlertAuditLogResults |
      | Doubt Present         | cell_DNB_EIM_65_AuditReason | 1          | DNB_EIM_65_AlertAuditLogResults |
    And I click button with label: "Clear"
    And I select value: "Request For Information" from dropdown list with name: "ACTION_AML_HISTORICAL"
    And I click button with label: "Search"
    And I see following values in table
      | VALUE                   | FIELD NAME                  | ROW NUMBER | SECTION NAME |
      | Request For Information | cell_DNB_EIM_65_AuditAction | 1          | Audit Log    |
      | Low priority            | cell_DNB_EIM_65_AuditReason | 1          | Audit Log    |
    When I run test for following jira stories: "DNBPLATMIG-3280"
    Then I click icon button with hint: "Export to CSV"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-932"
    And I go to Customer with id: "12806631887"
    And I click element with label: "Historical Alerts"
    And I see following values in table
      | VALUE                     | FIELD NAME       | ROW NUMBER | SECTION NAME          |
      | A201809112833404          | ALERT_IDENTIFIER | 1          | Historical AML Alerts |
      | AML - Suspicious Activity | DOMAIN_NAME      | 1          | Historical AML Alerts |
      | DNB Bank Norway           | ORGUNIT          | 1          | Historical AML Alerts |
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Historical AML Alerts"
    And I see page with title: "Historical alert: A201809112833404"
    And I see following values in field
      | VALUE                     | FIELD NAME        |
      | A201809112833404          | ALERT_IDENTIFIER  |
      | AML - Suspicious Activity | ALERT_TYPE        |
      | DNB Bank Norway           | ORGANIZATION_UNIT |
    And I logout from application
    Then I am on login page
