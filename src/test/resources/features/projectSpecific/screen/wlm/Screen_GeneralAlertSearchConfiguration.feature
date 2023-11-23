@all
@screen
@P3
@ScreenConfiguration
Feature: [WLM][P3][DNBPLATMIG-198] Screen WLM - General alert screen search configuration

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
    And I see column: "Amount" in section: "<sectionWithAlerts>"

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
    And I open section with text: "<sectionToOpen>" if it is not opened
    And I select current date to
    Then I see following values in dropdown field
      | VALUE                        | DROPDOWN FIELD NAME |
      | WLM - Employee               | DOMAIN_ID           |
      | WLM - Filtering Transactions | DOMAIN_ID           |
      | WLM - Sanctions & PEP        | DOMAIN_ID           |
    When I clear step specific jiras
    And I select value: "<value>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    Then I am validating filtering for column with fieldname: "DOMAIN_NAME" and value: "<value>"
    When I logout from application

    Examples:
      | menuOption                           | sectionToMaximise | value                        | sectionToOpen            |
      | Group Work->All Alerts               | Search for Alerts | WLM - Employee               | Supplementary Attributes |
      | Group Work->All Alerts               | Search for Alerts | WLM - Filtering Transactions | Supplementary Attributes |
      | Group Work->All Alerts               | Search for Alerts | WLM - Sanctions & PEP        | Supplementary Attributes |
      | My Work->My Alerts->My Active Alerts | Search My Alerts  | WLM - Employee               | Core Attributes          |
      | My Work->My Alerts->My Active Alerts | Search My Alerts  | WLM - Filtering Transactions | Core Attributes          |
      | My Work->My Alerts->My Active Alerts | Search My Alerts  | WLM - Sanctions & PEP        | Core Attributes          |
