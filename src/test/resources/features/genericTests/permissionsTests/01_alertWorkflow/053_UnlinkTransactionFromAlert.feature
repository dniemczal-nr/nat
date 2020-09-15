#mvn clean verify -Dtags="@GEN_053_UnlinkTransactionFromAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@GEN_053_UnlinkTransactionFromAlert
@ignore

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
    And I link Transaction if there is no Transaction linked in Entities Tab on Alert Details Page
    And I get first available Transaction Id in Transactions Tab on Alert Details Page
    And I unlink first available record on Alert Details Page
    Then I assert that remembered Transaction is not present in Transactions Tab on Alert Details Page
    And I log out using browser

    Examples:
      | user                          |
	  | isp l1 analyst                |
	  | l1 analyst - external cc      |
	  | isp l1 supervisor             |
	  | l1 supervisor - external cc   |
	  | isp competence center manager |