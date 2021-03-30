#mvn clean verify -Dcucumber.filter.tags="@GEN_220_ChangeRelationshipBetweenAssociatedPartyAndCustomer_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@NetRevealGenericPermissionsOther
@GEN_220_ChangeRelationshipBetweenAssociatedPartyAndCustomer
@NetRevealGenericPermissionsAssociatedParty_D2
@NetRevealGenericPermissionsOther_D2
@GEN_220_ChangeRelationshipBetweenAssociatedPartyAndCustomer_D2

Feature: Permissions - 220 - Associated Party - Change Relationship between Associated Party and Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can change relationship between associated party and customer
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first not locked Associated Party on Associated Parties Page
    And I navigate to "Subjects" tab on Associated Party Details Page
    And I link Customer if there is no Customer linked on Associated Party Details Page
    And I change first relationship type in Subject "Customers" tab on Associated Party Details Page
    Then I assert that first relationship type in Subjects tab is changed on Associated Party Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |