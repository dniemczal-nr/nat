@all
@wlm
@P2
@WLMBatch_Exclusions
Feature: [WLM_BATCH][P2] WLM - Exclusions Batch

  Background:
    Given I open environment

    # DNBPLATMIG-1208, DNBPLATMIG-1258, DNBPLATMIG-1652, DNBPLATMIG-2245, DNBPLATMIG-2575 ,DNBPLATMIG-3021
    # are covered by i.a DNBPLATMIG-5440
    # DNBPLATMIG-2268, DNBPLATMIG-2387 covered in any PEP Risk Relalation Evaluation scenario
    # DNBPLATMIG-3180 covered in DNBPLATMIG-4325 and DNBPLATMIG-3979
    # DNBPLATMIG-2781 covered in DNBPLATMIG-4297

  @DNBPLATMIG-2010
    @DNBPLATMIG-1202
  Scenario Outline: [DNBPLATMIG-2010][DNBPLATMIG-1202] Change PEP risk for Contact person Related customer Screen test (PEP Exclusion list)
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select value: "ALERT_IDENTIFIER" from "ALERT_HEADER A JOIN WORKFLOW_WORKITEM W ON A.ALERT_KEY = W.ENTITY_KEY" where "<whereCondition>"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    Then I see alert status: "New"
    When I click WLM Key Action button with label: "Assign To Me"
    And I click on tab with part of label: "PEP Matches"
    And I run test for following jira stories: "DNBPLATMIG-1699,DNBPLATMIG-1718"
    Then I see any value in field: "cell_DNB_WLM_UID_1_1" in row: "1" in section: "DNB_PEPListMatches"
    When I clear step specific jiras
    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I click button with label: "Exclude"
    And I click element with label: "PEP Risk Relationship Evaluation"
    Then I see following values in dropdown field
      | VALUE     | DROPDOWN FIELD NAME |
      | HIGH RISK | ROLE_PEP_TYPE       |
      | LOW RISK  | ROLE_PEP_TYPE       |
      | NO RISK   | ROLE_PEP_TYPE       |
      | UNKNOWN   | ROLE_PEP_TYPE       |
    When I select value: "HIGH RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I click button with label: "Update"
    And I click WLM Key Action button with label: "Match"
    Then I see checkbox with name: "PEP_FLAG" is selected
    When I click button with label: "Save"
    And I run test for following jira stories: "DNBPLATMIG-2166"
    Then I see alert status: "Confirmed"
    When I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I logout from application

    Examples:
      | whereCondition                                                                                                                                                           |
      | A.FIRST_REASON = 'PEP' AND A.ALERT_TEXT NOT LIKE '%Self PEP%' AND A.ALERT_TEXT NOT LIKE '%SANCTION%' AND W.STATUS_ID='1011' AND CUSTOMER_NAME IS NOT NULL AND ROWNUM = 1 |
