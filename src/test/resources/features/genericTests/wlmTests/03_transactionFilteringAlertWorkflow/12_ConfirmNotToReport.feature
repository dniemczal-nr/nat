#mvn clean verify -Dcucumber.filter.tags="@12_ConfirmNotToReport" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@WlmSa
#@OOTB_WLM
#@WlmSaAlerts
#@WlmTf
#@WlmTfAlerts
@12_ConfirmNotToReport

Feature: WLM - TF - 012 - Alert - Confirm not to report the blocked alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can Confirm not to report already blocked alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Inactive              |
      | Status          | Blocked               |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Confirm not to report" on Alert Details Page
    And I enter and remember comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Blocked - Not Reported"

    Examples:
      | user  |
      | admin |