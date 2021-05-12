#@all
@ignore
@REVIEW_ME
@common
@P1
@AltinnPermissionCDD_ODD
Feature: [CDD][P1] Altinn Permissions CDD and ODD

  Background:
    Given I open environment

  @DNBPLATMIG-2400
  Scenario: Norwegian groups: CDD Case Write Access
    When I log into application by login: "test_nor_cddcase" and password: "Password1"
    And I create new AML Case with narrativeCase: "Test", type: "CDD - Customer Acceptance", organizationUnit: "Norway Eiendom"
#  I do not see button with label: "Report to Regulator"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
#    When I link Case to New Customer as Main Subject with customerId: "19501050000"
#    And I link Case to New Customer with customer id: "23501050000"
    And I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
#    And I click icon button with hint: "Link an account to the Case"
#    And I enter value: "REFACCTEST19320090105" to text field: "ACCOUNT_SOURCE_REF_ID"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "ACCOUNT_SOURCE_REF_ID" in section name: "Matching Accounts"
#    And I click icon button with hint: "Account Role", in row: "1" in field " ACCOUNT_ROLE" in section name: "Accounts"
#    And I select value: "Prokura" from dropdown list with name: "ACCOUNT_ROLE"
#    And I click element by id: "Save"
#    And I click icon button with hint: "Person/Org Number", in row: "1" in field " PERSON_ORG_NAME" in section name: "Accounts"
#    And I select first value from dropdown list with name: "PERSON_ORG_NAME"
#    And I click element by id: "Save"
#    And I click on link with text: "Case Details"
    And I create Altinn Report with caseReasons: "Annet"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Activities"
#    And I click icon button with hint: "Add Activity to Altinn Case"
#    And I select first value from dropdown list with name: "ACT_PERS_ORG_NUM"
#    And I select first value from dropdown list with name: "ACT_ACCOUNT_NUMBER"
#    And I select value: "Nei" from dropdown list with name: "ACTIVITY_CARRIED_OUT"
#    And I enter value: "01/01/2020" to text field: "ACT_DATE"
#    And I select value: "Annet" from dropdown list with name: "ACT_GROUP"
#    And I select value: "Annet: Annet" from dropdown list with name: "ACT_TYPE"
#    And I enter value: "Test" to text field: "ACT_DESCRIPTION"
#    And I click button with label: "Save"
#    And I go to Add Altinn Entity Link
#    And I select value: "19501050000 - JABALI, ABDERRAHMANE" from dropdown list with name: "PO_SELECTED_NUMBER_A"
#    And I select value: "23501050000 - RARRBO, AHMED HOSNI" from dropdown list with name: "PO_SELECTED_NUMBER_B"
#    And I click button with label: "Save and Continue"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2400
  Scenario: Norwegian groups: CDD Case Write Access
    When I log into application by login: "test_nor_oddcase" and password: "Password1"
    And I create new AML Case with narrativeCase: "Test", type: "CDD - ODD", organizationUnit: "Norway Eiendom"
#  I do not see button with label: "Report to Regulator"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
#    When I link Case to New Customer as Main Subject with customerId: "19501060000"
#    And I link Case to New Customer with customer id: "26601050000"
#    And I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
#    And I click icon button with hint: "Link an account to the Case"
#    And I enter value: "REFACCTEST19520090105" to text field: "ACCOUNT_SOURCE_REF_ID"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "ACCOUNT_SOURCE_REF_ID" in section name: "Matching Accounts"
#    And I click icon button with hint: "Account Role", in row: "1" in field " ACCOUNT_ROLE" in section name: "Accounts"
#    And I select value: "Prokura" from dropdown list with name: "ACCOUNT_ROLE"
#    And I click element by id: "Save"
#    And I click icon button with hint: "Person/Org Number", in row: "1" in field " PERSON_ORG_NAME" in section name: "Accounts"
#    And I select first value from dropdown list with name: "PERSON_ORG_NAME"
#    And I click element by id: "Save"
#    And I click on link with text: "Case Details"
    And I create Altinn Report with caseReasons: "Annet"
#    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Activities"
#    And I click icon button with hint: "Add Activity to Altinn Case"
#    And I select first value from dropdown list with name: "ACT_PERS_ORG_NUM"
#    And I select first value from dropdown list with name: "ACT_ACCOUNT_NUMBER"
#    And I select value: "Nei" from dropdown list with name: "ACTIVITY_CARRIED_OUT"
#    And I enter value: "01/01/2020" to text field: "ACT_DATE"
#    And I select value: "Annet" from dropdown list with name: "ACT_GROUP"
#    And I select value: "Annet: Annet" from dropdown list with name: "ACT_TYPE"
#    And I enter value: "Test" to text field: "ACT_DESCRIPTION"
#    And I click button with label: "Save"
#    And I go to Add Altinn Entity Link
#    And I select value: "19501050000 - JABALI, ABDERRAHMANE" from dropdown list with name: "PO_SELECTED_NUMBER_A"
#    And I select value: "19501060000 - JABALI, ABDERRAHMANE" from dropdown list with name: "PO_SELECTED_NUMBER_B"
#    And I click button with label: "Save and Continue"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2400
  Scenario: Non Norwegian groups: CDD Case Write Access
    When I log into application by login: "test_non_nor_oddcase" and password: "Password1"
    And I create new AML Case with narrativeCase: "Test", type: "CDD - ODD", organizationUnit: "Chile LC"
#  I see button with label: "Report to Regulator"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NON_NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Report to Regulator"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NON_NORWEGIAN_REPORTED.ACTIONS"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I click Key Action button with label: "Report to Regulator"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see section with name: "Reported and Closed"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2400
  Scenario: Non Norwegian groups: ODD Case Write Access
    When I log into application by login: "test_non_nor_Cddcase" and password: "Password1"
    And I create new AML Case with narrativeCase: "Test", type: "CDD - Customer Acceptance", organizationUnit: "Chile LC"
#  I see button with label: "Report to Regulator"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NON_NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I click Key Action button with label: "Report to Regulator"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NON_NORWEGIAN_REPORTED.ACTIONS"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I click Key Action button with label: "Report to Regulator"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click Key Action button with label: "Close"
    And I click button with label: "Save"
    And I see section with name: "Reported and Closed"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2281
  Scenario: "Report to Regulator" should not be visible for non norwegian Org_untit
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I create new AML Case with narrativeCase: "Test", type: "CDD - Customer Acceptance", organizationUnit: "Norway Markets "
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application
    Then I am on login page