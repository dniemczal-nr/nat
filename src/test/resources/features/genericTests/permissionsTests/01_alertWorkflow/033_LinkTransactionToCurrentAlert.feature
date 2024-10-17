#mvn clean verify -Dcucumber.filter.tags="@GEN_033_LinkTransactionToCurrentAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#Not working as intended

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
#@All
#@OOTB_EIM
@GEN_033_LinkTransactionToCurrentAlert
@ignore

Feature: Permissions - 033 - Alert - Link Transaction To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link transaction to current alert (from main transaction details page)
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
    And I select the first available Transaction on Transactions Page
    And I link Transaction to current Alert on Transaction Details Page
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Alert Details Page
    Then I assert that remembered Transaction is present on Alert Details Page
    When I select remembered Transaction on Alert Details Page
    And I navigate to "Alerts" tab on Transaction Details Page
#    Then I assert that Alert with remembered id is present on Transaction Details Page

    Examples:
      | user  |
      | admin |