#mvn clean verify -Dcucumber.filter.tags=" @18_Unlink" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@OOTB_CDD
@18_Unlink
@TESTAUTOAI-577

@VM_cddTests_zn

Feature: CDD - 018 - Customer - Unlink Action on Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Perform Unlink Action on Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Generic" screen on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Type/Sub-Type   | CDD - ODD  |
      | Date From       | 01/01/2000 |
      | Active/Inactive | Active     |
      | Status          | Linked     |
    And I select the first available alert on All Alerts Page
    And I select key action "Unlink" on CDD Alert Details Page
    And I continue unlinking action on Alert Details Page
    Then I assert that Alert status is "Closed - Rejected"

    Examples:
      | user  |
      | admin |