#mvn clean verify -Dcucumber.filter.tags="@GEN_051_UnlinkCustomerFromAlert_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert2
@GEN_051_UnlinkCustomerFromAlert
@NetRevealGenericPermissionsAlert_D1
@NetRevealGenericPermissionsAlert2_D1
@GEN_051_UnlinkCustomerFromAlert_D1

Feature: Permissions - 051 - Alert - Unlink Customer from Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions unlink customer from alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Alert Details Page
    And I link Customer To current Alert in Customers tab on Alert Details Page
    And I search remembered Customer Name using subsearcher in Customers tab on Alert Details Page
    Then I assert that remembered Customer is present on Alert Details Page
    And I unlink first available record on Alert Details Page
    Then I assert that remembered Customer is not present in Customers Tab on Alert Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |