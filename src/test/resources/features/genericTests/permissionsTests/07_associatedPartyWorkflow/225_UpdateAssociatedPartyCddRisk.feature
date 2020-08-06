#mvn clean verify -Dtags="@GEN_225_UpdateAssociatedPartyCddRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@GEN_225_UpdateAssociatedPartyCddRisk
@ignore

Feature: Permissions - 225 - Associated Party - Update Associated Party CDD Risk

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update associated party CDD Risk
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search Associated Party from "Manual" Source on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Summary" tab on Associated Party Details Page
    And I update CDD Rick factor on Associated Party Details Page
    Then I assert that remembered CDD Risk factor is present on Associated Party Details Page

    Examples:
      | user                           |
	  | aml_analyst                    |
	  | aml_officer                    |
	  | relationship_manager           |
	  | assistant_relationship_manager |
	  | general_manager                |