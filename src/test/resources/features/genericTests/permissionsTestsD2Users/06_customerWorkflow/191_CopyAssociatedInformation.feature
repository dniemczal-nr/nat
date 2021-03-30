#mvn clean verify -Dcucumber.filter.tags="@GEN_191_CopyAssociatedInformation_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@NetRevealGenericPermissionsOther
@GEN_191_CopyAssociatedInformation
@NetRevealGenericPermissionsCustomer_D2
@NetRevealGenericPermissionsOther_D2
@GEN_191_CopyAssociatedInformation_D2

Feature: Permissions - 191 - Customer - Copy Associated Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can copy Associated Information
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first not locked Customer on Customers Page
    And I access Associated Information tab on Customer Details Page
    And I add Associated Information about Arrest Details if there is no added on Customer Details Page
    #And I count number of Arrest Details Associated Information on Customer Details Page
    And I count how many "Arrest Details" records are displaying on Customer Details Page
    And I navigate to "1" Arrest Details editing section on Customer Details Page
    And I get data from Charged Offence Field on Customer Details Page
    And I copy Arrest Details Associated Information on Customer Details Page
    Then I assert that there is one more Arrest Details Associated Information after copy on Customer Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |