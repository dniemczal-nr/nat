#mvn clean verify -Dcucumber.filter.tags="@02_transactionFilteringReceived" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"


@WlmSa
@WlmSaAlerts
@02_TransactionFilteringReceived

Feature: WLM - 02 - Transaction Filtering - Alert received action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can mark alert as received (key action)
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
    And I select key action "Release" on WLM Alert Details Page
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | user  |
      | admin |