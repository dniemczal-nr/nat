#mvn clean verify -Dcucumber.filter.tags="@04_WlmReferAlertFromNewStatus" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmAlerts
@WlmSanAndPep
@WlmSanAndPepAlerts
@04_WlmReferAlertFromNewStatus

Feature: WLM - S&P - 004 - Alert - Refer Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user can Refer an Alert to another user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Date From       | 01/01/2000      |
      | Active/Inactive | Active          |
      | Status          | New             |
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