#mvn clean verify -Dtags="@GEN_219_RemoveCustomerAssociatedPartyLink" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@GEN_219_RemoveCustomerAssociatedPartyLink
@ignore

Feature: Permissions - 219 - Associated Party - Remove Customer/Associated Party Link

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove customer/associated party link
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Subjects" tab on Associated Party Details Page
    And I navigate to "Customers" tab on Associated Party Details Page
    And I link Customer if there is no Customer linked on Associated Party Details Page
    And I get first Customer name on Associated Party Details Page
    And I remove first link in Subjects tab on Associated Party Details Page
    Then I assert that remembered Customer is not present on Associated Party Details Page
    And I log out using browser

    Examples:
      | user                      |
	  | L1_Analyst                |
	  | L1_Analyst_external_CC    |
	  | L1_Supervisor             |
	  | L1_Supervisor_external_CC |
	  | L2_Supervisor             |
	  | L2_Analyst                |
	  | Competence_Center_Manager |