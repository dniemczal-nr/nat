#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@388_SLAAHTDashboard
@BHFS-5218
@screenshot

Feature: Project Specific - 388 - SLA and AHT Dashboard

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Alert Performance Dashboard Permission
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Alert Performance Dashboard"
    Then I assert that the title of the page contains: "Alert Performance Dashboard"

    Examples:
      | user    |
      | admin   |

  Scenario Outline: Alert Performance Dashboard Elements Check
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Alert Performance Dashboard"
    Then I assert that the title of the page contains: "Alert Performance Dashboard"
    And I see text: "Created Between" in: ""
    And I see text: "Closed Between" in: ""
    And I see text: "Active/Inactive" in: ""
    And I see text: "EDD View Only" in: ""
    When I click element by text: "Clear"
    And I select today date for field: "WW_CREATION_TIMESTAMP_FROM"
    And I click element by text: "Search"
    And I wait for end of the processing
#    Then I see text: "Percentage of Alerts within SLA" in: ""
#    And I see text: "Percentage of Alerts with 'Re-work' Performed" in: ""
#    And I see text: "Average Handling Time by Type/Sub-Type" in: ""

    Examples:
      | user  |
      | admin |

  Scenario Outline: WLM Alerts Dashboard Filter Functionality
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Alert Performance Dashboard"
    And I select today date for field: "WW_CREATION_TIMESTAMP_FROM"
    And I select value: "Active" from dropdown list with name: "WW_STATUS_ACTIVE_FLAG"
    And I click element by text: "Search"
#    And I wait for end of the processing
#    And I click element with title: "Export to PNG"
#    And I click element by text: "Clear"
#    And I select value: "Inactive" from dropdown list with name: "WW_STATUS_ACTIVE_FLAG"
#    And I click element by text: "Search"
#    And I wait for end of the processing

    Examples:
      | user  |
      | admin |


  Scenario Outline: EDD Alerts Dashboard Filter Functionality
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Alert Performance Dashboard"
    And I select today date for field: "WW_CREATION_TIMESTAMP_FROM"
    And I select value: "Active" from dropdown list with name: "WW_STATUS_ACTIVE_FLAG"
    And I click on check box with id: "EDDViewOnly"
    And I click element by text: "Search"
    And I wait for end of the processing

    Examples:
      | user  |
      | admin |