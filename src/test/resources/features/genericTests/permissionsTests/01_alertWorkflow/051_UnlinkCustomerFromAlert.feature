#mvn clean verify -Dtags="@GEN_051_UnlinkCustomerFromAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@GEN_051_UnlinkCustomerFromAlert
@ignore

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
    And I link Customer if there is no Customer linked in Customers Tab on Alert Details Page
    And I get first available Customer Name in Customers Tab on Alert Details Page
    And I unlink first available record on Alert Details Page
    Then I assert that remembered Customer is not present in Customers Tab on Alert Details Page
    And I log out using browser

    Examples:
      | user                          |
	  | isp l1 analyst                |
	  | l1 analyst - external cc      |
	  | isp l1 supervisor             |
	  | l1 supervisor - external cc   |
	  | isp competence center manager |