#mvn clean verify -Dcucumber.filter.tags=" @14_ReWork" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@OOTB_CDD
@14_ReWorkToReject
@TESTAUTOAI-577

Feature: CDD - 014 - Customer - Re-work the CDD Alert with Recommended To Reject status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD - 014 - Customer - User can rework the CDD Alert with Recommended To Reject status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Type/Sub-Type   | CDD                       |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Status          |                           |
    And I filter results by "Status" column with "Recommend to Reject" value
    And I select the first not locked alert on All Alerts Page
    And I select key action "Rework" on CDD Alert Details Page
    And I continue last action by clicking Save on Alert Details Page
    Then I assert that Alert status is "Under Investigation"

    Examples:
      | user  |
      | admin |