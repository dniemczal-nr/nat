#mvn clean verify -Dtags="@UpdateAssociatedPartyOnAssociatedPartyPage" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@UpdateRCA
@UpdateAssociatedPartyOnAssociatedPartyPage

Feature: Permissions - 214 - Associated Party - Update Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update associated party on associated party details page
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search Associated Party from "MANUAL" Source on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Associated Party" tab on Associated Party Details Page
    And I update Associated Party Name on Associated Party Details Page
    Then I assert that Associated Party is updated on Associated Party Details Page

    Examples:
      | user                           |
      | admin                          |
      | aml_analyst                    |
      | aml_officer                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |