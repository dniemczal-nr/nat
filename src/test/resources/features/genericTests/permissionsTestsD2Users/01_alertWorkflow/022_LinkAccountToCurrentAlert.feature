#mvn clean verify -Dcucumber.filter.tags="@GEN_022_LinkAccountToCurrentAlert_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert1
@GEN_022_LinkAccountToCurrentAlert
@NetRevealGenericPermissionsAlert_D2
@NetRevealGenericPermissionsAlert1_D2
@GEN_022_LinkAccountToCurrentAlert_D2

Feature: Permissions - 022 - Alert - Link Account To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link account to current alert (from main account details page)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I search all account on Accounts Page
    And I get first Account Id on Accounts Page
    And I select the first available account on Accounts Page
    And I link Account to current Alert on Account Details Page
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Alert Details Page
    Then I assert that remembered Account is present on Alert Details Page
    When I select remembered Account on Alert Details Page
    And I navigate to "Alerts" tab on Account Details Page
    And I am searching for remembered alert on Account Details Page
    And I clear all filters on interactive section
    Then I assert that Alert with remembered id is present on Account Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |