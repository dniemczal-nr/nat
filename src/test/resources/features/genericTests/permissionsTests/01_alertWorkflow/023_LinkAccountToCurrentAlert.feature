#mvn clean verify -Dcucumber.filter.tags="@GEN_023_LinkAccountsToCurrentAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#Not working as intended

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@All
@OOTB_EIM
@GEN_023_LinkAccountsToCurrentAlert
@ignore

Feature: Permissions - 023 - Alert - Link Account(s) To Current Alert

  Background:
    Given I open NetReveal Environment
#"Not working as expected"
  Scenario Outline: Checking if user with permissions can link account(s) to current alert (mass action)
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
    And I open menu item: "Back Office->Accounts"
    And I search all account on Accounts Page
    And I get first Account Id on Accounts Page
    And I select first Account checkbox on Accounts Page
    And I link Account To current Alert on Accounts Page (Mass Action)
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Alert Details Page
    Then I assert that remembered Account is present on Alert Details Page
    When I select remembered Account on Alert Details Page
    And I navigate to "Alerts" tab on Account Details Page
    Then I assert that Alert with remembered id is present on Account Details Page

    Examples:
      | user  |
      | admin |