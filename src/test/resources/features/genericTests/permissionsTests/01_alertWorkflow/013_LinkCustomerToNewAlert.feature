#mvn clean verify -Dcucumber.filter.tags="@GEN_013_LinkCustomersToNewAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver87.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert1
@NetRevealGenericPermissionsAlert02
@GEN_013_LinkCustomersToNewAlert

Feature: Permissions - 013 - Alert - Link Customer(s) To New Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link customer(s) to new alert (mass action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I get first Customer Name on Customers Page
    And I select first Customer checkbox on Customers Page
    And I link Customer To new Alert on Customers Page (Mass Action)
    And I am getting Alert ID from main content on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Alert Details Page
    And I search remembered Customer Name using subsearcher in Customers tab on Alert Details Page
    And I wait for end of the processing
    Then I assert that remembered Customer is present on Alert Details Page
    When I select remembered Customer on Alert Details Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "All Alerts" tab in Alerts tab on Customer Details Page
    And I search remembered Alert in All Alerts tab on Customer Details Page
    And I wait for end of the processing
    Then I assert that remembered alert description is present on Customer Details Page

    Examples:
      | user                          |
	  | ISP L1 Supervisor             |
#	  | L1 Supervisor - external CC   |
#	  | ISP Competence Center Manager |