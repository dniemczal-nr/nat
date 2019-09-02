#mvn clean verify -Dtags="@CheckStatusChangeAfterQAReviewActionFoUserWithoutPermissionOtherGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases


Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment

  @CheckStatusChangeAfterQAReviewActionFoUserWithPermission
  Scenario Outline: Checking if user can change case status depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>"
    And I am clicking on Case Name to see Case Details
    And I select key action type: "Store as Not Suspicious" depending on the status "<status>"
    And I enter the comment on Action Comment Section for action "Store as Not Suspicious"
    And I am getting Case ID from main content
    And I am sleeping 180 seconds to let crone working
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Case QA" without open Supplementary Attributes Section
    And I am searching Case with correct ID
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user        | status                     |
      | admin       | Proposed as Not Suspicious |
      | admin       | Proposed as Suspicious     |
      | aml_officer | Proposed as Not Suspicious |
      | aml_officer | Proposed as Suspicious     |



  @CheckStatusChangeAfterQAReviewActionFoUserWithoutPermissionBusinessGroup
  Scenario Outline: Checking if user can change case status depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I not able to access all cases as business group
    Then I am logging out

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @CheckStatusChangeAfterQAReviewActionFoUserWithoutPermissionOtherGroup
  Scenario Outline: Checking if user can change case status depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>"
    And I am clicking on Case Name to see Case Details
    Then And I not able to select key action type: "Store as Not Suspicious"
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user              | status                     |
      | aml_analyst       | Proposed as Suspicious     |
      | aml_analyst       | Proposed as Not Suspicious |
      | aml_governance    | Proposed as Suspicious     |
      | aml_governance    | Proposed as Not Suspicious |
      | reviewer          | Proposed as Suspicious     |
      | reviewer          | Proposed as Not Suspicious |
      | aml_governance2   | Proposed as Suspicious     |
      | aml_governance2   | Proposed as Not Suspicious |
      | group_delegate    | Proposed as Suspicious     |
      | group_delegate    | Proposed as Not Suspicious |
      | quality_assurance | Proposed as Suspicious     |
      | quality_assurance | Proposed as Not Suspicious |