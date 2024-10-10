#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@389_PartnerPEPDashboard
@BHFS-5211
@screenshot

Feature: Project Specific - 389 - Partner PEP Dashboard

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Partner PEP Dashboard
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Partner PEP Dashboard"
    Then I assert that the title of the page contains: "Partner PEP Dashboard"

    Examples:
      | user    |
      | admin   |

  Scenario: Verify Dashboard Elements
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Dashboards->Partner PEP Dashboard"
    Then I assert that the title of the page contains: "Partner PEP Dashboard"
    When I select today date for field: "WW_CREATION_TIMESTAMP_FROM"
    And I click element by text: "Search"
    And I wait for end of the processing
    And I see text: "Count of Matches" in: ""
    And I see text: "Count of PEPs" in: ""
    And I see text: "Matches by Outcome" in: ""
    And I see text: "Match Outcomes by Month" in: ""
    And I see text: "Matches by PEP Country of Residence" in: ""
    And I see text: "Alert Identifier" in: ""
    And I see text: "Customer Name" in: ""
    And I see text: "Customer ID" in: ""
    And I see text: "Customer Type" in: ""
    And I see text: "Customer Category" in: ""
    And I see text: "Partner Type" in: ""
    And I see text: "Risk score" in: ""
    And I see text: "Country of Residence" in: ""
    And I see text: "Company Name" in: ""
    And I click button with label: "Export to CSV"
    And I click button with label: "Reset All"

#  Scenario: Verify Graphs and Data Table
#    Given I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "Dashboards->Partner PEP Dashboard"
#    Then I assert that the title of the page contains: "Partner PEP Dashboard"
#    And I see a pie chart with title: "Matches by Outcome"
#    And I see a series bar graph with title: "Match Outcomes by Month"
#    And I see a bar graph with title: "Matches by PEP Country of Residence"
#    And I see a data table with columns:
#      | Alert Identifier  |
#      | Customer Name     |
#      | Customer ID       |
#      | Customer Type     |
#      | Customer Category |
#      | Partner Type      |
#      | Risk score        |
#      | Country of Residence |
#      | Company Name      |

  Scenario: Verify Filter Functionality
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Dashboards->Partner PEP Dashboard"
    When I select today date for field: "WW_CREATION_TIMESTAMP_FROM"
    And I select today date for field: "WW_CREATION_TIMESTAMP_TO"
    And I select today date for field: "CLOSED_ON_TIMESTAMP_FROM"
    And I select today date for field: "CLOSED_ON_TIMESTAMP_TO"
    And I click element by text: "Search"
    And I wait for end of the processing
#    Then I see filtered results in the data table

  Scenario: Verify Export to CSV Functionality
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Dashboards->Partner PEP Dashboard"
    When I select today date for field: "WW_CREATION_TIMESTAMP_FROM"
    And I click element by text: "Search"
    And I wait for end of the processing
    And I click button with label: "Export to CSV"
#    Then I verify that the CSV file is downloaded

  Scenario: Verify Reset All Functionality
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Dashboards->Partner PEP Dashboard"
    When I click button with label: "Reset All"
#    Then I verify that all filters are reset