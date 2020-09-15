#mvn clean verify -Dtags="@GEN_214_UpdateAssociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@GEN_214_UpdateAssociatedParty
@ignore

Feature: Permissions - 214 - Associated Party - Update Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update associated party on associated party details page
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search Associated Party from "Manual" Source on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Associated Party" tab on Associated Party Details Page
    And I update Associated Party Name on Associated Party Details Page
    Then I assert that Associated Party is updated on Associated Party Details Page
    And I log out using browser

    Examples:
      | user                          |
	  | isp l1 analyst                |
	  | l1 analyst - external cc      |
	  | isp l1 supervisor             |
	  | l1 supervisor - external cc   |
	  | isp l2 supervisor             |
	  | isp l2 analyst                |
	  | isp competence center manager |