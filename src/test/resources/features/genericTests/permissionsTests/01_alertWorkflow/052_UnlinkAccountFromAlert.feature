#mvn clean verify -Dtags="@GEN_052_UnlinkAccountFromAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@GEN_052_UnlinkAccountFromAlert
@ignore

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
    And I log out using browser

    Examples:
      | user                          |
	  | isp l1 analyst                |
	  | l1 analyst - external cc      |
	  | isp l1 supervisor             |
	  | l1 supervisor - external cc   |
	  | isp competence center manager |