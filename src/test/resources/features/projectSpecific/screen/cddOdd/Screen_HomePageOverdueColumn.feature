@all
@screen
@P2
@Screen_HomePageOverdue

Feature: [EIM SCREENS] Home page – Add column overdue as an option

  Background:
    Given I open environment

  @DNBPLATMIG-5948
  Scenario: Overdue column check in GUI
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I add column "Overdue" to Table
    Then I see column: "Overdue" in section: "CDD Alerts"
    When I click on tab with label: "WLM Batch Alerts"
    And I add column "Overdue" to Table
    Then I see column: "Overdue" in section: "WLM Batch Alerts"
    When I click on tab with label: "WLM Alerts CDD/ODD"
    And I add column "Overdue" to Table
    Then I see column: "Overdue" in section: "WLM Alerts CDD/ODD"