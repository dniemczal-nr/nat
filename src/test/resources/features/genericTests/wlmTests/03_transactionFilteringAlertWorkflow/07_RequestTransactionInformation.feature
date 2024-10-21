#mvn clean verify -Dcucumber.filter.tags="@07_RequestTransactionInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@Wlm
#@OOTB_WLM
#@WlmAlerts
#@WlmTf
#@WlmTfAlerts
@07_RequestTransactionInformation

Feature: WLM - TF - 007 - Alert - Request Transaction Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Request Transaction Information action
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
    And I select key action "Request Transaction Information" on Alert Details Page
    And I enter the comment on Action Comment Section and choosing checkbox "Stay on this alert" on Alert Details Page
    And I send Email Report filling in data "<fillingInData>" on Email Report page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Pending"

    Examples:
      | user  | fillingInData |
      | admin | Manually        |
      | admin | Using template  |