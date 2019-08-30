#mvn clean verify -Dtags="@CheckStatusChangeAfterQAReviewActionFoUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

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
    And I am searching for all Cases in status "Proposed as Not Suspicious"
    And I am clicking on Case Name to see Case Details
    And I select key action type: "Store as Not Suspicious" depending on the status "Proposed as Not Suspicious"
    And I enter the comment on Action Comment Section for action "Store as Not Suspicious"
    And I am getting Case ID from main content
    And I am sleeping 300 seconds to let crone working
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Case QA" without open Supplementary Attributes Section
    And I am searching Case with correct ID
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user              |
      | admin             |
      | quality_assurance |