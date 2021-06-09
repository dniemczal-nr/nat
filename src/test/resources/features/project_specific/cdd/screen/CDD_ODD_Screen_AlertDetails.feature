@ignore
@REVIEW_ME

@cdd_odd
@P2
@CDD_ODD_AlertDetails
Feature: [CDD_ODD][P2] CDD_ODD - Alert Details

  Background:
    Given I open environment

  @DNBPLATMIG-1285
  Scenario: I check sections: BO Relationships and UID
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I click on tab with label: "CDD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    And I see section with name: "BO Relationships"
    And I see tab with label: "UID"
    And I click on tab with label: "UID"
    And I see following columns in section
      | COLUMN NAME             | SECTION NAME |
      | UID                     | UID          |
      | Count of matches in UID | UID          |
    Then I logout from application


  @DNBPLATMIG-34
  Scenario: Check all new details in CDD_ODD Alerts
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I click on tab with label: "ODD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    When I run test for following jira stories: "DNBPLATMIG-1657"
    And I see any value in field: "cell_CDD_ScoreTimeStamp" in row: "1" in section: "CDD Score History"
    Then I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1279"
    And I see following columns in section
      | COLUMN NAME   | SECTION NAME      |
      | Contributions | CDD Score History |
      | Linked Alert  | CDD Score History |
    And I store value in field: "cell_CDD_CDDRiskScore" in row: "1" in section name: "CDD Score History"
    And I click on link in row: "1" in field "cell_DNB_CDD_ContibutionsLink" in section name: "CDD Score History"
    Then I see value: "[cell_CDD_CDDRiskScore]" in field: "FINAL_RISK_SCORE"
    When I run test for following jira stories: "DNBPLATMIG-1710,DNBPLATMIG-1709,DNBPLATMIG-1659"
    And I see following values in table
      | VALUE        | FIELD NAME              | ROW NUMBER |
      | Override     | cell_DNB_CDD_PillarName | 1          |
      | Geography    | cell_DNB_CDD_PillarName | 2          |
      | Customer     | cell_DNB_CDD_PillarName | 3          |
      | Channel      | cell_DNB_CDD_PillarName | 4          |
      | Product      | cell_DNB_CDD_PillarName | 5          |
      | Transactions | cell_DNB_CDD_PillarName | 6          |
      | Other        | cell_DNB_CDD_PillarName | 7          |
    And I click first link in field id: "cell_DNB_CDDScoreHistory_LinkedAlert_Navigation"
    And I store value in field: "cell_DNB_CDDScoreHistory_LinkedAlert_Navigation"
    And I click on tab with label: "All Alerts"
    And I see at least: "1" rows in section name: "All Alerts"
    And I select menu option: "Logout" to call screen
    Then I am on login page
