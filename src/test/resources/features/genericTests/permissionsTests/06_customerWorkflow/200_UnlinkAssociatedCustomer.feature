#mvn clean verify -Dcucumber.filter.tags="@GEN_200_UnlinkAssociatedCustomer" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver87.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@NetRevealGenericPermissionsOther
@GEN_200_UnlinkAssociatedCustomer

Feature: Permissions - 200 - Customer - Unlink Associated Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink associated customer
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first not locked Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I link another "Corporate" Customer on Customer Details Page
    And I search remembered Customer ID using subsearcher on Customer Details Page
    And I wait for end of the processing
    #And I make sure that customer to unlink is not locked on Customer Details Page
    And I count how many records are displaying on Customer Details Page
    And I unlink first available record on Customer Details Page
    And I wait for end of the processing
    Then I assert that selected Customer is unlinked on Customer Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |