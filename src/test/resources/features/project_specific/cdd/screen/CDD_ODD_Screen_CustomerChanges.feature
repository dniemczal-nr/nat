@all
@screen
@P2
@CDD_ODD_AlertDetails
Feature: [CDD_ODD][P2] CDD_ODD - Customer changes

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-2733
  Scenario: [DNBPLATMIG-2733] New fields in Search for Customers screen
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

    # Requirements changed by DNBPLATMIG-4828

  @DNBPLATMIG-34
    @DNBPLATMIG-1629
    @DNBPLATMIG-1669
    @DNBPLATMIG-1570
    @DNBPLATMIG-1933
    @DNBPLATMIG-1714
    @DNBPLATMIG-1354
  Scenario Outline: [DNBPLATMIG-34][DNBPLATMIG-1629][DNBPLATMIG-1669][DNBPLATMIG-1570][DNBPLATMIG-1933][DNBPLATMIG-1714][DNBPLATMIG-1354] Check functionalities in CDD Risk tab and CDD Risk All Orgs tab - Overrides column visibility
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    Then I see column: "Overrides" in section: "Score Contributions"
    When I click on link with text: "Risk Score Analysis"
    Then I see column: "Overrides" in section: "Risk Pillars scores"
    And I logout from application

    Examples:
      | custID |
      | 999999 |

  @DNBPLATMIG-34
    @DNBPLATMIG-1841
  Scenario Outline: [DNBPLATMIG-34][DNBPLATMIG-1841] Check functionalities in CDD Risk tab and CDD Risk All Orgs tab - validation of <action>
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on link with text: "Risk Score Analysis"
    And I click on link in row: "1" in field "<clickedField>" in section id: "<clickedSection>"
    And I store value in field: "<storedField>" in row: "1" in section id: "<storedSection>"
    Then I see value: "[<storedField>]" in field: "<validatedField>" in section id: "<validatedSection>"
    And I logout from application

    Examples:
      | custID | action               | clickedField                | clickedSection                     | storedField             | storedSection                      | validatedField                               | validatedSection                      |
      | 999999 | Left CDD Risk Score  | cell_CDD_ContibutionsLink_1 | CDD_CDDScoreHistoryLeft_listTable  | cell_CDD_RiskScore_1    | CDD_CDDScoreHistoryLeft_listTable  | pairRight fieldspan_CDD_Score                | DNB_CRR_RiskPillarsScoreListLeft      |
      | 999999 | Left Score Date      | cell_CDD_ContibutionsLink_1 | CDD_CDDScoreHistoryLeft_listTable  | cell_CDD_ScoreTimeStamp | CDD_CDDScoreHistoryLeft_listTable  | pairRight fieldspan_CDD_ScoreTimeStamp_Show  | DNB_CRR_RiskPillarsScoreListLeft      |
      | 999999 | Left Score Date      | cell_CDD_ContibutionsLink_1 | CDD_CDDScoreHistoryLeft_listTable  | cell_CDD_ScoreTimeStamp | CDD_CDDScoreHistoryLeft_listTable  | pairRight fieldspan_CDD_ScoreTimeStamp_Left  | DNB_CRR_PillarOvrAnalysisDetailsLeft  |
      | 999999 | Right Score Date     | cell_CDD_ContibutionsLink_2 | CDD_CDDScoreHistoryRight_listTable | cell_CDD_ScoreTimeStamp | CDD_CDDScoreHistoryRight_listTable | pairRight fieldspan_CDD_ScoreTimeStamp_Show  | DNB_CDD_CDDRiskPillarsScoreListRight  |
      | 999999 | Right Score Date     | cell_CDD_ContibutionsLink_2 | CDD_CDDScoreHistoryRight_listTable | cell_CDD_ScoreTimeStamp | CDD_CDDScoreHistoryRight_listTable | pairRight fieldspan_CDD_ScoreTimeStamp_Right | DNB_CRR_PillarOvrAnalysisDetailsRight |
      | 999999 | Right CDD Risk Score | cell_CDD_ContibutionsLink_2 | CDD_CDDScoreHistoryRight_listTable | cell_CDD_RiskScore_2    | CDD_CDDScoreHistoryRight_listTable | pairRight fieldspan_CDD_Score                | DNB_CRR_RiskPillarsScoreListRight     |

  @DNBPLATMIG-34
    @DNBPLATMIG-2201
  Scenario Outline: [DNBPLATMIG-34][DNBPLATMIG-2201] Check functionalities in CDD Risk tab and CDD Risk All Orgs tab - validation of SM Config Left and Right
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I store value in field: "SCENARIO_MODEL_ID"
    And I click on link with text: "Risk Score Analysis"
    Then I see value: "[SCENARIO_MODEL_ID]" in field: "pairRight fieldspan_CDD_SMConfigId_Show" in section id: "DNB_CRR_RiskPillarsScoreListLeft"
    And I see value: "[SCENARIO_MODEL_ID]" in field: "pairRight fieldspan_CDD_SMConfigId_Show" in section id: "DNB_CRR_RiskPillarsScoreListRight"
    And I see value: "[SCENARIO_MODEL_ID]" in field: "pairRight fieldspan_CDD_SMConfigId_Left" in section id: "DNB_CRR_PillarOvrAnalysisDetailsLeft"
    And I see value: "[SCENARIO_MODEL_ID]" in field: "pairRight fieldspan_CDD_SMConfigId_Right" in section id: "DNB_CRR_PillarOvrAnalysisDetailsRight"
    And I logout from application

    Examples:
      | custID |
      | 999999 |

  @DNBPLATMIG-34
  Scenario Outline: [DNBPLATMIG-34][DNBPLATMIG-1841] Check functionalities in CDD Risk tab and CDD Risk All Orgs tab - validation of Compare <side>
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on link with text: "Risk Score Analysis"
    Then I see following values in table in section with following id
      | VALUE     | FIELD NAME                               | ROW NUMBER | SECTION ID                                   |
      | Override  | cell_DNB_CDD_RiskPillarsScore_PillarName | 1          | DNB_CRR_RiskPillarsScoreList<side>_listTable |
      | Geography | cell_DNB_CDD_RiskPillarsScore_PillarName | 2          | DNB_CRR_RiskPillarsScoreList<side>_listTable |
      | Customer  | cell_DNB_CDD_RiskPillarsScore_PillarName | 3          | DNB_CRR_RiskPillarsScoreList<side>_listTable |
      | Channel   | cell_DNB_CDD_RiskPillarsScore_PillarName | 4          | DNB_CRR_RiskPillarsScoreList<side>_listTable |
      | Product   | cell_DNB_CDD_RiskPillarsScore_PillarName | 5          | DNB_CRR_RiskPillarsScoreList<side>_listTable |

    Examples:
      | custID | side  |
      | 999999 | Left  |
      | 999999 | Right |

  @DNBPLATMIG-34
  Scenario Outline: [DNBPLATMIG-34][DNBPLATMIG-1841] Check functionalities in CDD Risk tab and CDD Risk All Orgs tab - Sorting by Check Name - <side> side
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on link with text: "Risk Score Analysis"
    Then I see following values in table in section with following id
      | VALUE                                                                | FIELD NAME                       | ROW NUMBER | SECTION ID                                       |
      | 0                                                                    | cell_CDD_ContributionScore_1     | 1          | DNB_CDD_PillarOvrAnalysisDetails<side>_listTable |
      | SC001 AML SAR (Customer)                                             | cell_CDD_ContributionCheckName_1 | 1          | DNB_CDD_PillarOvrAnalysisDetails<side>_listTable |
      | Total number of SARs reported for this customer outside of Norway: 0 | cell_CDD_ContributionInfo_1      | 1          | DNB_CDD_PillarOvrAnalysisDetails<side>_listTable |
    When I click on column header with label: "Check Name" in section with id: "DNB_CDD_PillarOvrAnalysisDetails<side>" to sort
    Then I see following values in table in section with following id
      | VALUE                                                                                    | FIELD NAME                       | ROW NUMBER | SECTION ID                                       |
      | 0                                                                                        | cell_CDD_ContributionScore_1     | 1          | DNB_CDD_PillarOvrAnalysisDetails<side>_listTable |
      | SC031 AML SAR Sbanken (Contact Person, Disponent)                                        | cell_CDD_ContributionCheckName_1 | 1          | DNB_CDD_PillarOvrAnalysisDetails<side>_listTable |
      | Any SARs reported by Sbanken for any Cps/Disponents related to this customer: [Y/N]: No. | cell_CDD_ContributionInfo_1      | 1          | DNB_CDD_PillarOvrAnalysisDetails<side>_listTable |
    And I logout from application

    Examples:
      | custID | side  |
      | 999999 | Left  |
      | 999999 | Right |

  @DNBPLATMIG-1306
  @DNBPLATMIG-3125
  Scenario: [AC S1][DNBPLATMIG-1306][DNBPLATMIG-3125] Check Pillar / Overrides risk score
    When I go to Customer with id: "02096044844_TEST_67"
    And I click element with label: "CDD Risk"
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
