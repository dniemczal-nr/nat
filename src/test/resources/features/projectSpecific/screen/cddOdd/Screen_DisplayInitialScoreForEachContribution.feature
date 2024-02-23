@all
@screen
@P1
@CDD_DisplayInitialScoreForEachContribution

Feature: [CDD][P1][DNBPLATMIG-5056] Screen CDD ODD - Display unweighted risk score (Initial Score) for each contribution

  Background:
    Given I open environment

    # msg sent in prerequirements

  @DNBPLATMIG-5056_Prerequirements
    @DNBPLATMIG-1993_Prerequirements
  Scenario Outline: Sending messages
    When I log into application by login: "admin" and password: "password"
    And I send "1" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | fileName                     |
      |  |

  @DNBPLATMIG-5056_1
    @DNBPLATMIG-1993
  Scenario Outline: CDD Risk tab
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click element by id: "<id>"
    Then I see following columns in section
      | COLUMN NAME    | SECTION NAME |
      | Initial Score  | <pillar>     |
      | Weight (%)     | <pillar>     |
      | Weighted Score | <pillar>     |
    And I am validating Weighted Score column

    Examples:
      | custID      | id                                         | pillar       |
      | DNNO5015016 | DNB_CRR_PillarOvrDetailsWithCasesColumntab | Override     |
      | DNNO5015016 | DNB_CRR_PillarGeoDetailstab                | Geography    |
      | DNNO5015016 | DNB_CRR_PillarCusDetailstab                | Customer     |
      | DNNO5015016 | DNB_CRR_PillarChnDetailstab                | Channel      |
      | DNNO5015016 | DNB_CRR_PillarPrdDetailstab                | Product      |
      | DNNO5015016 | DNB_CRR_PillarTrxDetailstab                | Transactions |
      | DNNO5015016 | DNB_CRR_PillarNADetailstab                 | Other        |

  @DNBPLATMIG-5056_2
    @DNBPLATMIG-1993
  Scenario Outline: Alerts tab
    When I log into application by login: "admin" and password: "password"
    And I go to any Alert with type: "CDD - Customer Acceptance" and with main customer name: "<custName>"
    And I click on tab with part of label: "<pillar>"
    Then I see following columns in section
      | COLUMN NAME    | SECTION NAME |
      | Initial Score  | <pillar>     |
      | Weight (%)     | <pillar>     |
      | Weighted Score | <pillar>     |
    And I am validating Weighted Score column

    Examples:
      | custName        | pillar       |
      | Bartek Szymocha | Override     |
      | Bartek Szymocha | Geography    |
      | Bartek Szymocha | Customer (X) |
      | Bartek Szymocha | Channel      |
      | Bartek Szymocha | Product      |
      | Bartek Szymocha | Transactions |
      | Bartek Szymocha | Other        |