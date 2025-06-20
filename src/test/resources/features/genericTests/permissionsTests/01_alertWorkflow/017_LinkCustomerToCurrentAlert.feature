#mvn clean verify -Dcucumber.filter.tags="@GEN_017_LinkCustomersToCurrentAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsAlert
@All
@Smoke
@GEN_017_LinkCustomersToCurrentAlert
@NetRevealOOTB

Feature: Permissions - 017 - Alert - Link Customer(s) To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link customer(s) to current alert (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "Active", and type "<type>" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I get first Customer Name on Customers Page
    And I select first Customer checkbox on Customers Page
    And I link Customer To current Alert on Customers Page (Mass Action)
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Alert Details Page
    Then I assert that remembered Customer is present on Alert Details Page

    Examples:
      | user                 | type |
#      | admin                |      |
      | test-cddinvestigator | CDD  |
      | test-cddsupervisor   | CDD  |