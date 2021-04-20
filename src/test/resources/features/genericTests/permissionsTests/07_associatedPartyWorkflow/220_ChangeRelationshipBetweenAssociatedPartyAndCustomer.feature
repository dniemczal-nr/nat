#mvn clean verify -Dcucumber.filter.tags="@GEN_220_ChangeRelationshipBetweenAssociatedPartyAndCustomer_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@NetRevealGenericPermissionsOther
@GEN_220_ChangeRelationshipBetweenAssociatedPartyAndCustomer
@NetRevealGenericPermissionsAssociatedParty_D1
@NetRevealGenericPermissionsOther_D1
@GEN_220_ChangeRelationshipBetweenAssociatedPartyAndCustomer_D1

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
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |