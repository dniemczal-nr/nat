@all
@wlm
@P2
@WLM_ExpiredRelationshipsToEvaluate

Feature: [WLM][P2][DNBPLATMIG-4684] Expired relationships to evaluate

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4684
  Scenario Outline: Sending message
    When I send "1" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | fileName            |
      | DNBPLATMIG-4684.xml |

  @DNBPLATMIG-4684
  Scenario Outline: <label> Exclusion
    When I go to Alert with id: "WCR%" relating customerId: "<custID>" with view: "Generic"
    And I click on tab with label: "Alert Management"
    And I am getting Alert ID from main content on Alert Details Page
    And I assign to me the current Alert if it is not already assigned to me
    And I run PEP Exclusion with data: label: "<label>", PEP Exclusion List: "<pepExclusionList>", Category: "<category>" and Comment
    And I logout from application

    Examples:
      | custID | label            | pepExclusionList                 | category          |
      | 333333 | PEP Matches      | Confirmed PEP list               | International PEP |
      | 333333 | SELF PEP Matches | Confirmed Self Declared PEP list | International PEP |

  @DNBPLATMIG-4684
  Scenario: PEP Risk Evaluation
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I run PEP Risk Relationship Evaluation with data: rows: "1" - "3", PEP Risk: "HIGH RISK" and Comment
    And I logout from application

  @DNBPLATMIG-4684
  Scenario Outline: DB queries
    # 1st row
    When I select value: "ROW_ID" from "(SELECT ROW_ID, ROWNUM AS RNUM FROM (SELECT dat.ROW_ID FROM LIST_COLUMN lc JOIN LIST_DEFINITION ld ON ld.id=lc.LIST_DEFINITION_ID JOIN LIST_DATA dat ON lc.ID=dat.LIST_COLUMN_ID JOIN LIST_DATA_VALUE val ON dat.id=val.LIST_DATA_ID JOIN LIST_ROW lr ON lr.ID=dat.ROW_ID WHERE val.DATA_VALUE='<custID>'))" where "RNUM=1" and store it as a variable: "ROW1"
    # 2nd row
    And I select value: "ROW_ID" from "(SELECT ROW_ID, ROWNUM AS RNUM FROM (SELECT dat.ROW_ID FROM LIST_COLUMN lc JOIN LIST_DEFINITION ld ON ld.id=lc.LIST_DEFINITION_ID JOIN LIST_DATA dat ON lc.ID=dat.LIST_COLUMN_ID JOIN LIST_DATA_VALUE val ON dat.id=val.LIST_DATA_ID JOIN LIST_ROW lr ON lr.ID=dat.ROW_ID WHERE val.DATA_VALUE='<custID>'))" where "RNUM=2" and store it as a variable: "ROW2"
    And I run DB update: "UPDATE LIST_DATA_VALUE SET DATA_VALUE='2020/12/31' WHERE LIST_DATA_ID=(SELECT dat.ID FROM LIST_COLUMN lc JOIN LIST_DEFINITION ld ON ld.id=lc.LIST_DEFINITION_ID JOIN LIST_DATA dat ON lc.ID=dat.LIST_COLUMN_ID JOIN LIST_DATA_VALUE val ON dat.id=val.LIST_DATA_ID JOIN LIST_ROW lr ON lr.ID=dat.ROW_ID WHERE lc.COLUMN_NAME='EXPIRY_DATE'AND ROW_ID IN ([ROW1],[ROW2]))"
    And I run DB update: "UPDATE CUSTOMER_CUSTOMER_LINK SET EVALUATION_NEEDED='Y' WHERE CUSTOMER2_ID LIKE '<custIDWithOrgUnit>'"

    Examples:
      | custID | custIDWithOrgUnit |
      | 333333 | PBNO333333        |

  @DNBPLATMIG-4684
  Scenario Outline: Evaluation of Expired Relationships
    When I click on tab with label: "Expired Relationships to Evaluate"
    And I click button with label: "Related Party Id: <custID>"
    And I click on checkbox Re-Evaluation Completed in rowNo: "1" on Pep Risk Evaluation Page
    And I click on checkbox Re-Evaluation Completed in rowNo: "2" on Pep Risk Evaluation Page
    And I click on checkbox Re-Evaluation Completed in rowNo: "3" on Pep Risk Evaluation Page
    And I click button with label: "Update"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | custID |
      | 333333 |

  @DNBPLATMIG-4684
  Scenario Outline: Validation if there is no <custID> in Expired Relationships to Evaluate tab
    When I click on tab with label: "Expired Relationships to Evaluate"
    Then I do not see button with label: "Related Party Id: <custID>"
    And I logout from application

    Examples:
      | custID |
      | 333333 |