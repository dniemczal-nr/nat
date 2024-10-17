#mvn clean verify -Dcucumber.filter.tags="@GEN_024_LinkAccountToCurrentAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#Not working as intended

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
#@All
#@OOTB_EIM
@GEN_024_LinkAccountToCurrentAlert
@ignore

Feature: Permissions - 024 - Alert - Link Account To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link account to current alert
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
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Alert Details Page
    And I link Account To current Alert in Account tab on Alert Details Page
    Then I assert that remembered Account Number is present on Alert Details Page
    When I select remembered Account Number on Alert Details Page
    And I navigate to "Alerts" tab on Account Details Page
#    Then I assert that Alert with remembered id is present on Account Details Page

    Examples:
      | user  |
      | admin |