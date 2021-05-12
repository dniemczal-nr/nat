@ignore
@REVIEW_ME

@cdd_odd
@P2
@CDD_ODD_AlertDetails
Feature: [CDD_ODD][P2] CDD_ODD - Alert Details

  Background:
    Given I open environment

#  @DNBPLATMIG-34
#  Scenario: Check all new details in CDD_ODD Alerts
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Home Page" to call screen
#    And I click on tab with label: "ODD Alerts"
#    And I enter text: "SMNO00224010600" in column named: "Customer ID" in section name: "ODD Alerts"
#    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "ODD Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
#    And I see following columns in section
#      | COLUMN NAME   | SECTION NAME      |
#      | Contributions | CDD Score History |
#      | Linked Alert  | CDD Score History |
#    And I search value: "8100" in field "cell_CDD_SMConfigurationId" in section name "CDD Score History" and store row number in ROW_NUMBER
#    And I click popup with hint: "Contributions", in row: "[ROW_NUMBER]" in field "cell_CDD_ContibutionsLink" in section name: "CDD Score History"
#    And I see following values in table in popup section
#      | VALUE | FIELD NAME        | ROW NUMBER |
#      | 8100  | SCENARIO_MODEL_ID | 1          |
#    And I click button with label: "Close" in popup section
#    And I click on link in row: "[ROW_NUMBER]" in field "cell_DNB_CDDScoreHistory_LinkedAlert_Navigation" in section id: "CDD Score History"
#    And I click on tab with label: "Alert Management"
#    And I see value: "CDD20200824003200" in field: "ALERT_IDENTIFIER"
#    And I click on tab with label: "All Alerts"
#    And I see at least: "1" rows in section name: "All Alerts"
#    And I see value: "Under Investigation" in field: "STATUS_RESOURCE_KEY"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page

  @DNBPLATMIG-1285
  Scenario: I check sections: BO Relationships and UID
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I click on tab with label: "ODD Alerts"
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
    And I click popup with hint: "Contributions", in row: "1" in field "cell_CDD_ContibutionsLink" in section name: "CDD Score History"
#    And I see value: "Geography" in field: "cell_DNB_CDD_PillarName" in row: "1" in popup section
#    And I see value: "Product" in field: "cell_DNB_CDD_PillarName" in row: "2" in popup section
#    And I see value: "Channel" in field: "cell_DNB_CDD_PillarName" in row: "3" in popup section
#    And I see value: "Customer" in field: "cell_DNB_CDD_PillarName" in row: "4" in popup section
#    And I see value: "NotInUse" in field: "cell_DNB_CDD_PillarName" in row: "5" in popup section
#    And I see value: "Transactions" in field: "cell_DNB_CDD_PillarName" in row: "6" in popup section
#    And I see value: "Score overrides" in field: "cell_DNB_CDD_PillarName" in row: "7" in popup section
    When I run test for following jira stories: "DNBPLATMIG-1710,DNBPLATMIG-1709,DNBPLATMIG-1659"
    And I see following values in table in popup section
      | VALUE           | FIELD NAME              | ROW NUMBER |
      | Score overrides | cell_DNB_CDD_PillarName | 1          |
      | Geography       | cell_DNB_CDD_PillarName | 2          |
      | Product         | cell_DNB_CDD_PillarName | 3          |
      | Channel         | cell_DNB_CDD_PillarName | 4          |
      | Customer        | cell_DNB_CDD_PillarName | 5          |
      | NotInUse        | cell_DNB_CDD_PillarName | 6          |
      | Transactions    | cell_DNB_CDD_PillarName | 7          |
    And I click button with label: "Close" in popup section
    And I click first link in field id: "cell_DNB_CDDScoreHistory_LinkedAlert_Navigation"
    And I store value in field: "cell_DNB_CDDScoreHistory_LinkedAlert_Navigation"
    And I click on tab with label: "All Alerts"
    And I see at least: "1" rows in section name: "All Alerts"
    And I select menu option: "Logout" to call screen
    Then I am on login page
