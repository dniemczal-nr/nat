#mvn clean verify -Dcucumber.filter.tags="@GEN_051_UnlinkCustomerFromAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@All
@GEN_051_UnlinkCustomerFromAlert

Feature: Permissions - 051 - Alert - Unlink Customer from Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions unlink customer from alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts with status "Active" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Alert Details Page
    And I unlink all listed entities from Customers Tab on Alert Details Page
    And I link Customer in Customers Tab on Alert Details Page
    And I get first available Customer Name that has Unlink icon in Customers Tab on Alert Details Page
    And I unlink all listed entities from Customers Tab on Alert Details Page
    Then I assert that remembered Customer is not present in Customers Tab on Alert Details Page

    Examples:
      | user              |
      | admin             |
      | opssupervisor     |
      | opsinvestigator   |
      | sanctsupervisor   |
      | sanctinvestigator |