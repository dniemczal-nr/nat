#mvn clean verify -Dtags="@CheckStatusChangeAfterQAReviewActionFoUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases
@P3
  
Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment

  @AML_CASE_WORKFLOW_ACTION_14
  @CheckStatusChangeAfterQAReviewActionFoUserWithPermission
  Scenario Outline: Checking if case can update status after automatic cron action for users with permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I am clicking on Case Name to see Case Details
    And I select key action type: "Store as Not Suspicious" depending on the status "<status>"
    And I enter the comment on Action Comment Section for action "Store as Not Suspicious" on Case Details Page
    And I am getting Case ID from main content
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Case QA" without open Supplementary Attributes Section
    Then I assert that Case with correct ID is displayed
    When I am on Main Menu
    Then I am logging out

    Examples:
      | user        | status                     |
      | admin       | Proposed as Not Suspicious |
#      | admin       | Proposed as Suspicious     |
#      | aml_officer | Proposed as Not Suspicious |
#      | aml_officer | Proposed as Suspicious     |


  @AML_CASE_WORKFLOW_ACTION_14
  @CheckStatusChangeAfterQAReviewActionFoUserWithoutPermissionBusinessGroup
  Scenario Outline: Checking if case can update status after automatic cron action for users without permissions from business group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page
    And I am logging out

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AML_CASE_WORKFLOW_ACTION_14
  @CheckStatusChangeAfterQAReviewActionFoUserWithoutPermissionOtherGroup
  Scenario Outline: Checking if case not update status after automatic cron action for users without permissions from others group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" on All Cases Page
    And I am clicking on Case Name to see Case Details
    Then I am not able to select key action type: "Store as Not Suspicious"
    When I am on Main Menu
    Then I am logging out

    Examples:
      | user                    | status                     |
      | aml_analyst             | Proposed as Suspicious     |
      | aml_analyst             | Proposed as Not Suspicious |
      | aml_governance          | Proposed as Suspicious     |
      | aml_governance          | Proposed as Not Suspicious |
      | reviewer                | Proposed as Suspicious     |
      | reviewer                | Proposed as Not Suspicious |
      | aml_governance2         | Proposed as Suspicious     |
      | aml_governance2         | Proposed as Not Suspicious |
      | group_delegate          | Proposed as Suspicious     |
      | group_delegate          | Proposed as Not Suspicious |
      | quality_assurance       | Proposed as Suspicious     |
      | quality_assurance       | Proposed as Not Suspicious |
      | quality_assurance_local | Proposed as Suspicious     |
      | quality_assurance_local | Proposed as Not Suspicious |