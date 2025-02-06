#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@387_WLMAlertsDashboard
@BHFS-5216
@screenshot

Feature: Project Specific - 387 - WLM Alerts Dashboard

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM Alerts Dashboard
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->WLM Alerts Dashboard"
    Then I assert that the title of the page contains: "WLM Alerts Dashboard"

    Examples:
      | user    |
      | admin   |

  Scenario: Verify Dashboard Elements
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Dashboards->WLM Alerts Dashboard"
    Then I assert that the title of the page contains: "WLM Alerts Dashboard"
    When I select today date for field: "WW_CREATION_TIMESTAMP_FROM"
    And I click element by text: "Search"
    And I wait for end of the processing
    Then I see text: "Count of Alerts" in: ""
    And I see text: "Count of Confirmed Alerts" in: ""
    And I see text: "Count of Disproved Alerts" in: ""
    And I see text: "Count of Open Alerts" in: ""
    And I see text: "Count of Closed Alerts" in: ""
    And I see text: "Count of Sanctions Alerts" in: ""
    And I see text: "Count of Matches" in: ""
    And I see text: "Count of True Matches" in: ""
    And I see text: "Count of False Matches" in: ""
    And I see text: "Count of Matches Pending Outcome" in: ""
    And I see text: "Booking Partner Type" in: ""
#    And I see text: "Alerts by Open/Closed Status" in: ""
    And I see text: "Alerts Currently Assigned to an L5 by Open/Closed Status" in: ""
    And I see text: "Matches by Outcome" in: ""
    And I see text: "Confirmed/Disproved Alerts by Month" in: ""
    And I see text: "Alerts by Status" in: ""
    And I see text: "Alert Identifier" in: ""
    And I see text: "Created On" in: ""
    And I see text: "Customer Name" in: ""
    And I see text: "Customer ID" in: ""
    And I see text: "Customer Type" in: ""
    And I see text: "Customer Category" in: ""
    And I see text: "Partner Type" in: ""
    And I see text: "Status" in: ""
    And I see text: "Close Date" in: ""
    And I see text: "Age in Days" in: ""
    And I see text: "Case ID" in: ""
    And I see text: "Assigned to" in: ""
    And I see text: "Detection Check" in: ""
    And I see text: "Outcome" in: ""
    And I click button with label: "Export to CSV"
    And I click button with label: "Reset All"

  Scenario: Verify Graphs and Data Table
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Dashboards->WLM Alerts Dashboard"
    Then I assert that the title of the page contains: "WLM Alerts Dashboard"
    When I select today date for field: "WW_CREATION_TIMESTAMP_FROM"
    And I click element by text: "Search"
    And I wait for end of the processing
    Then I see text: "Booking Partner Type" in: ""
#    And I see text: "Alerts by Open/Closed Status" in: ""
    And I see text: "Alerts Currently Assigned to an L5 by Open/Closed Status" in: ""
    And I see text: "Matches by Outcome" in: ""
    And I see text: "Confirmed/Disproved Alerts by Month" in: ""
    And I see text: "Alerts by Status" in: ""

  Scenario: Verify Filter Functionality
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Dashboards->WLM Alerts Dashboard"
    When I select today date for field: "WW_CREATION_TIMESTAMP_FROM"
    And I select today date for field: "WW_CREATION_TIMESTAMP_TO"
    And I select today date for field: "CLOSED_ON_TIMESTAMP_FROM"
    And I select today date for field: "CLOSED_ON_TIMESTAMP_TO"
#    And I select value: "Confirmed" from dropdown list with name: "ALERT_STATUS"
    And I select value: "Open" from dropdown list with name: "ALERT_OPEN_STATUS"
    And I click element by text: "Search"
    And I wait for end of the processing

  Scenario: Verify Export to CSV Functionality
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Dashboards->WLM Alerts Dashboard"
    When I select today date for field: "WW_CREATION_TIMESTAMP_FROM"
    And I click element by text: "Search"
    And I wait for end of the processing
    When I click button with label: "Export to CSV"

  Scenario: Verify Reset All Functionality
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Dashboards->WLM Alerts Dashboard"
    When I select today date for field: "WW_CREATION_TIMESTAMP_FROM"
    And I click button with label: "Reset All"
    And I click element by text: "Search"
    And I wait for end of the processing