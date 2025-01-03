#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_CommandAndControl" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_CommandAndControl
  # Epic
@MBV9-118
  # Zephyr test
@MBV9-1488

Feature: Checking Command&Control functionality

  # not ready

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create case for NCA Disclosures and linking customer
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Command and Control->Report Builder"
    And I select value: "<channel>" from dropdown list with name: "CHANNEL_ID"
    And I select value: "<dataSource>" from dropdown list with name: "DATASOURCE_ID"
    And I select first value from dropdown list with name: "DIMENSION_ID"
    And I select first value from dropdown list with name: "METRIC_ID"
    And I select first value from dropdown list with name: "GRAPH_TYPE"
    And I click button with label: "Plot"
    And I click on tab with label: "Detailed View"

    Examples:
      | user  | channel | dataSource |
      | admin | AML     | Cases      |