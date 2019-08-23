#mvn clean verify -Dtags="@AssignToMeForUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases


Feature: Create Case Per User

  Background:
    Given I open NetReveal Environment

  @AssignToMeForUserWithPermission
  Scenario Outline: Checking if user can create case depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Proposed as Not Suspicious"
    And I Assign To Me Case
    And I assert that Case is Assigned to "admin lastname" or "ISP AML Analyst" or "ISP AML Officer" depending on "<user>"
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user        |
#      | aml_officer |
      | admin       |
