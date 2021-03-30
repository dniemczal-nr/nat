#mvn clean verify -Dcucumber.filter.tags="@GEN_197_AddNote_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@NetRevealGenericPermissionsOther
@GEN_197_AddNote
@NetRevealGenericPermissionsCustomer_D2
@NetRevealGenericPermissionsOther_D2
@GEN_197_AddNote_D2

Feature: Permissions - 197 - Customer - Add Note

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add note to customer
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first not locked Customer on Customers Page
    And I navigate to "Content" tab on Customer Details Page
    And I navigate to "Notes" tab in Content tab on Customer Details Page
    And I add a note on Customer Details Page
    Then I assert that note is added and contains appropriate information

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |