#mvn clean verify -Dtags="@AssignToMeCaseForUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases


Feature: Assign To Me Case Per User

  Background:
    Given I open NetReveal Environment

  @AssignToMeCaseForUserWithPermission
  Scenario Outline: Checking if user can create case depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>"
    And I Assign To Me Case
    And I assert that Case is Assigned to "admin lastname" or "ISP AML Analyst" or "ISP AML Officer" depending on "<user>"
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user        | status                     |
      | aml_officer | Proposed as Suspicious     |
      | aml_officer | Proposed as Not Suspicious |
      | admin       | Proposed as Suspicious     |
      | admin       | Proposed as Not Suspicious |


  @AssignToMeCaseForUserWithoutPermissionInBusinessGroup
  Scenario Outline: Checking if user can create case depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I not able to access all cases as business group
    Then I am logging out

    Examples:
      | user                           |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |


  @AssignToMeCaseForUserWithoutPermissionInOtherGroup
  Scenario Outline: Checking if user can create case depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>"
    Then I not able to assign cases to me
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
