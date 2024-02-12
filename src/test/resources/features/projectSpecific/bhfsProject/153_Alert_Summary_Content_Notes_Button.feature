#mvn clean verify -Dcucumber.filter.tags="@PRO_153_Alert_Summary_Content_Notes_Button"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_153_Alert_Summary_Content_Notes_Button
@BHFSGEP-2886
@screenshot

Feature: Project Specific - 153 - Alert Summary> Content> Notes button is not navigating to the right tab

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Alert Summary> Content> Notes button is not navigating to the right tab
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click on supplementary attributes : "ab-section-divider"
    And I select value: "CDD" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I click on link with text: "Content"
    Then I click on link with text: "Attached Files"
    When I click on link with text: "Alert Details"
    And I click on link with text: "Content"
    Then I click on link with text: "Notes"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I hove over element with title: "Go back to Alert"
    And I hove over element with title: "Content"
    And I hove over element with title: "Attached Files"
    Then I click element with label: "Attached Files"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I hove over element with title: "Go back to Alert"
    And I hove over element with title: "Content"
    And I hove over element with title: "Notes"
    Then I click element with label: "Notes"

    Examples:
      | user  | id |
      | admin | c% |

