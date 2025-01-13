#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_CommandAndControl" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_CommandAndControl
  # Epic
@MBV9-118
  # Zephyr test
@MBV9-1488

Feature: Checking Command&Control functionality

  Scenario Outline: Testing Report Builder screen and csv files
    When I open NetReveal Environment
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I select value: "<channel>" from dropdown list with name: "CHANNEL_ID"
    And I select value: "<dataSource>" from dropdown list with name: "DATASOURCE_ID"
    And I select first value from dropdown list with name: "DIMENSION_ID"
    And I select first value from dropdown list with name: "METRIC_ID"
    And I select first value from dropdown list with name: "GRAPH_TYPE"
    And I click button with label: "Plot"
    And I click on "Detailed View" view tab on Report Builder Page
    Then I assert that column with name "<column>" is populated on Report Builder Page
    When I click button with label: "Export Detailed View"
    Then I assert that file "- Detailed View.csv" is downloaded from Report Builder Page
    When I rename already downloaded Detailed View.csv file to "<channel> - Detailed View.csv"
    Then I assert that file "<channel> - Detailed View.csv" is downloaded from Report Builder Page
    And I assert that downloaded csv file "<channel> - Detailed View.csv" contains column "<column>"
    And I logout

    Examples:
      | user  | channel                   | dataSource | column      |
      | admin | AML                       | Cases      | Category    |
      | admin | CDD - Customer Acceptance | Cases      | Case Reason |
      | admin | WLM                       | Alerts     | Subject Id  |

  @PostTestAction
  Scenario Outline: Removing downloaded files
    When I remove file "<fileName>" from downloads directory

    Examples:
      | fileName                                      |
      | AML - Detailed View.csv                       |
      | CDD - Customer Acceptance - Detailed View.csv |
      | WLM - Detailed View.csv                       |