#mvn clean verify -Dcucumber.filter.tags="@SNBv8_1937_AddAlertIdentifierColumnToReportBuilderDetailedView" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1620_C1DeliveryDefects
@SNBv8_1937_AddAlertIdentifierColumnToReportBuilderDetailedView

Feature: SNBV8-1937 - Add Alert Identifier column to Report Builder Detailed View

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Add Alert Identifier column to Report Builder Detailed View: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I select value: "Operations WLM" from dropdown list with name: "CHANNEL_ID"
    And I select value: "Alerts" from dropdown list with name: "DATASOURCE_ID"
    And I select value: "Orgunit" from dropdown list with name: "DIMENSION_ID"
    And I select value: "Count of Alerts" from dropdown list with name: "METRIC_ID"
    And I select value: "Chart: Bar" from dropdown list with name: "GRAPH_TYPE"
    And I click button with label: "Plot"
    And I click on tab with label: "Detailed View"
    Then I see column titled "Alert Identifier" in table in section with id "sys_cc_report_detailed_view_section"
    And I logout

    Examples:
      | user  |
      | admin |