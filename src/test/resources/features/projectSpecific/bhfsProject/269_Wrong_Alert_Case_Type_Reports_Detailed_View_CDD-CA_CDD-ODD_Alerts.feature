#mvn clean verify -Dcucumber.filter.tags="@PRO_269_Wrong_Alert_Case_Type_Reports_Detailed_View_CDD-CA_CDD-ODD_Alerts" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_269_Wrong_Alert_Case_Type_Reports_Detailed_View_CDD-CA_CDD-ODD_Alerts
@BHFSGEP-6877
@screenshot

Feature: Project Specific - 269 - Wrong Alert/Case Type in Reports Detailed View for CDD-CA and CDD-ODD Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Wrong Alert/Case Type in Reports Detailed View for CDD-CA and CDD-ODD Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I select value: "<channel>" from dropdown list with name: "CHANNEL_ID"
    And I select value: "<data source>" from dropdown list with name: "DATASOURCE_ID"
    And I select value: "<dimension>" from dropdown list with name: "DIMENSION_ID"
    And I select value: "<metric>" from dropdown list with name: "METRIC_ID"
    And I select value: "<graph>" from dropdown list with name: "GRAPH_TYPE"
    And I click element with label: "Plot"
    And I click on link with text: "Detailed View"
    Then I see value: "<alert type>" in cell: "2" in row: "1" in section id: "sys_cc_report_detailed_view_section"

    Examples:
      | user  | channel                   | data source | dimension    | metric          | graph      | alert type |
      | admin | CDD - Customer Acceptance | Alerts      | Alert Source | Count of Alerts | Chart: Bar | AML        |
      | admin | CDD - Customer Acceptance | Cases       | Case Status  | Count of Cases  | Chart: Bar | Fraud      |
      | admin | CDD - ODD                 | Alerts      | Alert Source | Count of Alerts | Chart: Bar | AML        |
      | admin | CDD - ODD                 | Cases       | Case Status  | Count of Cases  | Chart: Bar | Fraud      |
      | admin | AML                       | Cases       | Case Status  | Count of Cases  | Chart: Bar | Fraud      |

  Scenario Outline: Wrong Alert/Case Type in Reports Detailed View for CDD-CA and CDD-ODD Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I select value: "<channel>" from dropdown list with name: "CHANNEL_ID"
    And I select value: "<data source>" from dropdown list with name: "DATASOURCE_ID"
    And I select value: "<dimension>" from dropdown list with name: "DIMENSION_ID"
    And I select value: "<metric>" from dropdown list with name: "METRIC_ID"
    And I select value: "<graph>" from dropdown list with name: "GRAPH_TYPE"
    And I click element with label: "Plot"
    And I click on link with text: "Detailed View"
    Then I see value: "<alert type>" in cell: "3" in row: "1" in section id: "sys_cc_report_detailed_view_section"

    Examples:
      | user  | channel                   | data source | dimension    | metric          | graph      | alert type |
      | admin | AML                       | Alerts      | Alert Source | Count of Alerts | Chart: Bar | AML        |