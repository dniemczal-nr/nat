#mvn clean verify -Dtags="@EditCaseForUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases


Feature: Create Case Per User

  Background:
    Given I open NetReveal Environment

  @EditCaseForUserWithPermission
  Scenario Outline: Checking if user can create case depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
#    And I Maximise search window
    And I am providing a search criteria on My Cases:
      | field     | value               |
      | Case name | %BEAST%             |
    And I am searching for all Cases in status "Under Investigation"
    And I am clicking Case Name to see Case Details
#    And I select value: "Other" from "Category" dropdown list on aml Case Details Page
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user  |
      | admin |
#      | aml_analyst |
#      | aml_officer |