@all
@cdd_odd
@P2
@CDD_ODD_AlertDetails
Feature: [CDD_ODD][P2] CDD_ODD - Customer changes

  Background:
    Given I open environment

  @DNBPLATMIG-34
  @DNBPLATMIG-2733
  Scenario: New fields in Search for Customers screen
    When I log into application by login: "admin" and password: "password"
    When I run test for following jira stories: "DNBPLATMIG-1627"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    When I run test for following jira stories: "DNBPLATMIG-2733"
    And I select value: "Contact Person" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click button with label: "Search"
    And I see value: "Contact Person" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "Matching Customers"
    And I select value: "Third Party" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click button with label: "Search"
    And I see value: "Third Party" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "Matching Customers"
    And I clear step specific jiras
    And I enter value: "%A%" to text field: "CUSTOMER_NAME"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGUNIT_ID"
    And I run test for following jira stories: "DNBPLATMIG-1739"
    And I see following values in dropdown field
      | VALUE     | DROPDOWN FIELD NAME |
      | High      | RISK_SCORE_NAME     |
      | Increased | RISK_SCORE_NAME     |
      | Low       | RISK_SCORE_NAME     |
      | Standard  | RISK_SCORE_NAME     |
    And I clear step specific jiras
    And I click button with label: "Search"
    And I see column: "Organization Unit" in section: "Matching Customer"
    And I see following values in table
      | VALUE          | FIELD NAME   | ROW NUMBER | SECTION NAME      |
      | Norway Eiendom | ORGUNIT_CODE | 1          | Matching Customer |
    And I click button with label: "Clear"
    And I logout from application

  @DNBPLATMIG-34
  Scenario: Check functionalities in CDD Risk tab and CDD Risk All Orgs tab
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "CDD Alerts"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "CDD Alerts"
    When I run test for following jira stories: "DNBPLATMIG-1629,DNBPLATMIG-1669"
    And I click on tab with label: "CDD Risk"
    And I store value in field: "SCENARIO_MODEL_ID"
    When I run test for following jira stories: "DNBPLATMIG-1710,DNBPLATMIG-1709,DNBPLATMIG-1659,DNBPLATMIG-1712"
    And I see following values in table
      | VALUE        | FIELD NAME              | ROW NUMBER | SECTION NAME        |
      | Override     | cell_DNB_CDD_PillarName | 1          | Score Contributions |
      | Geography    | cell_DNB_CDD_PillarName | 2          | Score Contributions |
      | Customer     | cell_DNB_CDD_PillarName | 3          | Score Contributions |
      | Channel      | cell_DNB_CDD_PillarName | 4          | Score Contributions |
      | Product      | cell_DNB_CDD_PillarName | 5          | Score Contributions |
      | Transactions | cell_DNB_CDD_PillarName | 6          | Score Contributions |
      | Other        | cell_DNB_CDD_PillarName | 7          | Score Contributions |
    When I run test for following jira stories: "DNBPLATMIG-1570,DNBPLATMIG-1933,DNBPLATMIG-1714,DNBPLATMIG-1354"
    And I see column: "Overrides" in section: "Score Contributions"
    And I click on link with text: "Risk Score Analysis"
    And I see column: "Overrides" in section: "Risk Pillars scores"
#    Left Side
    When I run test for following jira stories: "DNBPLATMIG-1841"
    And I see value: "CDD Risk Score:" in field: "DNB_CDD_CDDRiskPillarsScoreListLeft__CDD_Score"
    When I run test for following jira stories: "DNBPLATMIG-2201"
    And I see value: "[SCENARIO_MODEL_ID]" in field: "SCENARIO_MODEL_ID" in section id: "DNB_CDD_CDDRiskPillarsScoreListLefttab"
    And I see value: "[SCENARIO_MODEL_ID]" in field: "SCENARIO_MODEL_ID" in section id: "DNB_CDD_CDDRiskPillarsScoreListRighttab"
    And I store value in field: "SCORE_TIMESTAMP" in row: "1" in section id: "CDD_CDDScoreHistoryLefttab"
    And I see value: "[SCORE_TIMESTAMP]" in field: "SCORE_TIMESTAMP" in section id: "DNB_CDD_CDDRiskPillarsScoreListLefttab"
    And I store value in field: "SCORE_TIMESTAMP" in row: "1" in section id: "CDD_CDDScoreHistoryRighttab"
    And I see value: "[SCORE_TIMESTAMP]" in field: "SCORE_TIMESTAMP" in section id: "DNB_CDD_CDDRiskPillarsScoreListRighttab"
    And I store value in field: "cell_CDD_RiskScore_1" in row: "1" in section id: "CDD_CDDScoreHistoryLefttab"
    And I see value: "[cell_CDD_RiskScore_1]" in field: "SCORE" in section id: "DNB_CDD_CDDRiskPillarsScoreListLefttab"
    And I store value in field: "cell_CDD_RiskScore_1" in row: "1" in section id: "CDD_CDDScoreHistoryRighttab"
    And I see value: "[cell_CDD_RiskScore_1]" in field: "SCORE" in section id: "DNB_CDD_CDDRiskPillarsScoreListRighttab"
    When I run test for following jira stories: "DNBPLATMIG-1717"
    And I see section with name: "Override"
    And I click on link in row: "1" in field "cell_CDD_ContibutionsLink_1" in section id: "CDD_CDDScoreHistoryLefttab"
    And I store value in field: "cell_CDD_ScoreTimeStamp" in row: "1" in section id: "CDD_CDDScoreHistoryLefttab"
    And I see value: "[cell_CDD_ScoreTimeStamp]" in field: "SCORE_TIMESTAMP" in section id: "DNB_CDD_CDDRiskPillarsScoreListLefttab"
    And I store value in field: "cell_CDD_RiskScore_1" in row: "1" in section id: "CDD_CDDScoreHistoryLefttab"
    And I search value: "Final Score" in field "cell_DNB_CDD_RiskPillarsScore_PillarName" in section id "DNB_CDD_CDDRiskPillarsScoreListLefttab" and store row number in ROW_NUMBER
    And I see value: "[cell_CDD_RiskScore_1]" in field: "SCORE" in section id: "DNB_CDD_CDDRiskPillarsScoreListLefttab"
    And I see value: "[cell_CDD_RiskScore_1]" in field: "cell_DNB_CDD_RiskPillarsScore_WeightedScore" in section id: "DNB_CDD_CDDRiskPillarsScoreListLefttab"
