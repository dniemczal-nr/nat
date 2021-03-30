#mvn clean verify -Dcucumber.filter.tags="@GEN_052_UnlinkAccountFromAlert_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert2
@GEN_052_UnlinkAccountFromAlert
@NetRevealGenericPermissionsAlert_D2
@NetRevealGenericPermissionsAlert1_D2
@GEN_052_UnlinkAccountFromAlert_D2

Feature: Permissions - 052 - Alert - Unlink Account from Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions unlink account from alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Alert Details Page
    And I link Account if there is no Account linked in Entities Tab on Alert Details Page
    And I get first available Account Number in Accounts Tab on Alert Details Page
    And I unlink first available record on Alert Details Page
    Then I assert that remembered Account is not present in Accounts Tab on Alert Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |