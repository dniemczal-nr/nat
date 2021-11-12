@all
@common
@P2
@Investigator_HomePage
Feature: [CDD][P2] Investigator HomePage

  Background:
    Given I open environment

  @DNBPLATMIG-1694
  Scenario: I check HomePage for Investigators
    When I log into application by login: "aml_invest" and password: "Password1"
    And I see section with name: "Case List"
    And I see value: "Altinn Review" in column: "STATUS_NAME" in row: "1" in section name: "Case List"
    And I enter value: "Altinn Accepted" to filter field: "Status"
    And I do not see any value in column name: "Status" in section: "Case List"
    Then I logout from application

  @DNBPLATMIG-2605
  Scenario: Home page - WLM Alerts CDD/ODD tab - missing data
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "WLM Alerts CDD/ODD"
    And I see following columns in section
      | COLUMN NAME   | SECTION NAME       |
      | Customer ID   | WLM Alerts CDD/ODD |
      | Customer Name | WLM Alerts CDD/ODD |
      | Alert Date    | WLM Alerts CDD/ODD |
      | Input Data    | WLM Alerts CDD/ODD |
    Then I logout from application
