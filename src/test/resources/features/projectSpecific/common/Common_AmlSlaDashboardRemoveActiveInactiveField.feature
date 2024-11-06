@all
@common
@P2
@Common_AmlSlaDashboardModifications
@Common_AmlSlaDashboardModificationsRemoveActive/InactiveField
@MStag
Feature: [DNBPLATMIG-6282][SLA DASHBOARD] Remove Active/Inactive field from Search criteria for dashboard

  Background:
    Given I open environment

  @DNBPLATMIG-6282
  Scenario: Field visibility validation
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    Then I do not see field: "WW_STATUS_ACTIVE_FLAG"
    And I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Awaiting Information | ALERT_STATUS        |
      | Linked               | ALERT_STATUS        |
      | New                  | ALERT_STATUS        |
      | Recommend To Accept  | ALERT_STATUS        |
      | Recommend To Reject  | ALERT_STATUS        |
      | Triage               | ALERT_STATUS        |
      | Under Investigation  | ALERT_STATUS        |
    When I click button with text: "View: Alerts List"
    And I open section with text: "Alert Attributes" if it is not opened
    Then I do not see field: "WW_STATUS_ACTIVE_FLAG"
    And I see following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | Awaiting Information | ALERT_STATUS        |
      | Linked               | ALERT_STATUS        |
      | New                  | ALERT_STATUS        |
      | Recommend To Accept  | ALERT_STATUS        |
      | Recommend To Reject  | ALERT_STATUS        |
      | Triage               | ALERT_STATUS        |
      | Under Investigation  | ALERT_STATUS        |