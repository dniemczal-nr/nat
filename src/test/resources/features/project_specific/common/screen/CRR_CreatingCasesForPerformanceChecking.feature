@CRR_CreatingCasesPerf

Feature: [CRR] Creating Cases for CRR Performance 3.16 environment

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

    # Norway OrgUnit customers
  Scenario Outline: Status AltInn Accepted: <totalCases> cases * <casesPerCust> customer
    When I create "<totalCases>" cases with status AltInn Accepted, "<casesPerCust>" cases per customer from database

    Examples:
      | totalCases | casesPerCust |
     # | 500        | 1            |
      #| 100        | 5            |
      | 1          | 1            |
      | 1          | 1            |

  Scenario Outline: Status AltInn Accepted + Enter Post Submission Data: <totalCases> cases * <casesPerCust> customer
    When I create "<totalCases>" cases with status AltInn Accepted, Post Submission Data and "<casesPerCust>" cases per customer from database

    Examples:
      | totalCases | casesPerCust |
      | 1          | 1            |
      | 1          | 1            |

    # Non-Norway OrgUnit customers
  Scenario Outline: Status Reported: <totalCases> cases * <casesPerCust> customer
    When I create "<totalCases>" cases with status Reported, "<casesPerCust>" cases per customer from database

    Examples:
      | totalCases | casesPerCust |
      | 1          | 1            |
      | 1          | 1            |

  Scenario Outline: Status Reported Closed: <totalCases> cases * <casesPerCust> customer
    When I create "<totalCases>" cases with status Reported Closed, "<casesPerCust>" cases per customer from database

    Examples:
      | totalCases | casesPerCust |
      | 1          | 1            |
      | 1          | 1            |