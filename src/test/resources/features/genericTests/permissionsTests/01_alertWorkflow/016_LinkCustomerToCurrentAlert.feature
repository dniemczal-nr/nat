#mvn clean verify -Dcucumber.filter.tags="@GEN_016_LinkCustomerToCurrentAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
#@All
#@OOTB_EIM
@GEN_016_LinkCustomerToCurrentAlert

Feature: Permissions - 016 - Alert - Link Customer To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link customer to current alert (from main customer details page)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I link Customer to current Alert on Customer Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Alert Details Page
    Then I assert that remembered Customer is present on Alert Details Page
    When I select remembered Customer on Alert Details Page
    And I navigate to "Alerts" tab on Customer Details Page
#    Then I assert that Alert with remembered id is present on Customer Details Page

    Examples:
      | user  |
      | admin |