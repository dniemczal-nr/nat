#mvn clean verify -Dcucumber.filter.tags="@GEN_018_LinkCustomerToCurrentAlert_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert1
@GEN_018_LinkCustomerToCurrentAlert
@NetRevealGenericPermissionsAlert_D2
@NetRevealGenericPermissionsAlert1_D2
@GEN_018_LinkCustomerToCurrentAlert_D2

Feature: Permissions - 018 - Alert - Link Customer To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link customer to current alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I link Customer To current Alert in Customers tab on Alert Details Page
    And I search remembered Customer Name using subsearcher in Customers tab on Alert Details Page
    And I wait for end of the processing
    Then I assert that remembered Customer is present on Alert Details Page
    When I select remembered Customer on Alert Details Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I search remembered Alert ID using subsearcher on Customer Details Page
    And I wait for end of the processing
    Then I assert that Alert with remembered id is present on Customer Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |