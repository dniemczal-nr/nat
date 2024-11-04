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
    And I click element by id: "sys_cc_current_report_sectionsys_cc_report_plot_button2"
    And I click first link in field id: "sys_cc_report_detailed_view_sectiontab"
    And I see header with name: "Alert Identifier" in field: "cell_field"
    #And I see header with name: "Domain" in field: "cell_field_1434"
    And I logout

    Examples:
      | user  |
      | admin |