#mvn clean verify -Dcucumber.filter.tags="@GEN_014_LinkCustomerToNewAlert_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert1
@GEN_014_LinkCustomerToNewAlert
@NetRevealGenericPermissionsAlert_D1
@NetRevealGenericPermissionsAlert1_D1
@GEN_014_LinkCustomerToNewAlert_D1

Feature: Permissions - 014 - Alert - Link Customer To New Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link customer to new alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I access first not locked Customer on Customers Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I link Customer To new Alert in Alerts tab on Customer Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I search remembered Customer Name using subsearcher in Customers tab on Alert Details Page
    And I wait for end of the processing
    Then I assert that remembered Customer is present on Alert Details Page
    When I select remembered Customer on Alert Details Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I search remembered Alert ID using subsearcher on Customer Details Page
    And I wait for end of the processing
    Then I assert that remembered alert description is present on Customer Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |