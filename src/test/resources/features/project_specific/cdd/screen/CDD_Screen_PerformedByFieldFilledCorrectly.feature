@all
@common
@P2
@CDD_PerformedByFieldFilledCorrectly

Feature: [CDD][P2] Screen - "Performed by" field in the header of CDD Risk to be filled correctly

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4715
    @DNBPLATMIG-3383
    @DNBPLATMIG-4715_1
    @@DNBPLATMIG-3383_1
  Scenario Outline: [AC S13] "Performed by" field in the header of CDD Risk to be filled correctly - testData1 Message provided
    When I go to Customer with id: "<custID>"
    And I click on tab with part of label: "CDD Risk"
    Then I see following values in table
      | VALUE                       | FIELD NAME  | ROW NUMBER | SECTION NAME              |
      | KVH                         | PerformedBy | 1          | Customer CDD Risk History |
      | Hello, this is the 1st test | PerformedBy | 1          | Customer CDD Risk History |
    And I logout from application

    Examples:
      | custID    |
      | 3383tst01 |

  @DNBPLATMIG-4715_2
    @DNBPLATMIG-3383_2
  Scenario Outline: [AC S13] "Performed by" field in the header of CDD Risk to be filled correctly - testData2 Message provided
    When I send "1" number of messages with name: "DNBPLATMIG-4715_testData2.xml"
    And I go to Customer with id: "<custID>"
    And I click on tab with part of label: "CDD Risk"
    Then I see following values in table
      | VALUE                       | FIELD NAME  | ROW NUMBER | SECTION NAME              |
      | KVH                         | PerformedBy | 1          | Customer CDD Risk History |
      | This is the 2nd test        | PerformedBy | 1          | Customer CDD Risk History |
      | KVH                         | PerformedBy | 2          | Customer CDD Risk History |
      | Hello, this is the 1st test | PerformedBy | 2          | Customer CDD Risk History |
    And I logout from application

    Examples:
      | custID    |
      | 3383tst01 |

  @DNBPLATMIG-4715_3
    @DNBPLATMIG-3383_3
  Scenario Outline: [AC S13] "Performed by" field in the header of CDD Risk to be filled correctly - Risk Score Analysis
    When I go to Customer with id: "<custID>"
    And I click on tab with part of label: "CDD Risk"
    And I click on link with text: "Risk Score Analysis"
    Then I see following values in table
      | VALUE                       | FIELD NAME    | ROW NUMBER | SECTION NAME              |
      | KVH                         | PerformedBy_1 | 1          | Customer CDD Risk History |
      | This is the 2nd test        | PerformedBy_1 | 1          | Customer CDD Risk History |
      | KVH                         | PerformedBy_1 | 2          | Customer CDD Risk History |
      | Hello, this is the 1st test | PerformedBy_1 | 2          | Customer CDD Risk History |
    And I see following values in table in section with following id
      | VALUE                       | FIELD NAME    | ROW NUMBER | SECTION ID                           |
      | KVH                         | PerformedBy_2 | 1          | outerSectionCDD_CDDScoreHistoryRight |
      | This is the 2nd test        | PerformedBy_2 | 1          | outerSectionCDD_CDDScoreHistoryRight |
      | KVH                         | PerformedBy_2 | 2          | outerSectionCDD_CDDScoreHistoryRight |
      | Hello, this is the 1st test | PerformedBy_2 | 2          | outerSectionCDD_CDDScoreHistoryRight |
    And I logout from application

    Examples:
      | custID    |
      | 3383tst01 |

  @DNBPLATMIG-4715_4
    @DNBPLATMIG-3383_4
  Scenario Outline: [AC S13] "Performed by" field in the header of CDD Risk to be filled correctly - CDD Alert
    When I go to Alert with id: "CDD*" relating customerId: "<custID>" with view: "Generic"
    And I click on tab with part of label: "CDD Score History"
    Then I see following values in table
      | VALUE                       | FIELD NAME  | ROW NUMBER | SECTION NAME      |
      | KVH                         | PerformedBy | 1          | CDD Score History |
      | This is the 2nd test        | PerformedBy | 1          | CDD Score History |
      | KVH                         | PerformedBy | 2          | CDD Score History |
      | Hello, this is the 1st test | PerformedBy | 2          | CDD Score History |
    And I logout from application

    Examples:
      | custID    |
      | 3383tst01 |

  @DNBPLATMIG-4715_5
    @DNBPLATMIG-3383_5
  Scenario Outline: [AC S13] "Performed by" field in the header of CDD Risk to be filled correctly - Search Customer Score
    When I am searching score for customer with id: "<custID>"
    And I click on tab with part of label: "CDD Score History"
    Then I see following values in table
      | VALUE                       | FIELD NAME  | ROW NUMBER | SECTION NAME      |
      | KVH                         | PerformedBy | 1          | CDD Score History |
      | This is the 2nd test        | PerformedBy | 1          | CDD Score History |
      | KVH                         | PerformedBy | 2          | CDD Score History |
      | Hello, this is the 1st test | PerformedBy | 2          | CDD Score History |
    And I logout from application

    Examples:
      | custID    |
      | 3383tst01 |

