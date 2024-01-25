@all
@cdd_odd
@P3
@CddOdd_PerformedByInfoFromXmlMessage
Feature: [CDD][P3][DNBPLATMIG-4716] "Performed By" information for CDD scores from the past to be updated based on stored XML messages

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4716_Prerequirements
  Scenario Outline: Sending message with KVH Customer
    When I send "1" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | fileName                        |
      | DNBPLATMIG-4716_CustomerKVH.xml |

  @DNBPLATMIG-4716_Prerequirements
  Scenario Outline: Running update
    When I run DB update: "UPDATE <tableName> SET <fieldName>=<expectedValue> WHERE <condition>"
    And I logout from application

    Examples:
      | tableName                  | fieldName             | expectedValue | condition                                   |
      | CDD_CUSTOMER_SCORE_HISTORY | DNB_CASE_HANDLER_NAME | null          | CUSTOMER_ID IN ('Newonce001','PBNO4716KVH') |

  @DNBPLATMIG-4716_1
  Scenario Outline: Validation of DNB Scoring Source System - <dnbScoringSourceSystem>
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I wait and refresh after rescore
    Then I see value: "<dnbScoringSourceSystem>" in field: "cell_CDD_PerformedBy" in the table
    But I do not see value: "<caseHandler>" in field: "cell_CDD_PerformedBy" with multiple lines in the table with given first value: "<dnbScoringSourceSystem>" and rowNo: "1"
    And I logout from application

    Examples:
      | custID      | dnbScoringSourceSystem | caseHandler       |
      | 0101070000A | FELIX                  | TESTBRUKER 2 ASAP |
      | 4716KVH     | KVH                    | OSAMA BIN LADEN   |

  @DNBPLATMIG-4716_1
  Scenario Outline: Running update
    When I run DB update from file: "<fileName>"
    And I logout from application

    Examples:
      | fileName            |
      | DNBPLATMIG-4716.sql |

  @DNBPLATMIG-4716_1
  Scenario Outline: Validation of DNB Scoring Source System
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on link in row: "1" in field "cell_DNB_XML_Report" in section name: "Customer CDD Risk History"
    Then I assert that value under field: "Case Handler:" is "<value>" on View XML Report Page
    And I logout from application

    Examples:
      | custID      | value             |
      | 0101070000A | TESTBRUKER 2 ASAP |
      | 4716KVH     | OSAMA BIN LADEN   |

  @DNBPLATMIG-4716_1
  Scenario Outline: Validation of DNB Scoring Source System - <dnbScoringSourceSystem>
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I wait and refresh after rescore
    Then I see value: "<dnbScoringSourceSystem>" in field: "cell_CDD_PerformedBy" in the table
    And I see value: "<caseHandler>" in field: "cell_CDD_PerformedBy" with multiple lines in the table with given first value: "<dnbScoringSourceSystem>" and rowNo: "1"
    And I logout from application

    Examples:
      | custID      | dnbScoringSourceSystem | caseHandler       |
      | 0101070000A | FELIX                  | TESTBRUKER 2 ASAP |
      | 4716KVH     | KVH                    | OSAMA BIN LADEN   |