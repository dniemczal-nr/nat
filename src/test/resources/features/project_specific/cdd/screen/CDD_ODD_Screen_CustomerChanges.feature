@all
@cdd_odd
@P2
@CDD_ODD_AlertDetails
Feature: [CDD_ODD][P2] CDD_ODD - Customer changes

  Background:
    Given I open environment

  @DNBPLATMIG-2733
  Scenario: New fields in Search for Customers screen
    When I log into application by login: "admin" and password: "password"
    When I run test for following jira stories: "DNBPLATMIG-1627"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    When I run test for following jira stories: "DNBPLATMIG-2733"
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Contact Person" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click button with label: "Search"
#    And I see value: "Contact Person" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "Matching Customers"
    And I select value: "Third Party" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click button with label: "Search"
#    And I see value: "Third Party" in field: " CUSTOMER_CATEGORY" in row: "1" in section: "Matching Customers"
    And I clear step specific jiras
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "CUSTOMER_NAME"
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
    And I wait for end of the processing
    And I see column: "Organization Unit" in section: "Matching Customers"
    And I wait for end of the processing
    Then I see value: "Norway Eiendom" in field: " ORGUNIT_CODE" in row: "1" in section name: "Matching Customers"
    And I logout from application

  @DNBPLATMIG-34
  Scenario: Check functionalities in CDD Risk tab and CDD Risk All Orgs tab
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "999999"
    When I run test for following jira stories: "DNBPLATMIG-1629,DNBPLATMIG-1669"
    And I click on tab with label: "CDD Risk"
    And I store value in field: "SCENARIO_MODEL_ID"
    When I run test for following jira stories: "DNBPLATMIG-1570,DNBPLATMIG-1933,DNBPLATMIG-1714,DNBPLATMIG-1354"
    And I see column: "Overrides" in section: "Score Contributions"
    And I click on link with text: "Risk Score Analysis"
    And I see column: "Overrides" in section: "Risk Pillars scores"
#    Left CDD Risk Score
    When I run test for following jira stories: "DNBPLATMIG-1841"
    And I store value in field: "cell_CDD_RiskScore_1" in row: "1" in section id: "CDD_CDDScoreHistoryLeft_listTable"
    And I see value: "[cell_CDD_RiskScore_1]" in field: "SCORE" in section id: "DNB_CDD_CDDRiskPillarsScoreListLeft"
    And I see value: "CDD Risk Score:" in field: "DNB_CDD_CDDRiskPillarsScoreListLeft__CDD_Score"
    When I run test for following jira stories: "DNBPLATMIG-2201"
#    SM Config Left and Right
    And I see value: "[SCENARIO_MODEL_ID]" in field: "SCENARIO_MODEL_ID" in section id: "DNB_CDD_CDDRiskPillarsScoreListLeft"
    And I see value: "[SCENARIO_MODEL_ID]" in field: "SCENARIO_MODEL_ID" in section id: "DNB_CDD_CDDRiskPillarsScoreListRight"
    And I see value: "[SCENARIO_MODEL_ID]" in field: "SCENARIO_MODEL_ID" in section id: "sectionContent-section3843"
    And I see value: "[SCENARIO_MODEL_ID]" in field: "SCENARIO_MODEL_ID" in section id: "sectionContent-section3844"
#    Left Score Date
    And I store value in field: "cell_CDD_ScoreTimeStamp" in row: "1" in section id: "CDD_CDDScoreHistoryLeft_listTable"
    And I click on link in row: "1" in field "cell_CDD_ContibutionsLink_1" in section id: "CDD_CDDScoreHistoryLeft_listTable"
    And I see value: "[cell_CDD_ScoreTimeStamp]" in field: "SCORE_TIMESTAMP" in section id: "DNB_CDD_CDDRiskPillarsScoreListLeft"
    And I see value: "[cell_CDD_ScoreTimeStamp]" in field: "SCORE_TIMESTAMP" in section id: "sectionContent-section3843"
    And I see value: "CDD Risk Score:" in field: "DNB_CDD_CDDRiskPillarsScoreListLeft"
#    Right Score Date
    And I store value in field: "cell_CDD_ScoreTimeStamp" in row: "1" in section id: "CDD_CDDScoreHistoryRight"
    And I click on link in row: "1" in field "cell_CDD_ContibutionsLink_2" in section id: "CDD_CDDScoreHistoryRight"
    And I see value: "[cell_CDD_ScoreTimeStamp]" in field: "SCORE_TIMESTAMP" in section id: "DNB_CDD_CDDRiskPillarsScoreListRight"
    And I see value: "[cell_CDD_ScoreTimeStamp]" in field: "SCORE_TIMESTAMP" in section id: "sectionContent-section3844"
#    Right CDD Risk Score
    And I store value in field: "cell_CDD_RiskScore_2" in row: "1" in section id: "CDD_CDDScoreHistoryRight"
    And I see value: "[cell_CDD_RiskScore_2]" in field: "SCORE" in section id: "DNB_CDD_CDDRiskPillarsScoreListRight"
#    Compare Left
    And I see following values in table in section with following id
      | VALUE     | FIELD NAME                               | ROW NUMBER | SECTION ID                                    |
      | Override  | cell_DNB_CDD_RiskPillarsScore_PillarName | 1          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
      | Geography | cell_DNB_CDD_RiskPillarsScore_PillarName | 2          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
      | Customer  | cell_DNB_CDD_RiskPillarsScore_PillarName | 3          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
      | Channel   | cell_DNB_CDD_RiskPillarsScore_PillarName | 4          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
      | Product   | cell_DNB_CDD_RiskPillarsScore_PillarName | 5          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
#  Compare Right
    And I see following values in table in section with following id
      | VALUE     | FIELD NAME                               | ROW NUMBER | SECTION ID                                     |
      | Override  | cell_DNB_CDD_RiskPillarsScore_PillarName | 1          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |
      | Geography | cell_DNB_CDD_RiskPillarsScore_PillarName | 2          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |
      | Customer  | cell_DNB_CDD_RiskPillarsScore_PillarName | 3          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |
      | Channel   | cell_DNB_CDD_RiskPillarsScore_PillarName | 4          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |
      | Product   | cell_DNB_CDD_RiskPillarsScore_PillarName | 5          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |
#    Compare Left Initial Pillar Score
    And I see following values in table in section with following id
      | VALUE | FIELD NAME                                           | ROW NUMBER | SECTION ID                                    |
      | 0     | cell_DNB_CDD_RiskPillarsScore_InitialPillarRiskScore | 1          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
      | 0     | cell_DNB_CDD_RiskPillarsScore_InitialPillarRiskScore | 2          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
      | 0     | cell_DNB_CDD_RiskPillarsScore_InitialPillarRiskScore | 3          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
      | 60    | cell_DNB_CDD_RiskPillarsScore_InitialPillarRiskScore | 4          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
      | 0     | cell_DNB_CDD_RiskPillarsScore_InitialPillarRiskScore | 5          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
    #  Compare Right Initial Pillar Score
    And I see following values in table in section with following id
      | VALUE | FIELD NAME                                           | ROW NUMBER | SECTION ID                                     |
      | 0     | cell_DNB_CDD_RiskPillarsScore_InitialPillarRiskScore | 1          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |
      | 0     | cell_DNB_CDD_RiskPillarsScore_InitialPillarRiskScore | 2          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |
      | 0     | cell_DNB_CDD_RiskPillarsScore_InitialPillarRiskScore | 3          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |
      | 60    | cell_DNB_CDD_RiskPillarsScore_InitialPillarRiskScore | 4          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |
      | 0     | cell_DNB_CDD_RiskPillarsScore_InitialPillarRiskScore | 5          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |

    #    Compare Left Weighted Score
    And I see following values in table in section with following id
      | VALUE | FIELD NAME                                  | ROW NUMBER | SECTION ID                                    |
      | 0     | cell_DNB_CDD_RiskPillarsScore_WeightedScore | 1          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
      | 0     | cell_DNB_CDD_RiskPillarsScore_WeightedScore | 2          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
      | 0     | cell_DNB_CDD_RiskPillarsScore_WeightedScore | 3          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
      | 6     | cell_DNB_CDD_RiskPillarsScore_WeightedScore | 4          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
      | 0     | cell_DNB_CDD_RiskPillarsScore_WeightedScore | 5          | DNB_CDD_CDDRiskPillarsScoreListLeft_listTable |
    #  Compare Right Weighted Score
    And I see following values in table in section with following id
      | VALUE | FIELD NAME                                  | ROW NUMBER | SECTION ID                                     |
      | 0     | cell_DNB_CDD_RiskPillarsScore_WeightedScore | 1          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |
      | 0     | cell_DNB_CDD_RiskPillarsScore_WeightedScore | 2          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |
      | 0     | cell_DNB_CDD_RiskPillarsScore_WeightedScore | 3          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |
      | 6     | cell_DNB_CDD_RiskPillarsScore_WeightedScore | 4          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |
      | 0     | cell_DNB_CDD_RiskPillarsScore_WeightedScore | 5          | DNB_CDD_CDDRiskPillarsScoreListRight_listTable |
#    Red background in Risk Pillars scores
#    And I see warning background in row: "1" for field: "DNB_CDD_CDDRiskPillarsScoreListLeftrow0" in section id: "DNB_CDD_CDDRiskPillarsScoreListLeft_listTable"
#    And I see warning background in row: "1" for field: "DNB_CDD_CDDRiskPillarsScoreListRightrow0" in section id: "DNB_CDD_CDDRiskPillarsScoreListRight_listTable"
    And I click on column header with label: "Check Name" in section with id: "DNB_CDD_PillarOvrAnalysisDetailsLeft" to sort
#    Override Left
    And I see following values in table in section with following id
      | VALUE                                                                | FIELD NAME                       | ROW NUMBER | SECTION ID                                     |
      | 0                                                                    | cell_CDD_ContributionScore_1     | 10         | DNB_CDD_PillarOvrAnalysisDetailsLeft_listTable |
      | SC021 AML SAR Branches (Customer)                                    | cell_CDD_ContributionCheckName_1 | 10         | DNB_CDD_PillarOvrAnalysisDetailsLeft_listTable |
      | Total number of SARs reported for this customer outside of Norway: 0 | cell_CDD_ContributionInfo_1      | 10         | DNB_CDD_PillarOvrAnalysisDetailsLeft_listTable |
#    Override Right
    And I see following values in table in section with following id
      | VALUE                                               | FIELD NAME                       | ROW NUMBER | SECTION ID                                      |
      | 0                                                   | cell_CDD_ContributionScore_1     | 1          | DNB_CDD_PillarOvrAnalysisDetailsRight_listTable |
      | SC001 AML SAR (Customer)                            | cell_CDD_ContributionCheckName_1 | 1          | DNB_CDD_PillarOvrAnalysisDetailsRight_listTable |
      | Total number of SARs reported for this customer = 1 | cell_CDD_ContributionInfo_1      | 1          | DNB_CDD_PillarOvrAnalysisDetailsRight_listTable |
#    Red background in Risk Pillars scores
#    And I see warning background in row: "10" for field: "DNB_CDD_PillarOvrAnalysisDetailsLeftrow9" in section id: "DNB_CDD_PillarOvrAnalysisDetailsLeft_listTable"
#    And I see warning background in row: "1" for field: "DNB_CDD_PillarOvrAnalysisDetailsRightrow0" in section id: "DNB_CDD_PillarOvrAnalysisDetailsRight_listTable"
    And I logout from application

  @DNBPLATMIG-1306
  @DNBPLATMIG-3125
  Scenario: [AC S1] Check Pillar / Overrides risk score
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "02096044844_TEST_67"
    And I click element with label: "CDD Risk"
    When I run test for following jira stories: "DNBPLATMIG-2752,DNBPLATMIG-3125"
    And I check override risk level column
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1993"
    And I store numeric value from tab with part of the label: "Score Contributions"
    And I see value: "[Score Contributions]" in text field: "FINAL_RISK_SCORE"
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1715"
    And I see field with label: "Overrides activated" in section: "Score Contributions"
#    And I see field: "OVERRIDES_ACTIVATED_NUMBER" - already changed required
    And I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-2263,DNBPLATMIG-1664,DNBPLATMIG-2664"
    And I click column: "Pillar Name" in section: "Score Contributions"
    And I click column: "Initial Pillar Score" in section: "Score Contributions"
    And I click column: "Initial Pillar Risk Level" in section: "Score Contributions"
    And I click column: "Weighted Score" in section: "Score Contributions"
    And I click column: "Overrides" in section: "Score Contributions"
    When I run test for following jira stories: "DNBPLATMIG-1710,DNBPLATMIG-1709,DNBPLATMIG-1659,DNBPLATMIG-1712"
    And I see following values in table in section with following id
      | VALUE     | FIELD NAME              | ROW NUMBER | SECTION ID                                |
      | Geography | cell_DNB_CDD_PillarName | 1          | DNB_CDDScoreContributionListOvr_listTable |
      | Customer  | cell_DNB_CDD_PillarName | 2          | DNB_CDDScoreContributionListOvr_listTable |
      | Channel   | cell_DNB_CDD_PillarName | 3          | DNB_CDDScoreContributionListOvr_listTable |
      | Product   | cell_DNB_CDD_PillarName | 4          | DNB_CDDScoreContributionListOvr_listTable |
      | Override  | cell_DNB_CDD_PillarName | 5          | DNB_CDDScoreContributionListOvr_listTable |
    And I click on tab with part of label: "Geography"
    And I store value in field: "cell_DNB_CDD_InitialPillarScore" in row: "1" in section id: "DNB_CDDScoreContributionListOvr_listTable"
    And I see value: "[cell_DNB_CDD_InitialPillarScore]" in field: "SCORE" in section id: "DNB_CDD_PillarGeoDetails"
    And I click on tab with part of label: "Customer"
    And I store value in field: "cell_DNB_CDD_InitialPillarScore" in row: "2" in section id: "DNB_CDDScoreContributionListOvr_listTable"
    And I see value: "[cell_DNB_CDD_InitialPillarScore]" in field: "SCORE" in section id: "DNB_CDD_PillarCusDetails"
    And I click on tab with part of label: "Channel"
    And I store value in field: "cell_DNB_CDD_InitialPillarScore" in row: "3" in section id: "DNB_CDDScoreContributionListOvr_listTable"
    And I see value: "[cell_DNB_CDD_InitialPillarScore]" in field: "SCORE" in section id: "DNB_CDD_PillarChnDetails"
    And I click on tab with part of label: "Product"
    And I store value in field: "cell_DNB_CDD_InitialPillarScore" in row: "4" in section id: "DNB_CDDScoreContributionListOvr_listTable"
    And I see value: "[cell_DNB_CDD_InitialPillarScore]" in field: "SCORE" in section id: "DNB_CDD_PillarPrdDetails"
    And I click on tab with part of label: "Override"
    And I store value in field: "cell_DNB_CDD_InitialPillarScore" in row: "5" in section id: "DNB_CDDScoreContributionListOvr_listTable"
    And I see value: "[cell_DNB_CDD_InitialPillarScore]" in field: "SCORE" in section id: "DNB_CDD_PillarOvrDetails"
    When I run test for following jira stories: "DNBPLATMIG-1673"
    And I click on tab with part of label: "Override"
    And I click column: "Check Name" in section: "Override"
    And I click column: "Score" in section: "Override"
    And I clear step specific jiras
    And I logout from application
    Then I am on login page
