@all
@aml_Prerequirements

  # Feature file dedicated for sending messages related to package AML. Sometimes there is a test fail,
  # because application doesn't process message before next scenario starts. This feature file's goal is preventing
  # such situations

Feature: AML - prerequirements

  Background:
    Given I open environment

    @aml_CreateAlert
  Scenario Outline: Create alert
    When I log into application by login: "<user>" and password: "<password>"
    And I create new Alert with alertDescription: "<description>", type: "<type>", organizationUnit: "<orgUnit>", score: "99"
    And I logout from application
#Dissable users that shouldn't be able to create alerts
    Examples:
      | user                           | password  | description       | type                      | orgUnit        |
#      | dnb_aml_analyst                | Password1 | DNBPLATMIG-787    | AML - Manual              | Norway Eiendom |
#      | dnb_aml_analyst                | Password1 | DNBPLATMIG-787    | AML - Manual              | Norway Eiendom |
#      | dnb_norwegian_aml_controller   | Password1 | DNBPLATMIG-2856   | AML - Suspicious Activity | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-389    | AML - Manual              | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-1051   | AML - Suspicious Activity | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-529    | AML - Manual              | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-760-1  | AML - Manual              | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-760-2  | AML - Manual              | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-760-3  | AML - Manual              | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-1115   | AML - Suspicious Activity | Norway LC      |
#      | dnb_norwegian_aml_investigator | Password1 | DNBPLATMIG-493    | AML - Manual              | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-1068-1 | AML - Suspicious Activity | Norway LC      |
      | admin                          | password  | DNBPLATMIG-1068-2 | AML - Suspicious Activity | Norway LC      |
#      | dnb_aml_uk_invest              | Password1 | DNBPLATMIG-486    | AML - Manual              | UK SME         |
      | admin                          | password  | DNBPLATMIG-2945   | AML - Manual              | Norway Eiendom |

  @aml_CreateCase
  Scenario Outline: Create case
    When I log into application by login: "<user>" and password: "<password>"
    And I create new Case with alternate identifier: "<altID>", type: "<type>", organizationUnit: "<orgUnit>"
    And I logout from application

    Examples:
      | user              | password  | altID           | type                      | orgUnit        |
      | admin             | password  | DNBPLATMIG-613  | AML - Manual              | Norway Eiendom |
      | admin             | password  | DNBPLATMIG-1012 | AML - Manual              | Norway Eiendom |
      | admin             | password  | DNBPLATMIG-1051 | AML - Suspicious Activity | Norway Eiendom |
      | admin             | password  | DNBPLATMIG-1080 | AML - External Employee   | UK LC          |
      | dnb_aml_uk_invest | Password1 | DNBPLATMIG-1080 | AML - External            | UK LC          |
      | admin             | password  | DNBPLATMIG-980  | AML - Suspicious Activity | Norway LC      |
      | admin             | password  | DNBPLATMIG-917  | AML - Manual              | Norway Eiendom |
      | admin             | password  | DNBPLATMIG-954  | AML - Suspicious Activity | Norway LC      |
      | admin             | password  | DNBPLATMIG-1694 | AML - Suspicious Activity | Norway Eiendom |
      | user_case_all_dom | Password1 | DNBPLATMIG-2847 | AML - Manual              | Norway Eiendom |

  @aml_CreateMinorGroup
  Scenario Outline: Create Minor Group
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "My Work->My Minor Groups->Create Minor Group" to call screen
    And I enter value: "<value>" to text field: "NAME"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<orgUnit>" from dropdown list with name: "ORGUNIT"
    And I enter value: "<description>" to text field: "DESCRIPTION"
    And I click button with label: "Save"
    And I logout from application

    Examples:
      | user  | password | value                                    | domain                  | orgUnit        | description                             |
      | admin | password | Test AML - External Employee Minor Group | AML - External Employee | Norway Eiendom | DNBPLATMIG-2934 AML - External Employee |
      | admin | password | Test AML - External Minor Group          | AML - External          | Norway Eiendom | DNBPLATMIG-2934 AML - External          |