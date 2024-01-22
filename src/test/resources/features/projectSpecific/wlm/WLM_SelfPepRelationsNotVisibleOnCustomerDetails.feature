@all
@wlm
@P2
@WLM_SELFPEPRelationsCust
Feature: [WLM][P2][DNBPLATMIG-4325] WLM - SELFPEP Relations not visible on Customer details

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4325_Prerequirements
  Scenario Outline: Sending messages with customers required to the test cases
    When I send "1" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | fileName                                |
      | DNBPLATMIG-4325_bothPEPandSELFPEP.xml   |
      | DNBPLATMIG-4325_bothPEPandSELFPEP_2.xml |
      | DNBPLATMIG-4325_SELFPEP_3.xml           |

  @DNBPLATMIG-4325_1a
  Scenario Outline: [AC S12] Scenario #1 - PEP Matches
    When I assign to me Alert with id: "<alertID>" relating customerId: "<custID>" with view: "Generic" and go to it
    Then I see page with title: "EIM: WLM - Sanctions & PEP screening Alert:"
    When I run PEP Exclusion with data: label: "<PEPlabel>", PEP Exclusion List: "<PEPExclList>", Category: "<Category>" and Comment
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    Then I verify if following values are in the table PEP Risk Relationship Evaluation
    And I run PEP Risk Relationship Evaluation with data: rows: "<rowBegin>" - "<rowEnd>", PEP Risk: "HIGH RISK" and Comment
    And I click on link with text: "<custID>"
    Then I see page with title: "EIM: Customer:"
    And I wait here for several seconds
    When I click on tab with part of label: "PEP Risk Evaluation"
    Then I see page with title: "PEP Risk Evaluation"
    Then I verify if following values are in the table PEP Risk Relationship Evaluation
    And I check if following fields are editable
      | FIELD NAME  | IS EDITABLE | ROW NUMBER | SECTION NAME                    |
      | CommentText | Y           | 1          | Active Relationships Evaluation |
      | CommentText | N           | 2          | Active Relationships Evaluation |
      | CommentText | N           | 3          | Active Relationships Evaluation |
      | CommentText | N           | 4          | Active Relationships Evaluation |
    And I logout from application

    Examples:
      | alertID | custID | PEPlabel    | PEPExclList        | Category          | rowBegin | rowEnd |
      | WCR%    | 111111 | PEP Matches | Confirmed PEP list | International PEP | 1        | 1      |

  @DNBPLATMIG-4325_1b
  Scenario Outline: [AC S12] Scenario #1 - SELF PEP Matches - Run PEP Relationship Evaluation
    When I go to Alert with id: "<alertID>" relating customerId: "<custID>" with view: "Generic"
    Then I see page with title: "EIM: WLM - Sanctions & PEP screening Alert:"
    When I run PEP Exclusion with data: label: "<PEPlabel>", PEP Exclusion List: "<PEPExclList>", Category: "<Category>" and Comment
    And I run PEP Risk Relationship Evaluation with data: rows: "<rowBegin>" - "<rowEnd>", PEP Risk: "LOW RISK" and Comment
    And I logout from application

    Examples:
      | alertID | custID | PEPlabel         | PEPExclList                      | Category          | rowBegin | rowEnd |
      | WCR%    | 111111 | SELF PEP Matches | Confirmed Self Declared PEP list | International PEP | 1        | 3      |

  @DNBPLATMIG-4325_1c
  Scenario Outline: [AC S12] Scenario #1 - SELF PEP Matches - Verifying of PEP Relationship Evaluation
    When I go to Customer with id: "<custID>"
    When I click on tab with part of label: "PEP Risk Evaluation"
    Then I see page with title: "PEP Risk Evaluation"
    And I verify if following values are in the table PEP Risk Relationship Evaluation
    When I click on first link in field "cell_DNB_EIM_ActiveWLM_PEP_Alerts_AlertID_1" in section name: "Active WLM PEP Alerts"
    Then I see page with title: "EIM: WLM - Sanctions & PEP screening Alert:"
    When I click on tab with label: "PEP Risk Relationship Evaluation"
    Then I check if following fields are editable
      | FIELD NAME  | IS EDITABLE | ROW NUMBER | SECTION NAME                     |
      | CommentText | Y           | 1          | PEP Risk Relationship Evaluation |
      | CommentText | Y           | 2          | PEP Risk Relationship Evaluation |
      | CommentText | Y           | 3          | PEP Risk Relationship Evaluation |
      | CommentText | Y           | 4          | PEP Risk Relationship Evaluation |
    And I logout from application

    Examples:
      | custID |
      | 111111 |

  @DNBPLATMIG-4325_2a
  Scenario Outline: [AC S12] Scenario #2 - SELF PEP Matches - run PEP Risk Relationship Evaluation
    When I assign to me Alert with id: "<alertID>" relating customerId: "<custID>" with view: "Generic" and go to it
    Then I see page with title: "EIM: WLM - Sanctions & PEP screening Alert:"
    When I run PEP Exclusion with data: label: "<PEPlabel>", PEP Exclusion List: "<PEPExclList>", Category: "<Category>" and Comment
    Then I verify if following values are in the table PEP Risk Relationship Evaluation
    And I run PEP Risk Relationship Evaluation with data: rows: "<rowBegin>" - "<rowEnd>", PEP Risk: "LOW RISK" and Comment
    And I check if following fields are editable
      | FIELD NAME  | IS EDITABLE | ROW NUMBER | SECTION NAME                     |
      | CommentText | Y           | 1          | PEP Risk Relationship Evaluation |
      | CommentText | Y           | 2          | PEP Risk Relationship Evaluation |
      | CommentText | Y           | 3          | PEP Risk Relationship Evaluation |
      | CommentText | N           | 4          | PEP Risk Relationship Evaluation |
      | CommentText | N           | 5          | PEP Risk Relationship Evaluation |
    And I logout from application

    Examples:
      | alertID | custID   | PEPlabel         | PEPExclList                      | Category          | rowBegin | rowEnd |
      | WCR%    | 11111111 | SELF PEP Matches | Confirmed Self Declared PEP list | International PEP | 1        | 3      |

  @DNBPLATMIG-4325_2c
  Scenario Outline: [AC S12] Scenario #2 - SELF PEP Matches - Verification of PEP Risk Relationship Evaluation
    When I go to Customer with id: "<custID>"
    And I click on tab with part of label: "PEP Risk Evaluation"
    Then I see page with title: "PEP Risk Evaluation"
    And I verify if following values are in the table PEP Risk Relationship Evaluation
    And I check if following fields are editable
      | FIELD NAME  | IS EDITABLE | ROW NUMBER | SECTION NAME                    |
      | CommentText | Y           | 1          | Active Relationships Evaluation |
      | CommentText | Y           | 2          | Active Relationships Evaluation |
      | CommentText | Y           | 3          | Active Relationships Evaluation |
      | CommentText | N           | 4          | Active Relationships Evaluation |
      | CommentText | N           | 5          | Active Relationships Evaluation |
    And I logout from application

    Examples:
      | custID   |
      | 11111111 |

  @DNBPLATMIG-4325_2b
  Scenario Outline: [AC S12] Scenario #2 - PEP Matches
    When I go to Alert with id: "<alertID>" relating customerId: "<custID>" with view: "Generic"
    Then I see page with title: "EIM: WLM - Sanctions & PEP screening Alert:"
    When I run PEP Exclusion with data: label: "<PEPlabel>", PEP Exclusion List: "<PEPExclList>", Category: "<Category>" and Comment
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    Then I verify if following values are in the table PEP Risk Relationship Evaluation
    And I run PEP Risk Relationship Evaluation with data: rows: "<rowBegin>" - "<rowEnd>", PEP Risk: "HIGH RISK" and Comment
    And I click on first link in field "pairRight fieldspan_EIM_AlertSubjectDetailsSubjectID" in section name: "Subject Details"
    Then I see page with title: "EIM: Customer:"
    When I click on tab with part of label: "PEP Risk Evaluation"
    Then I see page with title: "PEP Risk Evaluation"
    And I verify if following values are in the table PEP Risk Relationship Evaluation
    And I check if following fields are editable
      | FIELD NAME  | IS EDITABLE | ROW NUMBER | SECTION NAME                    |
      | CommentText | Y           | 1          | Active Relationships Evaluation |
      | CommentText | Y           | 2          | Active Relationships Evaluation |
      | CommentText | Y           | 3          | Active Relationships Evaluation |
      | CommentText | Y           | 4          | Active Relationships Evaluation |
      | CommentText | Y           | 5          | Active Relationships Evaluation |
    When I select menu option: "Home Page" to call screen
    And I click on tab with part of label: "New Relationships To Evaluate"
    And I click on link with text: "<custID>"
    Then I see page with title: "Relationships Evaluation for <custName>"
    And I verify if following values are in the table PEP Risk Relationship Evaluation
    And I check if following fields are editable
      | FIELD NAME | IS EDITABLE | ROW NUMBER | SECTION NAME                    |
      | Comment    | Y           | 1          | Active Relationships Evaluation |
      | Comment    | Y           | 2          | Active Relationships Evaluation |
      | Comment    | Y           | 3          | Active Relationships Evaluation |
      | Comment    | Y           | 4          | Active Relationships Evaluation |
      | Comment    | Y           | 5          | Active Relationships Evaluation |

    Examples:
      | alertID | custID   | custName          | PEPlabel    | PEPExclList        | Category          | rowBegin | rowEnd |
      | WCR%    | 11111111 | PATRICK CHINAMASA | PEP Matches | Confirmed PEP list | International PEP | 5        | 5      |

  @DNBPLATMIG-4325_3
  Scenario Outline: [AC S12] Scenario #3 - SELF PEP Matches
    When I assign to me Alert with id: "<alertID>" relating customerId: "<custID>" with view: "Generic" and go to it
    Then I see page with title: "EIM: WLM - Sanctions & PEP screening Alert:"
    When I run PEP Exclusion with data: label: "<PEPlabel>", PEP Exclusion List: "<PEPExclList>", Category: "<Category>" and Comment
    And I click on tab with label: "PEP Risk Relationship Evaluation"
    Then I verify if following values are in the table PEP Risk Relationship Evaluation
    And I click on first link in field "pairRight fieldspan_EIM_AlertSubjectDetailsSubjectID" in section name: "Subject Details"
    Then I see page with title: "EIM: Customer:"
    And I wait here for several seconds
    When I click on tab with part of label: "PEP Risk Evaluation"
    Then I see page with title: "PEP Risk Evaluation"
    Then I verify if following values are in the table PEP Risk Relationship Evaluation
    And I check if following fields are editable
      | FIELD NAME  | IS EDITABLE | ROW NUMBER | SECTION NAME                    |
      | CommentText | Y           | 1          | Active Relationships Evaluation |
      | CommentText | N           | 2          | Active Relationships Evaluation |
    When I select menu option: "Home Page" to call screen
    And I click on tab with part of label: "New Relationships To Evaluate"
    And I click on link with text: "<custID>"
    Then I see page with title: "Relationships Evaluation for <custName>"
    And I verify if following values are in the table PEP Risk Relationship Evaluation
    And I check if following fields are editable
      | FIELD NAME | IS EDITABLE | ROW NUMBER | SECTION NAME                    |
      | Comment    | Y           | 1          | Active Relationships Evaluation |
      | Comment    | N           | 2          | Active Relationships Evaluation |
    And I logout from application

    Examples:
      | alertID | custID | custName      | PEPlabel         | PEPExclList                      | Category          |
      | WCR%    | 222222 | Test Testeson | SELF PEP Matches | Confirmed Self Declared PEP list | International PEP |