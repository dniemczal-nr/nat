#mvn clean verify -Dtags="@GEN_230_UpdateRca" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@GEN_230_UpdateRca
@ignore

Feature: Permissions - 230 - Associated Party - Update RCA

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update RCA
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search Associated Party from "External" source and category "Connected Party" on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Summary" tab on Associated Party Details Page
    And I update RCA factor on Associated Party Details Page
    Then I assert that remembered RCA factor is present on Associated Party Details Page

    Examples:
      | user                           |
	  | aml_analyst                    |
	  | aml_officer                    |
	  | relationship_manager           |
	  | assistant_relationship_manager |
	  | general_manager                |