#mvn clean verify -Dcucumber.filter.tags=" @17_LinkToCurrentCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@OOTB_CDD
@17_LinkToCurrentCase
@TESTAUTOAI-577

@VM_cddTests_zn

Feature: CDD - 017 - Customer - Link To Current Case Action on Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Perform Link To Current Case Action on Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field     | value               |
      | Date From | 01/05/2009          |
      | Status    | Under Investigation |
    And I select the first not locked Case on All Cases Page
    And I get Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Generic" screen on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value             |
      | Type/Sub-Type   | CDD - ODD         |
      | Date From       | 01/01/2000        |
      | Active/Inactive | Inactive          |
      | Status          | Closed - Rejected |
    And I select the first available alert on All Alerts Page
    And I select key action "Link to Current Case" on CDD Alert Details Page
    And I continue linking to current Case action with action on save "stay on this alert" on Alert Details Page
    Then I assert that Alert status is "Linked"

    Examples:
      | user  |
      | admin |