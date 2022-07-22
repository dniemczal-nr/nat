@Test13
@Wlm
@WlmAlerts
@05_WlmReferAlertFromNewStatus

Feature: [BEAST Training] Refer Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: [TESTAUTOAI-605] [BEAST Training] Refer Action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select values: "New" from multi-choice list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Refer"
    And I enter value: "wlm supervisor" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    Then I see warning containing message: "CFG-20009 - Workflow action completed."
    Examples:
      | user  |
      | admin |

