#mvn clean verify -Dtags="@CreateAssociatedPartyOnAssociatedPartiesPage" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@UpdateRCA
@CreateAssociatedPartyOnAssociatedPartiesPage

Feature: Permissions - 213 - Associated Party - Create Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create associated party on associated party page
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I create new Personal Associated Party on Associated Parties Page
    And I search Associated Party with specific name on Associated Parties Page
    Then I assert that Associated Party is created and contains data entered during creation on Associated Parties Page


    Examples:
      | user                           |
      | admin                          |
      | aml_analyst                    |
      | aml_officer                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |