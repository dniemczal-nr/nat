#mvn clean verify -Dcucumber.filter.tags="@GEN_083_LinkACustomer_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase1
@GEN_083_LinkACustomer
@NetRevealGenericPermissionsCase_D2
@NetRevealGenericPermissionsCase1_D2
@GEN_083_LinkACustomer_D2

Feature: Permissions - 083 - Case - Link a Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link a customer
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I am getting Case Name on Case Details Page
    And I navigate to "Subjects" tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    Then I assert that remembered Customer is present on Case Details Page
    When I select remembered Customer on Case Details Page
    And I navigate to "Cases" tab on Customer Details Page
    And I wait for end of the processing
    And I search remembered Case Name using subsearcher on Customer Details Page
    And I wait for end of the processing
    Then I assert that Case with remembered Name is present on Customer Details Page
    When I select remembered Case on Customer Details Page
    When I navigate to "Case Details" tab on Case Details Page
    And I navigate to "Subjects" Tab in Case Details Tab on Case Details Page
    And I link Customer To current Case by clicking person icon in Subjects tab on Case Details Page
    And I navigate to "Subjects" tab on Case Details Page
    Then I assert that remembered Customer is present on Case Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |