@all
@screen
@P3
@Common_InactiveUnavailableInDropdownOnWlmCddPepAlertsPage

Feature: [Common][P3][DNBPLATMIG-4451] Screen Common - Inactive filter unavailable in the Dropdown list for WLM/CDD PEP Alerts SLA Dashboard

  # Overwriten by DNBPLATMIG-5381

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    And I open section with text: "Alert Attributes" if it is not opened

  @DNBPLATMIG-4451_1
  Scenario Outline: [AC S12] Active
    Then I see following values in dropdown field
      | VALUE  | DROPDOWN FIELD NAME |
      | Active | ACTIVE_FLAG         |
    When I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    Then I see following values in dropdown field
      | VALUE                       | DROPDOWN FIELD NAME |
      | Awaiting Information        | ALERT_STATUS        |
      | Block Requested             | ALERT_STATUS        |
      | Information Received        | ALERT_STATUS        |
      | Linked                      | ALERT_STATUS        |
      | New                         | ALERT_STATUS        |
      | Pending                     | ALERT_STATUS        |
      | Reassigned for Dual Control | ALERT_STATUS        |
      | Recommend To Accept         | ALERT_STATUS        |
      | Recommend To Reject         | ALERT_STATUS        |
      | Referred                    | ALERT_STATUS        |
      | Reopened                    | ALERT_STATUS        |
      | Review Completed            | ALERT_STATUS        |
      | Review Requested            | ALERT_STATUS        |
      | Triage                      | ALERT_STATUS        |
      | Under Investigation         | ALERT_STATUS        |
    When I select value: "<status>" from dropdown list: "ALERT_STATUS"
    And I click second search button on SLA Dashboard Page
    And I click on tab with label: "Alerts Dashboard"
    Then I see only alerts with status: "<status>" on Dashboards Page
    And I logout from application

    Examples:
      | status |
      | New    |

  @DNBPLATMIG-4451_2
  Scenario Outline: [AC S12] Inactive - particular statuses
    Then I see following values in dropdown field
      | VALUE    | DROPDOWN FIELD NAME |
      | Inactive | ACTIVE_FLAG         |
    When I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Blocked                   | ALERT_STATUS        |
      | Blocked - Not Reported    | ALERT_STATUS        |
      | Closed                    | ALERT_STATUS        |
      | Closed - Accepted         | ALERT_STATUS        |
      | Closed - Rejected         | ALERT_STATUS        |
      | Closed by System          | ALERT_STATUS        |
      | Confirmed                 | ALERT_STATUS        |
      | Disproved                 | ALERT_STATUS        |
      | Linked - Reported         | ALERT_STATUS        |
      | Linked - Reported/Closed  | ALERT_STATUS        |
      | Linked Closed             | ALERT_STATUS        |
      | Linked Confirmed          | ALERT_STATUS        |
      | Linked-Reported to Altinn | ALERT_STATUS        |
      | Raw                       | ALERT_STATUS        |
      | Released                  | ALERT_STATUS        |
      | Released By System        | ALERT_STATUS        |
      | Unlinked                  | ALERT_STATUS        |
    When I select value: "<status>" from dropdown list: "ALERT_STATUS"
    And I click second search button on SLA Dashboard Page
    And I click on tab with label: "Alerts Dashboard"
    Then I see value: "No Data Returned" in field: "prepended"
    And I logout from application

    Examples:
      | status                    |
      | Raw                       |
      | Released                  |
      | Linked-Reported to Altinn |
      | Confirmed                 |
      | Closed                    |
      | Blocked - Not Reported    |