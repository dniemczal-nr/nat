#mvn clean verify -Dcucumber.filter.tags="@GEN_053_UnlinkTransactionFromAlert_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert2
@GEN_053_UnlinkTransactionFromAlert
@NetRevealGenericPermissionsAlert_D1
@NetRevealGenericPermissionsAlert2_D1
@GEN_053_UnlinkTransactionFromAlert_D1

Feature: Permissions - 053 - Alert - Unlink Transaction from Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions unlink transaction from alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Alert Details Page
    And I link Transaction To current Alert in Transactions tab on Alert Details Page
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Alert Details Page
    And I wait for end of the processing
    And I search remembered Transaction ID using subsearcher in Transactions tab on Alert Details Page
    And I unlink first available record on Alert Details Page
    And I wait for end of the processing
    Then I assert that remembered Transaction is not present in Transactions Tab on Alert Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |