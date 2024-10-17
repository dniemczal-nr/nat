#mvn clean verify -Dcucumber.filter.tags="@GEN_058_ChangeRelationshipTypeOfTransactionToAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
#@All
#@OOTB_EIM
@GEN_058_ChangeRelationshipTypeOfTransactionToAlert

Feature: Permissions - 058 - Alert - Change relationship type of Transaction to Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions change relationship type of transaction to alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Alert Details Page
    And I link Transaction if there is no Transaction linked in Entities Tab on Alert Details Page
    And I change relationship type on Alert Details Page
    Then I assert that remembered relationship type is present on Alert Details Page

    Examples:
      | user  |
      | admin |