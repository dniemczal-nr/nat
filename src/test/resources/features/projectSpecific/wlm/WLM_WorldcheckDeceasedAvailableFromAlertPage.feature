@all
@wlm
@P2
@WLM_WorldcheckDeceasedAvailableFromAlertPage

Feature: [WLM][P2][DNBPLATMIG-5545] WLM - World-Check data field "Deceased" available from alert page

  Background:
    Given I open environment

  @DNBPLATMIG-5545
  Scenario: Validation if value Deceased is present
    When I log into application by login: "admin" and password: "password"
    And I go to Alert with id: "WDR%"
    Then I see value: "Deceased:" in field: "pairLeft captionspan_sys_wlm_field_wp_wc_deceased"
    And I logout from application