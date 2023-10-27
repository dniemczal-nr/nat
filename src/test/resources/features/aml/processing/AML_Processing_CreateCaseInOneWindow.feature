@all
@aml
@P2
@OneWindowForCreateCase
Feature: [AML][P2] Processing - Check that every basic information are include in one window "Create case" landing page

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

    #My Work->My Cases->Create AML Case

  @DNBPLATMIG-477
  @DNBPLATMIG-761
  @DNBPLATMIG-687
  Scenario: [DNBPLATMIG-477][DNBPLATMIG-761][DNBPLATMIG-687] Create New Case Page validation
    When I run test for following jira stories: "DNBPLATMIG-392"
    And I select menu option: "My Work->My Cases->Create AML Case" to call screen
    Then I assert that value: "AML - Manual" is selected in dropdown list with name: "DOMAIN_ID"
    And I see following values in field
      | VALUE                         | FIELD NAME                                        |
      | New Case                      | pairRight fieldspan_DNB_AML__CaseName_Edit        |
      | Further Investigation on Case | pairRight fieldspan_DNB_AML_CreateCase_CaseReason |
    When I run test for following jira stories: "DNBPLATMIG-2946"
    And I select value: "AML - Employee" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Norway PB" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Norway PM" from dropdown list with name: "ORGANIZATION_UNIT"
    And I run test for following jira stories: "DNBPLATMIG-475"
    When I clear step specific jiras
    And I click on tab with label: "Cancel"
    And I logout from application

  @DNBPLATMIG-477
  @DNBPLATMIG-761
  @DNBPLATMIG-687
  Scenario: [DNBPLATMIG-477][DNBPLATMIG-761][DNBPLATMIG-687] Creating Case from My Work->My Cases->Create AML Case
    When I select menu option: "My Work->My Cases->Create AML Case" to call screen
    And I run test for following jira stories: "DNBPLATMIG-387"
    And I enter value: "Test test" to text field: "CASE_NARRATIVE"
    And I run test for following jira stories: "DNBPLATMIG-529"
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I select value: "ØKOKRIM" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I run test for following jira stories: "DNBPLATMIG-740"
    And I enter value: "1234" to text field: "ALTERNATE_CASE_ID"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I enter value: "09/08/2019" to text field: "DUE_DATE"
    And I run test for following jira stories: "DNBPLATMIG-475,DNBPLATMIG-762, DNBPLATMIG-400,DNBPLATMIG-611,DNBPLATMIG-739,DNBPLATMIG-398,DNBPLATMIG-936"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from tokenized list with name: "DNB_AML_CreateCase_ReportingEmployeeAB_tokenised_dropdown_AML__DNB_CreateCase_select_tokenised_chosen"
    And I run test for following jira stories: "DNBPLATMIG-400,DNBPLATMIG-394"
    And I enter value: "Institution" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    And I am getting Case ID from main content on Case Details Page
    And I logout from application

  @DNBPLATMIG-477
  @DNBPLATMIG-761
  @DNBPLATMIG-687
  Scenario: [DNBPLATMIG-477][DNBPLATMIG-761][DNBPLATMIG-687] Validating from creation from My Work->My Cases->Create AML Case
    When I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I run test for following jira stories: "DNBPLATMIG-529"
    Then I see value: "09/08/2019" in date field: "DUE_DATE"
    When I run test for following jira stories: "DNBPLATMIG-780,DNBPLATMIG-740"
    Then I assert that value: "Default" is selected in dropdown list with name: "CASE_RISK"
    When I select value: "Low" from dropdown list with name: "CASE_RISK"
    And I click button with label: "Update Case Details"
    Then I assert that value: "Low" is selected in dropdown list with name: "CASE_RISK"
    And I run test for following jira stories: "DNBPLATMIG-387,DNBPLATMIG-390"
    Then I see value: "Test test" in text field: "CASE_NARRATIVE"
    When I run test for following jira stories: "DNBPLATMIG-529,DNBPLATMIG-477,DNBPLATMIG-394,DNBPLATMIG-762,DNBPLATMIG-394,DNBPLATMIG-400,DNBPLATMIG-611,DNBPLATMIG-739,DNBPLATMIG-398"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                                    |
      | AML - Manual                  | pairRight fieldspan_AML__TypeSubType                          |
      | BA86763                       | pairRight fieldspan_DNB_AML_Case_ReportingEmployeeAB          |
      | Hanne Ness ÅseVibstad Dødsbo  | pairRight fieldspan_DNB_AML_Case_ReportingEmplName            |
      | 000018                        | pairRight pairRight fieldspan_DNB_AML_Case_ReportingBranch_ID |
      | BRANCH 0018                   | pairRight fieldspan_DNB_AML_Case_ReportingBranchName          |
      | Institution                   | pairRight fieldspan_DNB_AML_Case_ReportingExternalInst        |
      | Further Investigation on Case | pairRight fieldspan_AML__CaseReasonResourceKey                |
    And I logout from application

    #From an alert- toolbar button

  @DNBPLATMIG-761
  @DNBPLATMIG-477
  Scenario: [DNBPLATMIG-761][DNBPLATMIG-477] Validating Create New Case Page from an alert- toolbar button
    When I create new Alert with alertDescription: "Test for case", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I am getting Alert ID from main content on Alert Details Page
    And I click icon button with hint: "Create New Case"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                        |
      | New Case                      | pairRight fieldspan_DNB_AML__CaseName_Edit        |
      | Further Investigation on Case | pairRight fieldspan_DNB_AML_CreateCase_CaseReason |
    And I run test for following jira stories: "DNBPLATMIG-529"
    Then I assert that value: "AML - Manual" is selected in dropdown list with name: "DOMAIN_ID"
    When I click button with label: "Cancel"
    And I logout from application

  @DNBPLATMIG-761
  @DNBPLATMIG-477
  Scenario: [DNBPLATMIG-761][DNBPLATMIG-477] Creating new case from an alert- toolbar button
    When I run test for following jira stories: "DNBPLATMIG-387"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I am searching for an alert with a remembered id on All Alerts Page
    And I click icon button with hint: "Create New Case"
    And I enter value: "Test test" to text field: "CASE_NARRATIVE"
    And I run test for following jira stories: "DNBPLATMIG-392"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I select value: "ØKOKRIM" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I run test for following jira stories: "DNBPLATMIG-740"
    And I enter value: "1234" to text field: "ALTERNATE_CASE_ID"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I run test for following jira stories: "DNBPLATMIG-475"
    And I enter value: "09/08/2019" to text field: "DUE_DATE"
    And I run test for following jira stories: "DNBPLATMIG-400,DNBPLATMIG-611,DNBPLATMIG-394,DNBPLATMIG-739,DNBPLATMIG-398"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from tokenized list with name: "DNB_AML_CreateCase_ReportingEmployeeAB_tokenised_dropdown_AML__DNB_CreateCase_select_tokenised_chosen"
    And I enter value: "Institution" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    And I am getting Case ID from main content on Case Details Page
    And I logout from application

  @DNBPLATMIG-761
  @DNBPLATMIG-477
  Scenario: [DNBPLATMIG-761][DNBPLATMIG-477] Validating a case created from an alert- toolbar button
    When I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I run test for following jira stories: "DNBPLATMIG-529"
    Then I see value: "09/08/2019" in date field: "DUE_DATE"
    When I run test for following jira stories: "DNBPLATMIG-780,DNBPLATMIG-740"
    Then I assert that value: "Default" is selected in dropdown list with name: "CASE_RISK"
    When I select value: "Low" from dropdown list with name: "CASE_RISK"
    And I click button with label: "Update Case Details"
    Then I assert that value: "Low" is selected in dropdown list with name: "CASE_RISK"
    And I run test for following jira stories: "DNBPLATMIG-387,DNBPLATMIG-390"
    Then I see value: "Test test" in text field: "CASE_NARRATIVE"
    When I run test for following jira stories: "DNBPLATMIG-529,DNBPLATMIG-477,DNBPLATMIG-394,DNBPLATMIG-762,DNBPLATMIG-394,DNBPLATMIG-400,DNBPLATMIG-611,DNBPLATMIG-739,DNBPLATMIG-398"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                                    |
      | AML - Suspicious Activity     | pairRight fieldspan_AML__TypeSubType                          |
      | BA86763                       | pairRight fieldspan_DNB_AML_Case_ReportingEmployeeAB          |
      | Hanne Ness ÅseVibstad Dødsbo  | pairRight fieldspan_DNB_AML_Case_ReportingEmplName            |
      | 000018                        | pairRight pairRight fieldspan_DNB_AML_Case_ReportingBranch_ID |
      | BRANCH 0018                   | pairRight fieldspan_DNB_AML_Case_ReportingBranchName          |
      | Institution                   | pairRight fieldspan_DNB_AML_Case_ReportingExternalInst        |
      | Further Investigation on Case | pairRight fieldspan_AML__CaseReasonResourceKey                |
    And I logout from application

    # From an alert- Link to New Case

  @DNBPLATMIG-761
  @DNBPLATMIG-477
  Scenario: [DNBPLATMIG-761][DNBPLATMIG-477] From an alert- Link to New Case - Case validation
    When I create new Alert with alertDescription: "Test for case1", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I am getting Alert ID from main content on Alert Details Page
    And I click AML Key Action button with label: "Link To New Case"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                        |
      | New Case                      | pairRight fieldspan_DNB_AML__CaseName_Edit        |
      | Further Investigation on Case | pairRight fieldspan_DNB_AML_CreateCase_CaseReason |
    And I assert that value: "AML - Manual" is selected in dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Cancel"
    And I logout from application

  @DNBPLATMIG-387
  @DNBPLATMIG-477
  @DNBPLATMIG-529
  @DNBPLATMIG-392
  @DNBPLATMIG-740
  @DNBPLATMIG-475
  @DNBPLATMIG-400
  @DNBPLATMIG-611
  @DNBPLATMIG-394
  @DNBPLATMIG-739
  @DNBPLATMIG-398
  @DNBPLATMIG-936
  Scenario: [DNBPLATMIG-936][DNBPLATMIG-398][DNBPLATMIG-739][DNBPLATMIG-394][DNBPLATMIG-611][DNBPLATMIG-761][DNBPLATMIG-477][DNBPLATMIG-529][DNBPLATMIG-392][DNBPLATMIG-740][DNBPLATMIG-475][DNBPLATMIG-400] From an alert- Link to New Case - Processing
    When I select menu option: "Group Work->All Alerts" to call screen
    And I am searching for an alert with a remembered id on All Alerts Page
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "Link To New Case"
    And I enter value: "Test test" to text field: "CASE_NARRATIVE"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I select value: "ØKOKRIM" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I enter value: "1234" to text field: "ALTERNATE_CASE_ID"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I enter value: "09/08/2019" to text field: "DUE_DATE"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from tokenized list with name: "DNB_AML_CreateCase_ReportingEmployeeAB_tokenised_dropdown_AML__DNB_CreateCase_select_tokenised_chosen"
    And I enter value: "Institution" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    And I am getting Case ID from main content on Case Details Page
    And I logout from application

  @DNBPLATMIG-392
  @DNBPLATMIG-740
  @DNBPLATMIG-780
  @DNBPLATMIG-387
  @DNBPLATMIG-390
  @DNBPLATMIG-400
  @DNBPLATMIG-611
  @DNBPLATMIG-739
  @DNBPLATMIG-398
  Scenario: [DNBPLATMIG-392][DNBPLATMIG-740][DNBPLATMIG-780][DNBPLATMIG-387][DNBPLATMIG-390][DNBPLATMIG-400][DNBPLATMIG-611][DNBPLATMIG-739][DNBPLATMIG-398] From an alert- Link to New Case - Updating Case Details
    When I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    Then I assert that value: "Default" is selected in dropdown list with name: "CASE_RISK"
    When I select value: "Low" from dropdown list with name: "CASE_RISK"
    And I click button with label: "Update Case Details"
    Then I assert that value: "Low" is selected in dropdown list with name: "CASE_RISK"
    And I logout from application

  @DNBPLATMIG-392
  @DNBPLATMIG-740
  @DNBPLATMIG-780
  @DNBPLATMIG-387
  @DNBPLATMIG-390
  @DNBPLATMIG-400
  @DNBPLATMIG-611
  @DNBPLATMIG-739
  @DNBPLATMIG-398
  Scenario: [DNBPLATMIG-392][DNBPLATMIG-740][DNBPLATMIG-780][DNBPLATMIG-387][DNBPLATMIG-390][DNBPLATMIG-400][DNBPLATMIG-611][DNBPLATMIG-739][DNBPLATMIG-398] From an alert- Link to New Case - Validation
    When I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                                    |
      | AML - Suspicious Activity     | pairRight fieldspan_AML__TypeSubType                          |
      | BA86763                       | pairRight fieldspan_DNB_AML_Case_ReportingEmployeeAB          |
      | Hanne Ness ÅseVibstad Dødsbo  | pairRight fieldspan_DNB_AML_Case_ReportingEmplName            |
      | 000018                        | pairRight pairRight fieldspan_DNB_AML_Case_ReportingBranch_ID |
      | BRANCH 0018                   | pairRight fieldspan_DNB_AML_Case_ReportingBranchName          |
      | Institution                   | pairRight fieldspan_DNB_AML_Case_ReportingExternalInst        |
      | Further Investigation on Case | pairRight fieldspan_AML__CaseReasonResourceKey                |
    And I see value: "Test test" in text field: "CASE_NARRATIVE"
    And I logout from application

  #From Customer - Create a new case on customer

  @DNBPLATMIG-761
    @DNBPLATMIG-477
    @DNBPLATMIG-797
    @DNBPLATMIG-987
    @DNBPLATMIG-529
  Scenario Outline: [DNBPLATMIG-761][DNBPLATMIG-477][DNBPLATMIG-797][DNBPLATMIG-987][DNBPLATMIG-529] From Customer - Create a new case on customer - validation case
    When I go to Customer with name: "<custName>"
    And I click icon button with hint: "Create a new AML case on Customer"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                        |
      | <caseName>                    | pairRight fieldspan_DNB_AML__CaseName_Edit        |
      | Further Investigation on Case | pairRight fieldspan_DNB_AML_CreateCase_CaseReason |
    And I assert that value: "AML - Manual" is selected in dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Cancel"
    And I logout from application

    Examples:
      | custName          | caseName           |
      | PATRICK CHINAMASA | CHINAMASA, PATRICK |

  @DNBPLATMIG-392
    @DNBPLATMIG-740
    @DNBPLATMIG-475
    @DNBPLATMIG-762
    @DNBPLATMIG-400
    @DNBPLATMIG-611
    @DNBPLATMIG-394
    @DNBPLATMIG-739
    @DNBPLATMIG-398
  Scenario Outline: [DNBPLATMIG-392][DNBPLATMIG-740][DNBPLATMIG-475][DNBPLATMIG-762][DNBPLATMIG-400][DNBPLATMIG-611][DNBPLATMIG-394][DNBPLATMIG-739][DNBPLATMIG-398] From Customer - Create a new case on customer - validation case
    When I go to Customer with name: "<custName>"
    And I click icon button with hint: "Create a new AML case on Customer"
    And I enter value: "Test test" to text field: "CASE_NARRATIVE"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Cash" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I select value: "Multiple cash deposits" from dropdown list with name: "DOM_REP_REASON_CODE"
    And I enter value: "1234" to text field: "ALTERNATE_CASE_ID"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I enter value: "09/08/2019" to text field: "DUE_DATE"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from tokenized list with name: "DNB_AML_CreateCase_ReportingEmployeeAB_tokenised_dropdown_AML__DNB_CreateCase_select_tokenised_chosen"
    And I enter value: "Institution" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    And I am getting Case ID from main content on Case Details Page
    And I logout from application

    Examples:
      | custName          |
      | PATRICK CHINAMASA |

  @DNBPLATMIG-392
  @DNBPLATMIG-740
  @DNBPLATMIG-780
  @DNBPLATMIG-387
  @DNBPLATMIG-390
  @DNBPLATMIG-400
  @DNBPLATMIG-611
  @DNBPLATMIG-739
  @DNBPLATMIG-398
  Scenario: [DNBPLATMIG-392][DNBPLATMIG-740][DNBPLATMIG-780][DNBPLATMIG-387][DNBPLATMIG-390][DNBPLATMIG-400][DNBPLATMIG-611][DNBPLATMIG-739][DNBPLATMIG-398] From an alert- Link to New Case - Updating Case Details
    When I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    Then I assert that value: "Default" is selected in dropdown list with name: "CASE_RISK"
    When I select value: "Low" from dropdown list with name: "CASE_RISK"
    And I click button with label: "Update Case Details"
    Then I assert that value: "Low" is selected in dropdown list with name: "CASE_RISK"
    And I logout from application

  @DNBPLATMIG-392
  @DNBPLATMIG-740
  @DNBPLATMIG-780
  @DNBPLATMIG-387
  @DNBPLATMIG-390
  @DNBPLATMIG-400
  @DNBPLATMIG-611
  @DNBPLATMIG-739
  @DNBPLATMIG-398
  Scenario: [DNBPLATMIG-392][DNBPLATMIG-740][DNBPLATMIG-780][DNBPLATMIG-387][DNBPLATMIG-390][DNBPLATMIG-400][DNBPLATMIG-611][DNBPLATMIG-739][DNBPLATMIG-398] From an alert- Link to New Case - Validation
    When I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                                    |
      | AML - Suspicious Activity     | pairRight fieldspan_AML__TypeSubType                          |
      | BA86763                       | pairRight fieldspan_DNB_AML_Case_ReportingEmployeeAB          |
      | Hanne Ness ÅseVibstad Dødsbo  | pairRight fieldspan_DNB_AML_Case_ReportingEmplName            |
      | 000018                        | pairRight pairRight fieldspan_DNB_AML_Case_ReportingBranch_ID |
      | BRANCH 0018                   | pairRight fieldspan_DNB_AML_Case_ReportingBranchName          |
      | Institution                   | pairRight fieldspan_DNB_AML_Case_ReportingExternalInst        |
      | Further Investigation on Case | pairRight fieldspan_AML__CaseReasonResourceKey                |
    And I see value: "Test test" in text field: "CASE_NARRATIVE"
    And I logout from application

    #From Customer- Link to New AML Case

  @DNBPLATMIG-761
    @DNBPLATMIG-477
    @DNBPLATMIG-797
    @DNBPLATMIG-987
  Scenario Outline: [DNBPLATMIG-761][DNBPLATMIG-477][DNBPLATMIG-797][DNBPLATMIG-987] From Customer- Link to New AML Case
    When I go to Customer with name: "<custName>"
    And I click arrow icon button with hint: "MainActionButton" and choose text link: "Link to New AML Case"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                        |
      | <caseName>                    | pairRight fieldspan_DNB_AML__CaseName_Edit        |
      | Further Investigation on Case | pairRight fieldspan_DNB_AML_CreateCase_CaseReason |
    And I assert that value: "AML - Manual" is selected in dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Cancel"
    And I logout from application

    Examples:
      | custName          | caseName           |
      | ABDELGHANI MAZUTI | MAZUTI, ABDELGHANI |

  @DNBPLATMIG-392
    @DNBPLATMIG-740
    @DNBPLATMIG-475
    @DNBPLATMIG-762
    @DNBPLATMIG-400
    @DNBPLATMIG-611
    @DNBPLATMIG-394
    @DNBPLATMIG-739
    @DNBPLATMIG-398
  Scenario Outline: [DNBPLATMIG-392][DNBPLATMIG-740][DNBPLATMIG-475][DNBPLATMIG-762][DNBPLATMIG-400][DNBPLATMIG-611][DNBPLATMIG-394][DNBPLATMIG-739][DNBPLATMIG-398] From Customer - Create a new case on customer - Link to a new case
    When I go to Customer with name: "<custName>"
    And I click arrow icon button with hint: "MainActionButton" and choose text link: "Link to New AML Case"
    And I enter value: "Test test" to text field: "CASE_NARRATIVE"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Cash" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I select value: "Multiple cash deposits" from dropdown list with name: "DOM_REP_REASON_CODE"
    And I enter value: "1234" to text field: "ALTERNATE_CASE_ID"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I enter value: "09/08/2019" to text field: "DUE_DATE"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from tokenized list with name: "DNB_AML_CreateCase_ReportingEmployeeAB_tokenised_dropdown_AML__DNB_CreateCase_select_tokenised_chosen"
    And I enter value: "Institution" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    And I am getting Case ID from main content on Case Details Page
    And I logout from application

    Examples:
      | custName          |
      | ABDELGHANI MAZUTI |


  @DNBPLATMIG-392
  @DNBPLATMIG-740
  @DNBPLATMIG-780
  @DNBPLATMIG-387
  @DNBPLATMIG-390
  @DNBPLATMIG-400
  @DNBPLATMIG-611
  @DNBPLATMIG-739
  @DNBPLATMIG-398
  Scenario: [DNBPLATMIG-392][DNBPLATMIG-740][DNBPLATMIG-780][DNBPLATMIG-387][DNBPLATMIG-390][DNBPLATMIG-400][DNBPLATMIG-611][DNBPLATMIG-739][DNBPLATMIG-398] From an alert- Link to New Case - Validation
    When I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                                    |
      | AML - Suspicious Activity     | pairRight fieldspan_AML__TypeSubType                          |
      | BA86763                       | pairRight fieldspan_DNB_AML_Case_ReportingEmployeeAB          |
      | Hanne Ness ÅseVibstad Dødsbo  | pairRight fieldspan_DNB_AML_Case_ReportingEmplName            |
      | 000018                        | pairRight pairRight fieldspan_DNB_AML_Case_ReportingBranch_ID |
      | BRANCH 0018                   | pairRight fieldspan_DNB_AML_Case_ReportingBranchName          |
      | Institution                   | pairRight fieldspan_DNB_AML_Case_ReportingExternalInst        |
      | Further Investigation on Case | pairRight fieldspan_AML__CaseReasonResourceKey                |
    And I see value: "Test test" in text field: "CASE_NARRATIVE"
    And I logout from application

