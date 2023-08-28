@all
@aml
@P1
@AMLHistoricalAlerts
Feature: [AML][P1][DNBPLATMIG-931][DNBPLATMIG-3199][DNBPLATMIG-3280][DNBPLATMIG-3327] Processing - AML Historical Alerts

  Background:
    Given I open environment
    And I log into application by login: "historicalalerts_user" and password: "Password1"

  @DNBPLATMIG-931
    @DNBPLATMIG-3199
    @DNBPLATMIG-3280
    @DNBPLATMIG-3327
  Scenario Outline: [AC S3] AML Historical Alerts
    When I run test for following jira stories: "DNBPLATMIG-933,DNBPLATMIG-1023"
    And I select menu option: "Group Work->AML Historical Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "<custID>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I run test for following jira stories: "DNBPLATMIG-933"
    Then I see page with title: "Historical alert: <alertID>"
    And I see following values in field
      | VALUE                            | FIELD NAME                                                 |
      | <alertID>                        | pairRight fieldspan_DNB_EIM_65_HistAlertsDet_AlertID       |
      | Assigned                         | pairRight fieldspan_DNB_EIM_65_HistAlertsDet_AlertStatus   |
      | admin lastname                   | pairRight fieldspan_DNB_EIM_65_HistAlertsDet_AssignedTo    |
      | AML                              | pairRight fieldspan_DNB_EIM_65_HistAlertsDet_AlertType     |
      | DNB Asset Management AS (Norway) | pairRight fieldspan_DNB_EIM_65_HistAlertsDet_OrgUnit       |
      | Machine Alert Evaluation         | pairRight fieldspan_DNB_EIM_65_HistAlertsDet_ScenarioName  |
      | <custID>                         | pairRight fieldspan_DNB_EIM_65_HistAlertsDet_CustSourceID  |
      | C201911070026DNNO                | pairRight fieldspan_DNB_EIM_65_HistAlertsDet_CaseID        |
      | DNNO2150002478347_0059_1599      | pairRight fieldspan_DNB_EIM_65_HistAlertsDet_AccountID     |
      | 136357778_123909673              | pairRight fieldspan_DNB_EIM_65_HistAlertsDet_TransactionID |
      | EXTERNAL                         | pairRight fieldspan_DNB_EIM_65_HistAlertsDet_SourceSytsem  |
    When I run test for following jira stories: "DNBPLATMIG-934,DNBPLATMIG-3199"
    And I click button with label: "Audit Log"
    Then I see at least: "1" rows in section: "Audit Log"
    When I select value: "Assign" from dropdown list with name: "ACTION_AML_HISTORICAL"
    And I click button with label: "Search"
    Then I see following values in table in section with following id
      | VALUE                     | FIELD NAME                  | ROW NUMBER | SECTION ID                      |
      | Assign                    | cell_DNB_EIM_65_AuditAction | 1          | DNB_EIM_65_AlertAuditLogResults |
      | Alert Ready for Treatment | cell_DNB_EIM_65_AuditReason | 1          | DNB_EIM_65_AlertAuditLogResults |
    When I click button with label: "Clear"
    And I select value: "Information Received" from dropdown list with name: "ACTION_AML_HISTORICAL"
    And I click button with label: "Search"
    Then I see following values in table in section with following id
      | VALUE                | FIELD NAME                  | ROW NUMBER | SECTION ID                      |
      | Information Received | cell_DNB_EIM_65_AuditAction | 1          | DNB_EIM_65_AlertAuditLogResults |
      | Received Information | cell_DNB_EIM_65_AuditReason | 1          | DNB_EIM_65_AlertAuditLogResults |
    When I click button with label: "Clear"
    And I select value: "Link To Existing Case" from dropdown list with name: "ACTION_AML_HISTORICAL"
    And I click button with label: "Search"
    Then I see following values in table in section with following id
      | VALUE                 | FIELD NAME                  | ROW NUMBER | SECTION ID                      |
      | Link To Existing Case | cell_DNB_EIM_65_AuditAction | 1          | DNB_EIM_65_AlertAuditLogResults |
      | Doubt Present         | cell_DNB_EIM_65_AuditReason | 1          | DNB_EIM_65_AlertAuditLogResults |
    When I click button with label: "Clear"
    And I select value: "Request For Information" from dropdown list with name: "ACTION_AML_HISTORICAL"
    And I click button with label: "Search"
    Then I see following values in table
      | VALUE                   | FIELD NAME                  | ROW NUMBER | SECTION NAME |
      | Request For Information | cell_DNB_EIM_65_AuditAction | 1          | Audit Log    |
      | Low priority            | cell_DNB_EIM_65_AuditReason | 1          | Audit Log    |
    When I run test for following jira stories: "DNBPLATMIG-3280"
    Then I click icon button with hint: "Export to CSV"
    # TODO Validate if the file has download, not only if it's possible to click the button
    And I clear step specific jiras
    And I logout from application

    Examples:
      | custID      | alertID                 |
      | 19127342043 | ExternalAlert0000000008 |

  @DNBPLATMIG-932
  Scenario Outline: Historic Alert Details Tab on Customer Screen
    When I go to Customer with id: "<custID>"
    And I click element with label: "Historical Alerts"
    Then I see following values in table
      | VALUE                     | FIELD NAME       | ROW NUMBER | SECTION NAME          |
      | <alertID>                 | ALERT_IDENTIFIER | 1          | Historical AML Alerts |
      | AML - Suspicious Activity | DOMAIN_NAME      | 1          | Historical AML Alerts |
      | DNB Bank Norway           | ORGUNIT          | 1          | Historical AML Alerts |
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Historical AML Alerts"
    Then I see page with title: "Historical alert: <alertID>"
    And I see following values in field
      | VALUE                     | FIELD NAME                                             |
      | <alertID>                 | pairRight fieldspan_DNB_EIM_65_HistAlertsDet_AlertID   |
      | AML - Suspicious Activity | pairRight fieldspan_DNB_EIM_65_HistAlertsDet_AlertType |
      | DNB Bank Norway           | pairRight fieldspan_DNB_EIM_65_HistAlertsDet_OrgUnit   |
    And I logout from application

    Examples:
      | custID      | alertID          |
      | 12806631887 | A201809112833404 |

