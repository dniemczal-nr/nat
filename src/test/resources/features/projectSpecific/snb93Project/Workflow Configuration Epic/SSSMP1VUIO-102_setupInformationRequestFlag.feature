#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-102 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa.ui.1.fs.caws.local -Dapplication.port=9080

@snb_apps_93
@snb_apps_93_1.0.0
@SSSMP1VUIO-102
@PermissionTest

Feature: SSSMP1VUIO-102 Setup Information Request Flag

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Setup Information Request Flag
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value  |
      | Active/Inactive | Active |
      | Status          | New    |
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I get and store snbInformationRequestedFlag
    And I assert that snbInformationRequestedFlag is as expected: "<snbInformationRequestedFlag>"

#  ALERT_HEADER.SNB_INFORMATION_REQUESTED_FLAG
#    And I am searching for an alert with a remembered id on All Alerts Page
#    And I select key action type: "<any>"
    #Then I assert that Alert is assigned to user "System User" on SL Alert Details Page

    Examples:
      | user  | snbInformationRequestedFlag |
      | admin | N                           |
