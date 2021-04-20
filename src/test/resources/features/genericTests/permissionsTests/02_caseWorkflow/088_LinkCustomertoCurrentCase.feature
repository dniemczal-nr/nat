#mvn clean verify -Dcucumber.filter.tags="@GEN_088_LinkCustomerToCurrentCase_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase1
@GEN_088_LinkCustomerToCurrentCase
@NetRevealGenericPermissionsCase_D1
@NetRevealGenericPermissionsCase1_D1
@GEN_088_LinkCustomerToCurrentCase_D1

Feature: Permissions - 088 - Case - Link Customer To Current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link a customer to current case (from main customer details page)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I am getting Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I link Customer to current Case on Customer Details Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    Then I assert that remembered Customer is present on Case Details Page
    When I select remembered Customer on Case Details Page
    And I navigate to "Cases" tab on Customer Details Page
    And I wait for end of the processing
    And I search remembered Case Name using subsearcher on Customer Details Page
    And I wait for end of the processing
    Then I assert that Case with remembered Name is present on Customer Details Page

    Examples:
      | user               |
      | groupsupervisor    |
      | superuser          |
      | ccinvestigator     |
      | cddwlminvestigator |
      | investigator       |
      | supervisor         |