#mvn clean verify -Dcucumber.filter.tags="@GEN_224_DeleteAssociatedParty_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@NetRevealGenericPermissionsOther
@GEN_224_DeleteAssociatedParty
@NetRevealGenericPermissionsAssociatedParty_D2
@NetRevealGenericPermissionsOther_D2
@GEN_224_DeleteAssociatedParty_D2

Feature: Permissions - 224 - Associated Party - Delete Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can delete associated party
    When I log into NetReveal as "admin" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search Associated Party from "Manual" source and category "" on Associated Parties Page
    And I navigate to the "2" page of the search results if it is possible on Associated Party Details Page
    And I select the first not locked Associated Party on Associated Parties Page
    And I get Associated Party Name on Associated Party Details Page
    And I make sure there are no linked Cases on Associated Party Details Page
    Then I assert that remembered Associated Party is not present on Associated Parties Page
    When I close NetReveal Environment
    Given I open NetReveal Environment
    And I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search remembered Associated Party on Associated Parties Page
    And I select the first not locked Associated Party on Associated Parties Page
    And I navigate to "Alerts" tab on Associated Party Details Page
    And I make sure there are no linked Alerts on Associated Party Details Page
    And I navigate to "Subjects" tab on Associated Party Details Page
    And I navigate to "Customers" tab in Subject tab on Customer Details Page
    And I make sure there are no linked Customers in Subjects tab on Associated Party Details Page
    And I make sure there are no linked Customers in Subjects tab on Associated Party Details Page
    And I navigate to "Subjects" tab on Associated Party Details Page
    And I navigate to "Other Associated Parties" tab in Subject tab on Customer Details Page
    And I make sure there are no linked Associated Party in Subjects tab on Associated Party Details Page
    And I navigate to "Summary" tab on Associated Party Details Page
    And I delete Associated Party on Associated Party Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search remembered Associated Party on Associated Parties Page
    Then I assert that remembered Associated Party is not present on Associated Parties Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |