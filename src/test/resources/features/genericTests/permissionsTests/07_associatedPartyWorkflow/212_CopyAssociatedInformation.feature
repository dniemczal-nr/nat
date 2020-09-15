#mvn clean verify -Dtags="@GEN_212_CopyAssociatedInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@GEN_212_CopyAssociatedInformation
@ignore

Feature: Permissions - 212 - Associated Party - Copy Associated Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can copy associated information on associated party page
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Associated Information" tab on Associated Party Details Page
    And I add Associated Information about Arrest Details if there is no added on Associated Party Details Page
    And I count number of Arrest Details Associated Information on Associated Party Details Page
    And I navigate to "1" Arrest Details editing section on Associated Party Details Page
    And I get data from Charged Offence Field on Associated Party Details Page
    And I copy Associated Information about Arrest Details on Associated Party Details Page
    Then I assert that there is one more Arrest Details Associated Information after copy on Associated Party Details Page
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