#Right Side
    And I see value: "CDD Risk Score:" in field: "DNB_CDD_CDDRiskPillarsScoreListRight__CDD_Score"
    And I click on link in row: "3" in field "cell_CDD_ContibutionsLink_1" in section id: "CDD_CDDScoreHistoryRighttab"
    And I store value in field: "cell_CDD_ScoreTimeStamp" in row: "3" in section id: "CDD_CDDScoreHistoryRighttab"
    And I see value: "[cell_CDD_ScoreTimeStamp]" in field: "SCORE_TIMESTAMP" in section id: "DNB_CDD_CDDRiskPillarsScoreListRighttab"
    And I store value in field: "cell_CDD_RiskScore_2" in row: "3" in section id: "CDD_CDDScoreHistoryRighttab"
    And I search value: "Final Score" in field "cell_DNB_CDD_RiskPillarsScore_PillarName" in section id "DNB_CDD_CDDRiskPillarsScoreListRighttab" and store row number in ROW_NUMBER
    And I see value: "[cell_CDD_RiskScore_2]" in field: "SCORE" in section id: "DNB_CDD_CDDRiskPillarsScoreListRighttab"
    And I see value: "[cell_CDD_RiskScore_2]" in field: "cell_DNB_CDD_RiskPillarsScore_WeightedScore" in section id: "DNB_CDD_CDDRiskPillarsScoreListRighttab"
    And I logout from application

  @DNBPLATMIG-1306
  Scenario: Check Pillar / Overrides risk score
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "CDD Alerts"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "CDD Alerts"
    And I click on tab with label: "CDD Risk"
    When I run test for following jira stories: "DNBPLATMIG-2752"
    And I check override risk level column
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1993"
    And I store numeric value from tab with part of the label: "Score Contributions"
    And I see value: "[Score Contributions]" in text field: "FINAL_RISK_SCORE"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1715"
    And I see field: "OVERRIDES_ACTIVATED_NUMBER"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-2263,DNBPLATMIG-1664,DNBPLATMIG-2664"
    And I click column: "Pillar Name" in section: "Score Contributions"
    And I click column: "Initial Pillar Score" in section: "Score Contributions"
    And I click column: "Initial Pillar Risk Level" in section: "Score Contributions"
    And I click column: "Weighted Score" in section: "Score Contributions"
    And I click column: "Overrides" in section: "Score Contributions"
    And I store value in field: "Geography"
    And I store value in field: "Customer"
    And I store value in field: "Channel"
    And I store value in field: "Product"
    And I store value in field: "Override"
    And I click on tab with part of label: "Geography"
    And I see value: "[Geography]" in field: "SCORE"
    And I click on tab with part of label: "Customer"
    And I see value: "[Customer]" in field: "SCORE"
    And I click on tab with part of label: "Channel"
    And I see value: "[Channel]" in field: "SCORE"
    And I click on tab with part of label: "Product"
    And I see value: "[Product]" in field: "SCORE"
    And I click on tab with part of label: "Override"
    And I see value: "[Override]" in field: "SCORE"
    When I run test for following jira stories: "DNBPLATMIG-1305"
    And I click on link with text: "Risk Score Analysis"
    #    And I see tab with id: "DNB_CDD_PillarGeoAnalysisDetailsLefttab" and label: "Geography (X)"
    #    And I see tab with id: "DNB_CDD_PillarGeoAnalysisDetailsRighttab" and label: "Geography (X)"
    And I see tab with id: "DNB_CDD_PillarChnAnalysisDetailsLefttab" and label: "Channel (X)"
    #    And I see tab with id: "DNB_CDD_PillarChnAnalysisDetailsRighttab" and label: "Channel (X)"
    And I click button with label: "SWITCH_VIEW_TO"
    #    And I see tab with id: "DNB_CDD_PillarGeoDetailstab" and label: "Geography (X)"
    And I see tab with id: "DNB_CDD_PillarChnDetailstab" and label: "Channel (X)"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1673"
    And I do not see any element with image alt: "Descending" in tab with class: "cell_CDD_ContributionInfo_1" in section: "Other"
    And I clear step specific jiras
    And I logout from application
    Then I am on login page
