#mvn clean verify -Dcucumber.filter.tags="@GEN_192_CreateAssociatedInformation_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@NetRevealGenericPermissionsOther
@GEN_192_CreateAssociatedInformation
@NetRevealGenericPermissionsCustomer_D1
@NetRevealGenericPermissionsOther_D1
@GEN_192_CreateAssociatedInformation_D1

Feature: Permissions - 192 - Customer - Create Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can copy Associated Information
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first not locked Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I navigate to "Associated Parties" tab in Subject tab on Customer Details Page
    And I create new Personal Associated Party in Subject tab on Customer Details Page
    And I fill required fields and save to create a new Personal Associated Party on Customer Details Page
    And I wait for end of the processing
    And I search remembered Associated Party Name using subsearcher on Customer Details Page
    And I wait for end of the processing
    Then I assert that Associated Party is created and contains data entered during creation on Customer Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |