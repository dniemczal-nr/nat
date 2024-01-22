@all
@wlm
@P2
@WLM_ChangeRiskScoreAutomaticallyUpdatedOnCust

Feature: [WLM][P2][DNBPLATMIG-4297] WLM - Change risk score assessed on confirmed PEP should be automatically updated on the customer score.

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4297_Prerequirements
  Scenario Outline: [AC S12] Sending messages
    When I send "1" number of messages with name: "<message>"
    And I logout from application

    Examples:
      | message                                    |
      | DNBPLATMIG-4297_Close.xml                  |
      | DNBPLATMIG-4297_Disprove_OnlyPEP.xml       |
      | DNBPLATMIG-4297_Disprove_OnlySanctions.xml |
      | DNBPLATMIG-4297_Disprove_OnlySELFPEP.xml   |
      | DNBPLATMIG-4297_Match_OnlyPEP.xml          |
      | DNBPLATMIG-4297_Match_OnlySELFPEP.xml      |

  @DNBPLATMIG-4297_Prerequirements
  Scenario Outline: [AC S12] Assigning alerts
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "W%" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "<custID>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I assign to me the current Alert if it is not already assigned to me
    And I click on tab with label: "Alert Management"
    Then I see value: "admin lastname" in field: "pairRight fieldspan_WLM_assignedToName"
    And I logout from application

    Examples:
      | custID                    |
      #1 - Close Action
      | 4297Close                 |
      #2 - Disprove Action for PEP/SELFPEP/SANCTIONS
      | 4297DisproveOnlyPEP       |
      | 4297DisproveOnlySELFPEP   |
      | 4297DisproveOnlySanctions |
      #3
      | 0101076018B               |
      #4
      | 4297MatchOnlyPEP          |
      #5
      | 4297MatchOnlySELFPEP      |

  @DNBPLATMIG-4297_1a
  Scenario Outline: [AC S12] Close Action - Validation of Customer CDD Risk History Table
    When I go to Alert with id: "W*" relating customerId: "<custID>" with view: "Generic" and assigned to: "admin lastname"
    And I click WLM Key Action button with label: "Close"
    And I enter random value to text field: "COMMENT"
    And I click button with label: "Save"
    And I go to Customer with id: "<custID>"
    And I click on tab with part of label: "CDD Risk"
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    Then I see following values in table
      | VALUE                                               | FIELD NAME | ROW NUMBER | SECTION NAME              |
      | Automated Rescore after Close action in a WLM alert | Comment    | 1          | Customer CDD Risk History |
    And I logout from application

    Examples:
      | custID    |
      | 4297Close |

  @DNBPLATMIG-4297_1b
  Scenario Outline: [AC S12] Close Action - Validation of Audit Log
    When I go to Customer with id: "<custID>"
    And I click on tab with part of label: "Audit Log"
    Then I see following values in table
      | VALUE                                               | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | Automated Rescore after Close action in a WLM alert | CommentText | 1          | Audit Log    |
      | Close                                               | listAction  | 1          | Audit Log    |
    And I logout from application

    Examples:
      | custID    |
      | 4297Close |

  @DNBPLATMIG-4297_2
  Scenario Outline: [AC S12] Disprove Action
    When I go to Alert with id: "W*" relating customerId: "<custID>" with view: "Generic" and assigned to: "admin lastname"
    And I run PEP Exclusion with data: label: "<label>", PEP Exclusion List: "<exclusionListValue>", Category: "<category>" and Comment
    And I click on first link in field "pairRight fieldspan_EIM_AlertSubjectDetailsSubjectID " in section name: "Subject Details"
    And I click on tab with part of label: "CDD Risk"
    Then I do not see following values in table
      | VALUE                                                  | FIELD NAME  | ROW NUMBER | SECTION NAME              |
      | admin lastname                                         | PerformedBy | 1          | Customer CDD Risk History |
      | Automated Rescore after Disprove action in a WLM alert | Comment     | 1          | Customer CDD Risk History |
    When I click icon button with hint: "Go back to Alert"
    And I hove over Key Actions
    And I click button with label: "Disprove"
    And I click button with label: "Save"
    And I click on tab with part of label: "Audit Logs"
    Then I see following values in table
      | VALUE    | FIELD NAME        | ROW NUMBER | SECTION NAME |
      | Disprove | actionDescription | 1          | Audit Logs   |
      | Disprove | actionDescription | 2          | Audit Logs   |
      | Disprove | actionDescription | 3          | Audit Logs   |
    And I click on first link in field "pairRight fieldspan_EIM_AlertSubjectDetailsSubjectID " in section name: "Subject Details"
    And I click on tab with part of label: "CDD Risk"
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    Then I see following values in table
      | VALUE                                                  | FIELD NAME  | ROW NUMBER | SECTION NAME              |
      | admin lastname                                         | PerformedBy | 1          | Customer CDD Risk History |
      | Automated Rescore after Disprove action in a WLM alert | Comment     | 1          | Customer CDD Risk History |
    And I logout from application

    Examples:
      | custID                    | label            | exclusionListValue         | category            |
      | 4297DisproveOnlyPEP       | PEP Matches      | Not PEP list               | Not the same person |
      | 4297DisproveOnlySELFPEP   | SELF PEP Matches | Self Declared Not PEP list | Same person         |
      | 4297DisproveOnlySanctions | Sanction Matches | Not sanctioned list        | Not the same entity |

  @DNBPLATMIG-4297_3
  Scenario Outline: [AC S12] Match Action
    When I go to Alert with id: "W*" relating customerId: "<custID>" with view: "Generic" and assigned to: "admin lastname"
    And I run PEP Exclusion with data: label: "PEP Matches", PEP Exclusion List: "Confirmed PEP list", Category: "International PEP" and Comment
    And I run PEP Risk Relationship Evaluation with data: rows: "1" - "1", PEP Risk: "HIGH RISK" and Comment
    And I click on first link in field "pairRight fieldspan_EIM_AlertSubjectDetailsSubjectID " in section name: "Subject Details"
    And I click on tab with part of label: "CDD Risk"
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    Then I see following values in table
      | VALUE                                       | FIELD NAME  | ROW NUMBER | SECTION NAME              |
      | admin lastname                              | PerformedBy | 1          | Customer CDD Risk History |
      | Automated Rescore after PEP Risk Evaluation | Comment     | 1          | Customer CDD Risk History |
    When I click on tab with part of label: "Audit Log"
    Then I see following values in table
      | VALUE                                       | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | Relationship Assessment: PEP Risk Update    | listAction  | 1          | Audit Log    |
      | Automated Rescore after PEP Risk Evaluation | CommentText | 1          | Audit Log    |
      | admin lastname                              | performedBy | 1          | Audit Log    |
      | Relationship Assessment                     | Reason      | 1          | Audit Log    |
    When I click icon button with hint: "Go back to Alert"
    And I hove over Key Actions
    And I click on tab with label: "Match"
    And I select value: "Other" from dropdown list: "REASON_CODE"
    And I click button with label: "Save"
    And I go to Customer with id: "<custID>"
    And I click on tab with part of label: "CDD Risk"
    And I click refresh button
    Then I see following values in table
      | VALUE                                               | FIELD NAME  | ROW NUMBER | SECTION NAME              |
      | admin lastname                                      | PerformedBy | 1          | Customer CDD Risk History |
      | Automated Rescore after Match Action in a WLM alert | Comment     | 1          | Customer CDD Risk History |
    When I click on tab with part of label: "Audit Log"
    Then I see following values in table
      | VALUE                                               | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | Match                                               | listAction  | 1          | Audit Log    |
      | Automated Rescore after Match Action in a WLM alert | CommentText | 1          | Audit Log    |
      | admin lastname                                      | performedBy | 1          | Audit Log    |
      | Other                                               | Reason      | 1          | Audit Log    |
    And I logout from application

    Examples:
      | custID      |
      | 0101076018B |

  @DNBPLATMIG-4297_4_And_5_Prerequirements
  Scenario Outline: [AC S12] Running base PEP Match.
    When I go to Alert with id: "W*" relating customerId: "<custID>" with view: "Generic" and assigned to: "admin lastname"
    And I run PEP Exclusion with data: label: "PEP Matches", PEP Exclusion List: "<exclusionList>", Category: "International PEP" and Comment
    And I logout from application

    Examples:
      | custID               | exclusionList                    |
      | 4297MatchOnlyPEP     | Confirmed PEP list               |
      | 4297MatchOnlySELFPEP | Confirmed Self Declared PEP list |

  @DNBPLATMIG-4297_4_And_5_A
  Scenario Outline: [AC S12] Change the Exclusion List and/or category for PEP Matches.
    When I go to Alert with id: "W*" relating customerId: "<custID>" with view: "Generic" and assigned to: "admin lastname"
    And I run PEP Exclusion with data: label: "PEP Matches", PEP Exclusion List: "<exclusionList>", Category: "<category>" and Comment
    And I click on first link in field "pairRight fieldspan_EIM_AlertSubjectDetailsSubjectID " in section name: "Subject Details"
    And I click on tab with part of label: "CDD Risk"
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    Then I see following values in table
      | VALUE             4297MatchOnlyPEP             | FIELD NAME  | ROW NUMBER | SECTION NAME              |
      | admin lastname                                 | PerformedBy | 1          | Customer CDD Risk History |
      | Automated Rescore after Exclude in a WLM alert | Comment     | 1          | Customer CDD Risk History |
    And I see: "<numberOfRowsCDD>" rows in section: "CDD_CDDScoreHistory_listTable"
    When I click on tab with part of label: "Audit Log"
    Then I see following values in table
      | VALUE                                          | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | Exclude                                        | listAction  | 1          | Audit Log    |
      | Automated Rescore after Exclude in a WLM alert | CommentText | 1          | Audit Log    |
      | admin lastname                                 | performedBy | 1          | Audit Log    |
      | Match Excluded                                 | Reason      | 1          | Audit Log    |
    And I see: "<numberOfRowsAuditLog>" rows in section: "EIM_CustHistoryAuditLogMatchingList_listTable"
    And I logout from application

    Examples:
      | custID               | exclusionList                    | category                     | numberOfRowsCDD | numberOfRowsAuditLog |
      #4
      | 4297MatchOnlyPEP     | Confirmed PEP list               | National PEP                 | 2               | 1                    |
      | 4297MatchOnlyPEP     | More information needed (PEP)    | Lack of customer information | 3               | 2                    |
      | 4297MatchOnlyPEP     | Not PEP list                     | Not the same person          | 3               | 2                    |
      | 4297MatchOnlyPEP     | More information needed (PEP)    | Lack of customer information | 3               | 2                    |
      | 4297MatchOnlyPEP     | Not PEP list                     | Not the same person          | 3               | 2                    |
      #5
      | 4297MatchOnlySELFPEP | Confirmed Self Declared PEP list | National PEP                 | 2               | 1                    |
      | 4297MatchOnlySELFPEP | Self Declared Not PEP list       | Same person                  | 3               | 2                    |
      | 4297MatchOnlySELFPEP | Confirmed Self Declared PEP list | International PEP            | 3               | 2                    |

  @DNBPLATMIG-4297_4_And_5_B
  Scenario Outline: [AC S12] Clearing Exclusion for PEP Matches.
    When I go to Alert with id: "W*" relating customerId: "<custID>" with view: "Generic" and assigned to: "admin lastname"
    And I clear all exclusions for label: "PEP Matches"
    And I click on tab with label: "Audit Logs"
    Then I see following values in table
      | VALUE             | FIELD NAME        | ROW NUMBER | SECTION NAME |
      | Clear Exclusion   | actionDescription | 1          | Audit Logs   |
      | Exclusion Cleared | reason            | 1          | Audit Logs   |
    And I click on first link in field "pairRight fieldspan_EIM_AlertSubjectDetailsSubjectID " in section name: "Subject Details"
    And I click on tab with part of label: "CDD Risk"
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    Then I see following values in table
      | VALUE                                          | FIELD NAME  | ROW NUMBER | SECTION NAME              |
      | admin lastname                                 | PerformedBy | 1          | Customer CDD Risk History |
      | Automated Rescore after Exclude in a WLM alert | Comment     | 1          | Customer CDD Risk History |
    And I see: "<numberOfRowsCDD>" rows in section: "CDD_CDDScoreHistory_listTable"
    When I click on tab with part of label: "Audit Log"
    Then I see following values in table
      | VALUE                                          | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | Exclude                                        | listAction  | 1          | Audit Log    |
      | Automated Rescore after Exclude in a WLM alert | CommentText | 1          | Audit Log    |
      | admin lastname                                 | performedBy | 1          | Audit Log    |
      | Match Excluded                                 | Reason      | 1          | Audit Log    |
    And I see: "<numberOfRowsAuditLog>" rows in section: "EIM_CustHistoryAuditLogMatchingList_listTable"
    And I logout from application

    Examples:
      | custID               | numberOfRowsCDD | numberOfRowsAuditLog |
      #4
      | 4297MatchOnlyPEP     | 3               | 2                    |
      #5
      | 4297MatchOnlySELFPEP | 3               | 2                    |

  @DNBPLATMIG-4297_5_C
  Scenario Outline: [AC S12] Running SELF PEP Match after clearing exclusion
    When I go to Alert with id: "W*" relating customerId: "<custID>" with view: "Generic" and assigned to: "admin lastname"
    And I run PEP Exclusion with data: label: "PEP Matches", PEP Exclusion List: "Confirmed Self Declared PEP list", Category: "National PEP" and Comment
    And I click on first link in field "pairRight fieldspan_EIM_AlertSubjectDetailsSubjectID " in section name: "Subject Details"
    And I click on tab with part of label: "CDD Risk"
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    Then I see following values in table
      | VALUE                                          | FIELD NAME  | ROW NUMBER | SECTION NAME              |
      | admin lastname                                 | PerformedBy | 1          | Customer CDD Risk History |
      | Automated Rescore after Exclude in a WLM alert | Comment     | 1          | Customer CDD Risk History |
    And I see: "3" rows in section: "CDD_CDDScoreHistory_listTable"
    When I click on tab with part of label: "Audit Log"
    Then I see following values in table
      | VALUE                                          | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | Exclude                                        | listAction  | 1          | Audit Log    |
      | Automated Rescore after Exclude in a WLM alert | CommentText | 1          | Audit Log    |
      | admin lastname                                 | performedBy | 1          | Audit Log    |
      | Match Excluded                                 | Reason      | 1          | Audit Log    |
    And I see: "2" rows in section: "EIM_CustHistoryAuditLogMatchingList_listTable"
    And I logout from application

    Examples:
      | custID               |
      | 4297MatchOnlySELFPEP |

  @DNBPLATMIG-4297_6_A
  Scenario Outline: [AC S12] PEP Risk relationships evaluation
    When I go to Alert with id: "W*" relating customerId: "<custID>" with view: "Generic" and assigned to: "admin lastname"
    And I run PEP Risk Relationship Evaluation with data: rows: "1" - "1", PEP Risk: "<PEPrisk>" and Comment
    And I click on tab with part of label: "Audit Logs"
    Then I see following values in table
      | VALUE                                    | FIELD NAME        | ROW NUMBER | SECTION NAME |
      | Relationship Assessment: PEP Risk Update | actionDescription | 1          | Audit Logs   |
    When I click on first link in field "pairRight fieldspan_EIM_AlertSubjectDetailsSubjectID " in section name: "Subject Details"
    And I click on tab with part of label: "PEP Risk Evaluation"
    Then I see in dropdown with name: "ROLE_PEP_TYPE" selected values: "<PEPrisk>", "-"
    When I select menu option: "Back Office->Risk Evaluated Relationships" to call screen
    Then I see page with title: "Risk Evaluated Relationships"
    When I enter value: "<custID>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Submit"
    Then I see at least: "1" rows in section name: "Results"
    When I go to Customer with id: "<custID>"
    And I click on tab with part of label: "CDD Risk"
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    Then I see following values in table
      | VALUE                                       | FIELD NAME | ROW NUMBER | SECTION NAME              |
      | Automated Rescore after PEP Risk Evaluation | Comment    | 1          | Customer CDD Risk History |
    When I click on tab with part of label: "Audit Log"
    Then I see following values in table
      | VALUE                                       | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | Relationship Assessment: PEP Risk Update    | listAction  | 1          | Audit Log    |
      | Automated Rescore after PEP Risk Evaluation | CommentText | 1          | Audit Log    |
      | admin lastname                              | performedBy | 1          | Audit Log    |
      | Relationship Assessment                     | Reason      | 1          | Audit Log    |
    And I logout from application

    Examples:
      | custID               | PEPrisk |
      #5
      | 4297MatchOnlySELFPEP | NO RISK |

  @DNBPLATMIG-4297_6_B
  Scenario Outline: [AC S12] PEP Risk relationships evaluation - no changes; only Update button
    When I go to Alert with id: "W*" relating customerId: "<custID>" with view: "Generic" and assigned to: "admin lastname"
    And I click on tab with part of label: "PEP Risk Relationship Evaluation"
    And I click button with label: "Update"
    And I click on tab with part of label: "Audit Logs"
    Then I see: "8" rows in section: "WLM_AuditLogs_New_EimInt_v47_listTable"
    When I click on first link in field "pairRight fieldspan_EIM_AlertSubjectDetailsSubjectID " in section name: "Subject Details"
    And I click on tab with part of label: "PEP Risk Evaluation"
    Then I see in dropdown with name: "ROLE_PEP_TYPE" selected values: "<PEPrisk>", "-"
    When I select menu option: "Back Office->Risk Evaluated Relationships" to call screen
    Then I see page with title: "Risk Evaluated Relationships"
    When I enter value: "<custID>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Submit"
    Then I see: "1" rows in section: "DNB_SearchResultRiskEvaluatedRelationship_interactiveListTable"
    When I go to Customer with id: "<custID>"
    And I click on tab with part of label: "CDD Risk"
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    Then I see: "4" rows in section: "CDD_CDDScoreHistory_listTable"
    When I click on tab with part of label: "Audit Log"
    Then I see: "4" rows in section: "EIM_CustHistoryAuditLogMatchingList_listTable"
    And I logout from application

    Examples:
      | custID               | PEPrisk |
    #5
      | 4297MatchOnlySELFPEP | NO RISK |