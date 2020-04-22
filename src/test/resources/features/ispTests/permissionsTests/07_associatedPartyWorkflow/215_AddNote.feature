#mvn clean verify -Dtags="@AddNoteToAssociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@UpdateRCA
@AddNoteToAssociatedParty

Feature: Permissions - 215 - Associated Party - Add Note

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add note to associated party
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Content" tab on Associated Party Details Page
    And I navigate to "Notes" tab on Associated Party Details Page
    And I add note on Associated Party Details Page
    Then I assert that note is created on Associated Party Details Page


    Examples:
      | user                           |
      | admin                          |
      | aml_analyst                    |
      | aml_officer                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |