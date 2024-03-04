@all
@aml
@P3
@AML_ErrorWhileClickingPopupOnSlaDashboardsPage

Feature: [AML][P3][DNBPLATMIG-5603] AML - AML alert SLA Dashboard : On 'SLA Maintenance' page error message is popping up while click on 'Edit' column Bulb

  Background:
    Given I open environment

  @DNBPLATMIG-5603
  Scenario Outline: Validation if there is no error on SLA Maintenance Page
    When I log into application by login: "<user>" and password: "Password1"
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    # SLA Maintenance hyperlink
    And I click element by id: "DNB_Alerts_SLA_Dashboard_buttonSectionDNB_SLA_Maintenance10_spanicon"
    And I click icon button with hint: "Edit", in row: "1" in field "cell_DNB_SLA_Class_Default_SLA_MatchingCondEdit" in section name: "Default SLA for Alerts"
    Then I see value: "Edit Existing Default SLA Code" in field: "ui-dialog-title" in popup section
    When I click button with label: "Cancel" in popup section
    And I logout from application

    Examples:
      | user            |
      | dnb_aml_analyst |