@all
@smoke
@P2
@Smoke_CreateNewCasePageValidation
Feature: Smoke - Create New Case validation

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

    @DNBPLATMIG-475
  @DNBPLATMIG-477
  @DNBPLATMIG-761
  @DNBPLATMIG-687
    @DNBPLATMIG-2946
  Scenario: [DNBPLATMIG-477][DNBPLATMIG-761][DNBPLATMIG-687][DNBPLATMIG-2946] Create New Case Page from My Work->My Cases->Create AML Case
    When I select menu option: "My Work->My Cases->Create AML Case" to call screen
    And I select value: "AML - Employee" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Norway PB" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Norway PM" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "ØKOKRIM" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I enter value: "DNBES-16" to text field: "ALTERNATE_CASE_ID"
    And I enter value: "DNBES-16" to text field: "CASE_NARRATIVE"
    And I enter value: "Internal" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from tokenized list with name: "DNB_AML_CreateCase_ReportingEmployeeAB"
    And I click on tab with label: "Save"
    And I logout from application

  @DNBPLATMIG-529
  @DNBPLATMIG-761
  @DNBPLATMIG-477
  Scenario: [DNBPLATMIG-761][DNBPLATMIG-477] Validating Create New Case Page from an alert- toolbar button
    When I create new Alert with alertDescription: "Test for case", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I click icon button with hint: "Create New Case"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                        |
      | New Case                      | pairRight fieldspan_DNB_AML__CaseName_Edit        |
      | Further Investigation on Case | pairRight fieldspan_DNB_AML_CreateCase_CaseReason |
    Then I assert that value: "AML - Manual" is selected in dropdown list with name: "DOMAIN_ID"
    When I click button with label: "Cancel"
    And I logout from application


  @DNBPLATMIG-761
  @DNBPLATMIG-477
  Scenario: [DNBPLATMIG-761][DNBPLATMIG-477] From an alert- Link to New Case - Case validation
    When I create new Alert with alertDescription: "Test for case1", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I click AML Key Action button with label: "Link To New Case"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                        |
      | New Case                      | pairRight fieldspan_DNB_AML__CaseName_Edit        |
      | Further Investigation on Case | pairRight fieldspan_DNB_AML_CreateCase_CaseReason |
    And I assert that value: "AML - Manual" is selected in dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Cancel"
    And I logout from application

  @DNBPLATMIG-761
    @DNBPLATMIG-477
    @DNBPLATMIG-797
    @DNBPLATMIG-987
    @DNBPLATMIG-529
  Scenario Outline: [DNBPLATMIG-761][DNBPLATMIG-477][DNBPLATMIG-797][DNBPLATMIG-987][DNBPLATMIG-529] From Customer - Create a new case on customer - validation case
    When I go to Customer with name: "<custName>"
    And I click icon button with hint: "Create a new AML case on Customer"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                               |
      | <caseName>                    | pairRight fieldspan_DNB_AML_CreateCaseTC_CaseName_Edit   |
      | Further Investigation on Case | pairRight fieldspan_DNB_AML_CreateCaseTC_CaseReason_Desc |
    When I click button with label: "Cancel"
    And I logout from application

    Examples:
      | custName          | caseName           |
      | PATRICK CHINAMASA | CHINAMASA, PATRICK |

  @DNBPLATMIG-761
    @DNBPLATMIG-477
    @DNBPLATMIG-797
    @DNBPLATMIG-987
  Scenario Outline: [DNBPLATMIG-761][DNBPLATMIG-477][DNBPLATMIG-797][DNBPLATMIG-987] From Customer- Link to New AML Case
    When I go to Customer with name: "<custName>"
    And I click arrow icon button with hint: "MainActionButton" and choose text link: "Link to New AML Case"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                               |
      | <caseName>                    | pairRight fieldspan_DNB_AML_CreateCaseTC_CaseName_Edit   |
      | Further Investigation on Case | pairRight fieldspan_DNB_AML_CreateCaseTC_CaseReason_Desc |
    When I click button with label: "Cancel"
    And I logout from application

    Examples:
      | custName          | caseName           |
      | ABDELGHANI MAZUTI | MAZUTI, ABDELGHANI |