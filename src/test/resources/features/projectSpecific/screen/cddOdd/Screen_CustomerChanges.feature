@all
@screen
@P2
@CDD_ODD_AlertDetails
Feature: [CDD_ODD][P2] Screen CDD ODD - Customer changes

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

    # Requirements changed by DNBPLATMIG-4828
  
    @DNBPLATMIG-1629
    @DNBPLATMIG-1669
    @DNBPLATMIG-1570
    @DNBPLATMIG-1933
    @DNBPLATMIG-1714
    @DNBPLATMIG-1354
  Scenario Outline: [DNBPLATMIG-1629][DNBPLATMIG-1669][DNBPLATMIG-1570][DNBPLATMIG-1933][DNBPLATMIG-1714][DNBPLATMIG-1354] Check functionalities in CDD Risk tab and CDD Risk All Orgs tab - Overrides column visibility
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    Then I see column: "Overrides" in section: "Score Contributions"
    When I click on link with text: "Risk Score Analysis"
    Then I see column: "Overrides" in section: "Risk Pillars scores"
    And I logout from application

    Examples:
      | custID |
      | 999999 |
      
    @DNBPLATMIG-2201
  Scenario Outline: [DNBPLATMIG-2201] Check functionalities in CDD Risk tab and CDD Risk All Orgs tab - validation of SM Config Left and Right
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

  @DNBPLATMIG-1306
    @DNBPLATMIG-3125
    @DNBPLATMIG-1715
    @DNBPLATMIG-2263
    @DNBPLATMIG-1664
    @DNBPLATMIG-2664
    @DNBPLATMIG-1710
    @DNBPLATMIG-1709
    @DNBPLATMIG-1659
    @DNBPLATMIG-1712
    # Requirements changed by DNBPLATMIG-4828
  Scenario Outline: [AC S1][DNBPLATMIG-1306][DNBPLATMIG-3125][DNBPLATMIG-1715] Check Pillar / Overrides risk score
    When I go to Customer with id: "<custID>"
    And I click element with label: "CDD Risk"
    Then I see field with label: "Overrides activated" in section: "Score Contributions"
#    And I see field: "OVERRIDES_ACTIVATED_NUMBER" - already changed required
    When I click column: "Pillar Name" in section: "Score Contributions"
    And I click column: "Pillar Score" in section: "Score Contributions"
    And I click column: "Overrides" in section: "Score Contributions"
    Then I see following values in table in section with following id
      | VALUE        | FIELD NAME              | ROW NUMBER | SECTION ID                                |
      | Geography    | cell_DNB_CDD_PillarName | 1          | DNB_CRRScoreContributionListOvr_listTable |
      | Customer     | cell_DNB_CDD_PillarName | 2          | DNB_CRRScoreContributionListOvr_listTable |
      | Channel      | cell_DNB_CDD_PillarName | 3          | DNB_CRRScoreContributionListOvr_listTable |
      | Product      | cell_DNB_CDD_PillarName | 4          | DNB_CRRScoreContributionListOvr_listTable |
      | Transactions | cell_DNB_CDD_PillarName | 5          | DNB_CRRScoreContributionListOvr_listTable |
      | Other        | cell_DNB_CDD_PillarName | 6          | DNB_CRRScoreContributionListOvr_listTable |
      | Override     | cell_DNB_CDD_PillarName | 7          | DNB_CRRScoreContributionListOvr_listTable |
    And I logout from application

    Examples:
      | custID              |
      | 02096044844_TEST_67 |
