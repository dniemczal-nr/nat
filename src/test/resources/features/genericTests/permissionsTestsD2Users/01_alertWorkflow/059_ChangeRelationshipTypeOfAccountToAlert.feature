#mvn clean verify -Dcucumber.filter.tags="@GEN_059_ChangeRelationshipTypeOfAccountToAlert_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert2
@GEN_059_ChangeRelationshipTypeOfAccountToAlert
@NetRevealGenericPermissionsAlert_D2
@NetRevealGenericPermissionsAlert2_D2
@GEN_059_ChangeRelationshipTypeOfAccountToAlert_D2

Feature: Permissions - 059 - Alert - Change relationship type of Account to Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions change relationship type of account to alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Alert Details Page
    And I link Account To current Alert in Account tab on Alert Details Page
    And I search remembered Account ID using subsearcher in Account tab on Alert Details Page
    And I change relationship type on Alert Details Page
    Then I assert that remembered relationship type is present on Alert Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |