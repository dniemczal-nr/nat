@all
@smoke
@P2
@Common_AmlSlaDashboardModifications

Feature: [DNBPLATMIG-5381] AML SLA Dashboard modifications

  Background:
    Given I open environment
    And I log into application by login: "dnb_aml_analyst" and password: "Password1"

  @DNBPLATMIG-5381
  Scenario Outline: Navigation to new Dashboard Pages
    When I select menu option: "<menuItem>" to call screen
    Then I see page with title: "<pageTitle>"
    And I logout from application

    Examples:
      | menuItem                                                                                   | pageTitle                        |
      | Dashboards->Alerts dashboards->SLA Dashboard                                               | Alerts SLA Dashboard             |
      | Dashboards->Alerts dashboards->SLA Dashboards (Inactive)->AML Alerts SLA Dashboard         | AML Alerts SLA Dashboard         |
      | Dashboards->Alerts dashboards->SLA Dashboards (Inactive)->WLM/CDD PEP Alerts SLA Dashboard | WLM/CDD PEP Alerts SLA Dashboard |
