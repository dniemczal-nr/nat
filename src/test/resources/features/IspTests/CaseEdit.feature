#mvn clean verify -Dtags="@EditCaseForUserWithPermissionOtherGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases
@P3


Feature: Create Case Per User

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_7
  @EditCaseForUserWithPermission
  Scenario Outline: Checking if user with permissions can edit Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I am clicking on Case Name to see Case Details
    And I am updating description area with text on Case Details Page
    Then I assert that description area contains text entered during the edition on Case Details Page
    When I am on Main Menu
    Then I am logging out

    Examples:
      | user        | status                     |
      | admin       | Under Investigation        |
      | admin       | Case QA                    |
      | admin       | Proposed as Not Suspicious |
      | admin       | Proposed as Suspicious     |
      | admin       | Awaiting Information       |
      | aml_analyst | Under Investigation        |
      | aml_analyst | Case QA                    |
      | aml_analyst | Proposed as Not Suspicious |
      | aml_analyst | Proposed as Suspicious     |
      | aml_analyst | Awaiting Information       |
      | aml_officer | Under Investigation        |
      | aml_officer | Case QA                    |
      | aml_officer | Proposed as Not Suspicious |
      | aml_officer | Proposed as Suspicious     |
      | aml_officer | Awaiting Information       |


  @AML_CASE_WORKFLOW_ACTION_7
  @EditCaseForUserWithPermissionBusinessGroup
  Scenario Outline: Checking if user without permissions can edit Case - business group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page
    And I am logging out

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_CASE_WORKFLOW_ACTION_7
  @EditCaseForUserWithPermissionOtherGroup
  Scenario Outline: CChecking if user without permissions can edit Case - other group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I am clicking on Case Name to see Case Details
    Then I assert that there is no Update Case Details Button on Case Details Page
    When I am on Main Menu
    Then I am logging out

    Examples:
      | user                    | status                     |
      | aml_governance          | Under Investigation        |
      | aml_governance          | Case QA                    |
      | aml_governance          | Proposed as Not Suspicious |
      | aml_governance          | Proposed as Suspicious     |
      | aml_governance          | Awaiting Information       |
      | reviewer                | Under Investigation        |
      | reviewer                | Case QA                    |
      | reviewer                | Proposed as Not Suspicious |
      | reviewer                | Proposed as Suspicious     |
      | reviewer                | Awaiting Information       |
      | aml_governance2         | Under Investigation        |
      | aml_governance2         | Case QA                    |
      | aml_governance2         | Proposed as Not Suspicious |
      | aml_governance2         | Proposed as Suspicious     |
      | aml_governance2         | Awaiting Information       |
      | group_delegate          | Under Investigation        |
      | group_delegate          | Case QA                    |
      | group_delegate          | Proposed as Not Suspicious |
      | group_delegate          | Proposed as Suspicious     |
      | group_delegate          | Awaiting Information       |
      | quality_assurance       | Under Investigation        |
      | quality_assurance       | Case QA                    |
      | quality_assurance       | Proposed as Not Suspicious |
      | quality_assurance       | Proposed as Suspicious     |
      | quality_assurance       | Awaiting Information       |
      | quality_assurance_local | Under Investigation        |
      | quality_assurance_local | Case QA                    |
      | quality_assurance_local | Proposed as Not Suspicious |
      | quality_assurance_local | Proposed as Suspicious     |
      | quality_assurance_local | Awaiting Information       |