#mvn clean verify -Dcucumber.filter.tags="@05_ConfirmRelease" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"


@WlmSa
@WlmSaAlerts
@05_ConfirmRelease

Feature: WLM - 04 - Transaction Filtering - Block the Alert for which block was requested

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can Block transaction for which block was requested (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Request Review" on WLM Alert Details Page
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page

    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Active                |
      | Status          | Review Requested      |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Review Complete" on WLM Alert Details Page
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page

    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Active                |
      | Status          | Review Completed      |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Confirm Release" on WLM Alert Details Page
    And I enter the comment on Action Comment Section and choosing checkbox "Stay on this alert" on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Released"

    Examples:
      | user  |
      | admin |