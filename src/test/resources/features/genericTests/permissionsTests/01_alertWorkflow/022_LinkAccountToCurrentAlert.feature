#mvn clean verify -Dcucumber.filter.tags="@GEN_022_LinkAccountToCurrentAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#Not working as intended

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
#@All
#@OOTB_EIM
@GEN_022_LinkAccountToCurrentAlert
@ignore

Feature: Permissions - 022 - Alert - Link Account To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link account to current alert (from main account details page)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I search all account on Accounts Page
    And I get first Account Id on Accounts Page
    And I select the first available account on Accounts Page
    And I link Account to current Alert on Account Details Page
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Alert Details Page
    Then I assert that remembered Account ID is present on Alert Details Page
    When I select remembered Account on Alert Details Page
    And I navigate to "Alerts" tab on Account Details Page
    Then I assert that Alert with remembered id is present on Account Details Page

    Examples:
      | user  |
      | admin |