@all
@common
@P2
@Common_ChangesWlmSanctionPepAlertsDashboard

  #Hit an SANCTIONS/PEP/SELFPEP alert will be covered in DNBPLATMIG-5447

Feature: [COMMON][P2][DNBPLATMIG-4827] Changes to Dashboard: WLM - Sanctions & PEP MIS Alerts

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4827
  Scenario: Validation if fields Assigned by, Typ-Subtype and Created by are not present
    When I select menu option: "Dashboards->Alerts dashboards->WLM - Sanctions & PEP Alerts Dashboard" to call screen
    Then I do not see value: "Assigned By" in field: "title"
    And I do not see value: "Type/Sub-Type" in field: "title"
    And I do not see value: "Created By" in field: "title"
    And I logout from application