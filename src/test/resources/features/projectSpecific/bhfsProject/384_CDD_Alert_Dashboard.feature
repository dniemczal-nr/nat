#mvn clean verify -Dcucumber.filter.tags="@384_CDDAlertDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@384_CDDAlertDashboard
@BHFS-5510
@screenshot

Feature: Project Specific - 384 - CDD Alert Dashboard

  Background:
    Given I open NetReveal Environment

  Scenario Outline: View CDD Alert Dashboard
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->CDD Alerts Dashboard"
    Then I assert that the title of the page contains: "CDD Alerts Dashboard"
    And I see text: "Created Between" in: ""
    And I see text: "Closed Between" in: ""
    And I see text: "Open/Closed Status" in: ""
    When I click element by text: "Clear"
    And I select today date for field: "WW_CREATION_TIMESTAMP_FROM"
    And I click element by text: "Search"
    And I wait for end of the processing
    Then I see text: "Count of Alerts" in: ""
    And I see text: "Open Alerts" in: ""
    And I see text: "Closed Alerts" in: ""
    And I see text: "Open/Closed Status" in: ""
    And I see text: "Alerts by Sub-type" in: ""
    And I see text: "Alerts by Status" in: ""
    And I see text: "Alerts by Close Reasons" in: ""

    Examples:
      | user  |
      | admin |

  Scenario Outline: View CDD Alert Dashboard Filter All Dropdown Functionality
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->CDD Alerts Dashboard"
    Then I assert that the title of the page contains: "CDD Alerts Dashboard"
    When I select value: "Closed" from dropdown list with name: "WW_STATUS_ACTIVE_FLAG"
    And I select value: "Open" from dropdown list with name: "WW_STATUS_ACTIVE_FLAG"
    And I select today date for field: "WW_CREATION_TIMESTAMP_FROM"
    And I click element by text: "Search"
    And I wait for end of the processing

    Examples:
      | user    |
      | admin   |


  Scenario Outline: View CDD Alert Dashboard Filter Closed Functionality
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->CDD Alerts Dashboard"
    Then I assert that the title of the page contains: "CDD Alerts Dashboard"
    When I select value: "Closed" from dropdown list with name: "WW_STATUS_ACTIVE_FLAG"
    And I select today date for field: "WW_CREATION_TIMESTAMP_FROM"
    And I click element by text: "Search"
    And I wait for end of the processing
    Then I see text: "0" in: ""

    Examples:
      | user    |
      | admin   |