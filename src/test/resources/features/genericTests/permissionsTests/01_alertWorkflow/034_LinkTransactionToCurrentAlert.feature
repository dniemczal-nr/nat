#mvn clean verify -Dcucumber.filter.tags="@GEN_034_LinkTransactionsToCurrentAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
#@All
#@OOTB_EIM
@GEN_034_LinkTransactionsToCurrentAlert

Feature: Permissions - 034 - Alert - Link Transaction(s) To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link transaction(s) to current alert (mass action)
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
    And I open menu item: "Back Office->Transactions"
    And I make sure that transaction view is set to "Transactions" on Transactions Page
    And I search all Transactions on Transactions Page
    And I get first available Transactions Id on Transactions Page
    And I select first available Transactions checkbox on Transactions Page
    And I link Transaction to current Alert on Transaction Details Page (Mass Action)
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Alert Details Page
    Then I assert that remembered Transaction is present on Alert Details Page
    When I select remembered Transaction on Alert Details Page
    And I navigate to "Alerts" tab on Card Details Page
#    Then I assert that Alert with remembered id is present on Transaction Details Page

    Examples:
      | user  |
      | admin |