#  @DNBPLATMIG-761
#  @DNBPLATMIG-477
#  @DNBPLATMIG-797
#  Scenario:  Create Case in one window - Check that every basic information are include in one window "Create case" landing page (from Transaction- Create a new case)"
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Back Office->Transactions" to call screen
#    And I enter value: "TXN-NUM-10-20090105" to text field: "SOURCE_TXN_NUM"
#    And I enter value: "07/01/2020" to text field: "TRANSACTION_DATE_TO"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "SOURCE_TXN_NUM" in section name: "List View"
#    And I click element with label: "Cases"
#    And I click icon button with hint: "Create a new Case on this transaction"
#    And I see value: "SAJA, SAJA" in field: "CASE_NAME"
#    And I enter value: "Test test" to text field: "CASE_NARRATIVE"
#    When I run test for following jira stories: "DNBPLATMIG-529"
#    And I see value: "AML - Manual" in field: "DOMAIN_ID"
#    When I run test for following jira stories: "DNBPLATMIG-392"
#    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
#    And I select value: "Cash" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
#    When I run test for following jira stories: "DNBPLATMIG-740"
#    And I enter value: "1234" to text field: "ALTERNATE_CASE_ID"
#    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
#    When I run test for following jira stories: "DNBPLATMIG-475,DNBPLATMIG-762"
#    And I see value: "Further Investigation on Case" in field: "REASONS_FOR_SUSPICIONS_DESC"
#    And I select value: "Multiple cash deposits" from dropdown list with name: "DOM_REP_REASON_CODE"
#    And I enter value: "09/08/2019" to text field: "DUE_DATE"
#    And I see value: "Further Investigation on Case" in field: "REASONS_FOR_SUSPICIONS_DESC"
#    When I run test for following jira stories: "DNBPLATMIG-400,DNBPLATMIG-611,DNBPLATMIG-394,DNBPLATMIG-739,DNBPLATMIG-398"
#    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
#    And I enter value: "Institution" to text field: "DNB_REPORTING_EXTERNAL_INST"
#    And I click button with label: "Save"
#    When I run test for following jira stories: "DNBPLATMIG-987"
#    And I see value: "SAJA, SAJA" in field: "CASE_NAME"
#    When I run test for following jira stories: "DNBPLATMIG-392"
#    And I see value: "AML - Suspicious Activity" in field: "DOMAIN_CODE"
#    When I run test for following jira stories: "DNBPLATMIG-740,DNBPLATMIG-780"
#    And I see value: "Default" in dropdown list with name: "CASE_RISK"
#    And I select value: "Low" from dropdown list with name: "CASE_RISK"
#    And I click button with label: "Update Case Details"
#    When I run test for following jira stories: "DNBPLATMIG-387,DNBPLATMIG-390"
#    And I see value: "Test test" in field: "CASE_NARRATIVE"
#    When I run test for following jira stories: "DNBPLATMIG-400,DNBPLATMIG-611,DNBPLATMIG-739,DNBPLATMIG-398"
#    And I see value: "BA86763" in field: "DNB_REPORTING_EMPLOYEE"
#    And I see value: "Hanne Ness ÅseVibstad Dødsbo" in field: "DNB_REPORTING_EMPL_NAME"
#    And I see value: "000018" in field: "DNB_REPORTING_BRANCH"
#    And I see value: "BRANCH 0018" in field: "DNB_REPORTING_BRANCH_NAME"
#    When I run test for following jira stories: "DNBPLATMIG-394"
#    And I see value: "Institution" in field: "DNB_REPORTING_EXTERNAL_INST"
#    When I run test for following jira stories: "DNBPLATMIG-394,DNBPLATMIG-762"
#    And I see value: "Further Investigation on Case" in field: "REASON_RESOURCE_KEY"
#    And I logout from application
#    Then I am on login page

