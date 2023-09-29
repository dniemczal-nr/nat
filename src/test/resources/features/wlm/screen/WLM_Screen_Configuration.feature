@all
@screen
@P3
@ScreenConfiguration
Feature: [WLM][P3][DNBPLATMIG-198] General alert screen search configuration

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-198
  Scenario Outline: Test for list of the configured columns for the Search Result section in <menuOption>
    When I select menu option: "<menuOption>" to call screen
    And I select View with name: "Watch List Manager"
    And I maximise section: "<sectionToMaximise>"
    And I enter value: "W%" to text field: "ALERT_IDENTIFIER"
    Then I see column: "Currency" in section: "<sectionWithAlerts>"
    And I see column: "Amount" in section: "Matching WLM Alerts"

    Examples:
      | menuOption                           | sectionToMaximise     | sectionWithAlerts   |
      | Group Work->All Alerts               | Search for WLM Alerts | Matching WLM Alerts |
      | My Work->My Alerts->My Active Alerts | Search My WLM Alerts  | My WLM Alerts       |

  @DNBPLATMIG-2900
    @DNBPLATMIG-2906
  Scenario Outline: Not able to search alert by type sub type as WLM <menuOption> in Generic View
    When I select menu option: "<menuOption>" to call screen
    And I select View with name: "Generic"
    And I maximise section: "<sectionToMaximise>"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select current date to
    And I run test for following jira stories: "DNBPLATMIG-2906"
    Then I see following values in dropdown field
      | VALUE                        | DROPDOWN FIELD NAME |
      | WLM - Employee               | DOMAIN_ID           |
      | WLM - Filtering Transactions | DOMAIN_ID           |
      | WLM - Sanctions & PEP        | DOMAIN_ID           |
    When I clear step specific jiras
    And I select value: "<value>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    Then I see value: "<value>" in field: "DOMAIN_NAME" in row: "1" in section: "<sectionWithAlerts>"
    When I logout from application

    Examples:
      | menuOption                           | sectionToMaximise | value                        | sectionWithAlerts   |
      | Group Work->All Alerts               | Search for Alerts | WLM - Employee               | Matching WLM Alerts |
      | Group Work->All Alerts               | Search for Alerts | WLM - Filtering Transactions | Matching WLM Alerts |
      | Group Work->All Alerts               | Search for Alerts | WLM - Sanctions & PEP        | Matching WLM Alerts |
      | My Work->My Alerts->My Active Alerts | Search My Alerts  | WLM - Employee               | My WLM Alerts       |
      | My Work->My Alerts->My Active Alerts | Search My Alerts  | WLM - Filtering Transactions | My WLM Alerts       |
      | My Work->My Alerts->My Active Alerts | Search My Alerts  | WLM - Sanctions & PEP        | My WLM Alerts       |
