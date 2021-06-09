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
    And I create Altinn Report with caseReasons: "Annet"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Activities"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2400
  Scenario: Norwegian groups: ODD Case Write Access
    When I log into application by login: "test_nor_oddcase" and password: "Password1"
    And I create new AML Case with narrativeCase: "Test", type: "CDD - ODD", organizationUnit: "Norway Eiendom"
#  I do not see button with label: "Report to Regulator"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I create Altinn Report with caseReasons: "Annet"
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_ALTINN_REVIEW.ACTIONS"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Activities"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2400
  Scenario: Non Norwegian groups: ODD Case Write Access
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
    And I see section with name: "Reported and Closed: Key Actions"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2400
  Scenario: Non Norwegian groups: ODD Case Write Access
    When I log into application by login: "test_non_nor_cddcase" and password: "Password1"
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
    And I see section with name: "Reported and Closed: Key Actions"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2281
  Scenario: "Report to Regulator" should not be visible for non norwegian Org_untit
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I create new AML Case with narrativeCase: "Test", type: "CDD - Customer Acceptance", organizationUnit: "Norway Markets "
    Then I see workflow actions specified by configuration parameter: "WORKFLOW.CDD_ODD.CASE.STATUS.NORWEGIAN_UNDER_INVESTIGATION.ACTIONS"
    And I logout from application
    Then I am on login page
