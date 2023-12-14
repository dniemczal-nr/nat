@all
@screen
@P2
@Screen_IncorrectFieldNamingCddRiskTabRiskScoreAnalysis
Feature: [CDD_ODD][P2][DNBPLATMIG-1841] Screen CDD ODD - Incorrect field naming for Customer Pillar in CDD Risk Tab & Risk Score Analysis view

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-1841
  Scenario Outline: Validation of <action>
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
      | 999999 | Right Score Date     | cell_CDD_ContibutionsLink_2 | CDD_CDDScoreHistoryRight_listTable | cell_CDD_ScoreTimeStamp | CDD_CDDScoreHistoryRight_listTable | pairRight fieldspan_CDD_ScoreTimeStamp_Show  | DNB_CRR_RiskPillarsScoreListRight     |
      | 999999 | Right Score Date     | cell_CDD_ContibutionsLink_2 | CDD_CDDScoreHistoryRight_listTable | cell_CDD_ScoreTimeStamp | CDD_CDDScoreHistoryRight_listTable | pairRight fieldspan_CDD_ScoreTimeStamp_Right | DNB_CRR_PillarOvrAnalysisDetailsRight |
      | 999999 | Right CDD Risk Score | cell_CDD_ContibutionsLink_2 | CDD_CDDScoreHistoryRight_listTable | cell_CDD_RiskScore_2    | CDD_CDDScoreHistoryRight_listTable | pairRight fieldspan_CDD_Score                | DNB_CRR_RiskPillarsScoreListRight     |

  @DNBPLATMIG-1841
  Scenario Outline: Validation of Compare <side>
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

  @DNBPLATMIG-1841
  Scenario Outline: Sorting by Check Name - <side> side
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on link with text: "Risk Score Analysis"
    # First sorting to reset triggering scenario
    And I click on column header with label: "Check Name" in section with id: "DNB_CRR_PillarOvrAnalysisDetails<side>_listTable" to sort
    And I store value in field: "cell_CDD_ContributionCheckName_1" in row: "1" in section id: "DNB_CRR_PillarOvrAnalysisDetails<side>_listTable"
    And I click on column header with label: "Check Name" in section with id: "DNB_CRR_PillarOvrAnalysisDetails<side>_listTable" to sort
    Then I see value: "[cell_CDD_ContributionCheckName_1]" in field: "cell_CDD_ContributionCheckName_1" in row: "20" in section id: "DNB_CRR_PillarOvrAnalysisDetails<side>_listTable"
    And I logout from application

    Examples:
      | custID | side  |
      | 999999 | Left  |
      | 999999 | Right |

  @DNBPLATMIG-1841
  Scenario Outline: Validating visibility of CDD Risk Pillar Score field on CDD Risk tab
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with label: "Override "
    Then I see value: "CDD Risk Pillar Score:" in field: "pairLeft captionspan_DNB_CDD_PillarScore"
    When I click on tab with label: "Geography "
    Then I see value: "CDD Risk Pillar Score:" in field: "pairLeft captionspan_DNB_CDD_PillarScore"
    When I click on tab with label: "Customer (X)"
    Then I see value: "CDD Risk Pillar Score:" in field: "pairLeft captionspan_DNB_CDD_PillarScore"
    When I click on tab with label: "Channel (X)"
    Then I see value: "CDD Risk Pillar Score:" in field: "pairLeft captionspan_DNB_CDD_PillarScore"
    When I click on tab with label: "Product "
    Then I see value: "CDD Risk Pillar Score:" in field: "pairLeft captionspan_DNB_CDD_PillarScore"
    When I click on tab with label: "Transactions "
    Then I see value: "CDD Risk Pillar Score:" in field: "pairLeft captionspan_DNB_CDD_PillarScore"
    When I click on tab with label: "Other (X)"
    Then I see value: "CDD Risk Pillar Score:" in field: "pairLeft captionspan_DNB_CDD_PillarScore"
    And I logout from application


    Examples:
      | custID |
      | 999999 |

  @DNBPLATMIG-1841
  Scenario Outline: Validating visibility of CDD Risk Pillar Score field on CDD Risk tab
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on link with text: "Risk Score Analysis"
    # Override tab
    And I click element by id: "DNB_CRR_PillarOvrAnalysisDetails<side>tab"
    Then I see value: "CDD Risk Pillar Score:" in field: "pairLeft captionspan_DNB_CDD_PillarScore_<side>"
    # Geography tab
    When I click element by id: "DNB_CRR_PillarGeoAnalysisDetails<side>tab"
    Then I see value: "CDD Risk Pillar Score:" in field: "pairLeft captionspan_DNB_CDD_PillarScore_<side>"
    # Customer tab
    When I click element by id: "DNB_CRR_PillarCusAnalysisDetails<side>tab"
    Then I see value: "CDD Risk Pillar Score:" in field: "pairLeft captionspan_DNB_CDD_PillarScore_<side>"
    # Channel tab
    When I click element by id: "DNB_CRR_PillarChnAnalysisDetails<side>tab"
    Then I see value: "CDD Risk Pillar Score:" in field: "pairLeft captionspan_DNB_CDD_PillarScore_<side>"
    # Product tab
    When I click element by id: "DNB_CRR_PillarPrdAnalysisDetails<side>tab"
    Then I see value: "CDD Risk Pillar Score:" in field: "pairLeft captionspan_DNB_CDD_PillarScore_<side>"
    # Transactions tab
    When I click element by id: "DNB_CRR_PillarTrxAnalysisDetails<side>tab"
    Then I see value: "CDD Risk Pillar Score:" in field: "pairLeft captionspan_DNB_CDD_PillarScore_<side>"
    # Other tab
    When I click element by id: "DNB_CRR_PillarNAAnalysisDetails<side>tab"
    Then I see value: "CDD Risk Pillar Score:" in field: "pairLeft captionspan_DNB_CDD_PillarScore_<side>"
    And I logout from application

    Examples:
      | custID | side  |
      | 999999 | Left  |
      | 999999 | Right |
