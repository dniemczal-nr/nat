#mvn clean verify -Dcucumber.filter.tags=" @16_LinkToExistingCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@OOTB_CDD
@16_LinkToExistingCaseCdd
@TESTAUTOAI-577

Feature: CDD - 016 - Customer - Link To Existing Case Action on Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Perform Link To Existing Case Action on Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Type/Sub-Type   | CDD                       |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Inactive                  |
      | Status          |                           |
    And I filter results by "Status" column with "Closed - Rejected" value
    And I select the first not locked alert on All Alerts Page
    And I select key action "Link to Existing Case" on Alert Details Page
    And I continue linking to existing Case action with action on save "stay on this alert" on Alert Details Page
    Then I assert that Alert status is "Linked"

    Examples:
      | user  |
      | admin |