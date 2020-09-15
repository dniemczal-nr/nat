#mvn clean verify -Dtags="@GEN_218_CreateCustomerAssociatedPartyLink" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@GEN_218_CreateCustomerAssociatedPartyLink
@ignore

Feature: Permissions - 218 - Associated Party - Create Customer/Associated Party Link

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create customer/associated party link
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Subjects" tab on Associated Party Details Page
    And I navigate to "Customers" tab on Associated Party Details Page
    And I link another Customer to Associated Party on Associated Party Details Page
    Then I assert that remembered Customer is present on Associated Party Details Page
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