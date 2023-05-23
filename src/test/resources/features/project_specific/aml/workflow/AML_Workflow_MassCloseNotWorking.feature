@all
@common
@aml
@P2
@AML_MassCloseNotWorking

Feature: [AML][P2][DNBPLATMIG-4442] Workflow - Mass Close not working for AML Alerts

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "AML - External" from dropdown list: "DOMAIN_ID"

  @DNBPLATMIG-4442_1
  Scenario: [AC S12] Mass Close not working for AML Alerts - mass closing alerts
    When I select value: "Active" from dropdown list: "ACTIVE_FLAG"
    And I click button with label: "Search"
    And I select "2" checkboxes not for assigned user "admin lastname" from section with name "Matching Alerts"
    And I click arrow icon button with hint: "Mass Close" and choose text link: "AML - Close"
    And I click button with label: "Close" in popup section name: "AML Mass Close"
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

  @DNBPLATMIG-4442_2
  Scenario: [AC S12] Mass Close not working for AML Alerts - validation
    When I select value: "Inactive" from dropdown list: "ACTIVE_FLAG"
    And I enter today's date into the field with name "Alert Closed Between From" from section with name "Search for Alerts"
    And I select value: "Closed" from dropdown list: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    Then I see at least: "2" rows in section name: "Matching Alerts"
    And I logout from application




