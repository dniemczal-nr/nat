@CRR_CreatingCasesPerf

Feature: [CRR] Creating Cases for CRR Performance 3.16 environment

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @CRR_CreatingCasesPerf_AltInnAccepted
    # Norway OrgUnit customers
  Scenario Outline: Status AltInn Accepted: <totalCases> cases * <casesPerCust> customer
    When I create "<totalCases>" cases with status AltInn Accepted, "<casesPerCust>" cases per customer from database

    Examples:
      | totalCases | casesPerCust |
      | 480        | 1            |
      | 100        | 5            |

  @CRR_CreatingCasesPerf_AltInnAcceptedPostSubmissionData
  Scenario Outline: Status AltInn Accepted + Enter Post Submission Data: <totalCases> cases * <casesPerCust> customer
    When I create "<totalCases>" cases with status AltInn Accepted, Post Submission Data and "<casesPerCust>" cases per customer from database

    Examples:
      | totalCases | casesPerCust |
      | 500        | 1            |
      | 100        | 5            |

    # Non-Norway OrgUnit customers
  @CRR_CreatingCasesPerf_Reported
  Scenario Outline: Status Reported: <totalCases> cases * <casesPerCust> customer
    When I create "<totalCases>" cases with status Reported, "<casesPerCust>" cases per customer from database

    Examples:
      | totalCases | casesPerCust |
     # | 500        | 1            |
      | 90        | 5            |

  @CRR_CreatingCasesPerf_ReportedClosed
  Scenario Outline: Status Reported Closed: <totalCases> cases * <casesPerCust> customer
    When I create "<totalCases>" cases with status Reported Closed, "<casesPerCust>" cases per customer from database

    Examples:
      | totalCases | casesPerCust |
      #Needed: 250 x 1
      | 500        | 1            |
      #Needed: 20 x 5
      | 270        | 5            |