#  @DNBPLATMIG-761
#  @DNBPLATMIG-477
#  @DNBPLATMIG-797
#  Scenario:  Create Case in one window - Check that every basic information are include in one window "Create case" landing page (from Transaction- Link To New AML Case)"
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Back Office->Transactions" to call screen
#    And I enter value: "TXN-NUM-10-20090105" to text field: "SOURCE_TXN_NUM"
#    And I enter value: "07/01/2020" to text field: "TRANSACTION_DATE_TO"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "SOURCE_TXN_NUM" in section name: "List View"
#    And I click element with label: "Cases"
#    And I click arrow icon button with hint: "MainActionButton" and choose text link: "Link to New AML Case"
#    And I see value: "SAJA, SAJA" in field: "CASE_NAME"
#    And I enter value: "Test test" to text field: "CASE_NARRATIVE"
#    When I run test for following jira stories: "DNBPLATMIG-529"
#    And I see value: "AML - Manual" in field: "DOMAIN_ID"
#    When I run test for following jira stories: "DNBPLATMIG-392"
#    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
#    And I select value: "Cash" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
#    When I run test for following jira stories: "DNBPLATMIG-740"
#    And I enter value: "1234" to text field: "ALTERNATE_CASE_ID"
#    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
#    When I run test for following jira stories: "DNBPLATMIG-475,DNBPLATMIG-762"
#    And I see value: "Further Investigation on Case" in field: "REASONS_FOR_SUSPICIONS_DESC"
#    And I select value: "Multiple cash deposits" from dropdown list with name: "DOM_REP_REASON_CODE"
#    And I enter value: "09/08/2019" to text field: "DUE_DATE"
#    And I see value: "Further Investigation on Case" in field: "REASONS_FOR_SUSPICIONS_DESC"
#    When I run test for following jira stories: "DNBPLATMIG-400,DNBPLATMIG-611,DNBPLATMIG-394,DNBPLATMIG-739,DNBPLATMIG-398"
#    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
#    And I enter value: "Institution" to text field: "DNB_REPORTING_EXTERNAL_INST"
#    And I click button with label: "Save"
#    When I run test for following jira stories: "DNBPLATMIG-987"
#    And I see value: "SAJA, SAJA" in field: "CASE_NAME"
#    When I run test for following jira stories: "DNBPLATMIG-392"
#    And I see value: "AML - Suspicious Activity" in field: "DOMAIN_CODE"
#    When I run test for following jira stories: "DNBPLATMIG-740,DNBPLATMIG-780"
#    And I see value: "Default" in dropdown list with name: "CASE_RISK"
#    And I select value: "Low" from dropdown list with name: "CASE_RISK"
#    And I click button with label: "Update Case Details"
#    When I run test for following jira stories: "DNBPLATMIG-387,DNBPLATMIG-390"
#    And I see value: "Test test" in field: "CASE_NARRATIVE"
#    When I run test for following jira stories: "DNBPLATMIG-400,DNBPLATMIG-611,DNBPLATMIG-739,DNBPLATMIG-398"
#    And I see value: "BA86763" in field: "DNB_REPORTING_EMPLOYEE"
#    And I see value: "Hanne Ness ÅseVibstad Dødsbo" in field: "DNB_REPORTING_EMPL_NAME"
#    And I see value: "000018" in field: "DNB_REPORTING_BRANCH"
#    And I see value: "BRANCH 0018" in field: "DNB_REPORTING_BRANCH_NAME"
#    When I run test for following jira stories: "DNBPLATMIG-394"
#    And I see value: "Institution" in field: "DNB_REPORTING_EXTERNAL_INST"
#    When I run test for following jira stories: "DNBPLATMIG-394,DNBPLATMIG-762"
#    And I see value: "Further Investigation on Case" in field: "REASON_RESOURCE_KEY"
#    And I logout from application
#    Then I am on login page
