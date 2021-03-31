#mvn clean verify -Dcucumber.filter.tags="@GEN_219_RemoveCustomerAssociatedPartyLink_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@NetRevealGenericPermissionsOther
@GEN_219_RemoveCustomerAssociatedPartyLink
@NetRevealGenericPermissionsAssociatedParty_D2
@NetRevealGenericPermissionsOther_D2
@GEN_219_RemoveCustomerAssociatedPartyLink_D2

Feature: Permissions - 219 - Associated Party - Remove Customer/Associated Party Link

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove customer/associated party link
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first not locked Associated Party on Associated Parties Page
    And I navigate to "Subjects" tab on Associated Party Details Page
    And I link Customer if there is no Customer linked on Associated Party Details Page
    And I get first Customer name on Associated Party Details Page
    And I count how many "Customer" records are displaying on Associated Party Details Page
    And I remove first link in Subjects tab on Associated Party Details Page
    And I wait for end of the processing
    Then I assert that one "Customer" record is removed on Associated Party Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |