#mvn clean verify -Dcucumber.filter.tags=" @19_Close" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@OOTB_CDD
@19_Close
@TESTAUTOAI-577

Feature: CDD - 019 - Customer - Close Action on Linked Case and check Alert status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Perform Close Action on Linked Case and check Alert status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Type/Sub-Type   | CDD                       |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Status          |                           |
    And I filter results by "Status" column with "Linked" value
    And I will remember First Available Alert Id on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I navigate to Alert Management on Alert Details Page
    And I navigate to linked Case on Alert Details Page
    And I click key action type: "Close" on Case Details Page
    And I enter the comment on Action Comment Section on Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Type/Sub-Type   | CDD                       |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Inactive                  |
      | Status          |                           |
    And I search remembered Alert on All Alerts Page
    And I filter results by "Status" column with "Linked Closed" value
    And I select the first available alert on All Alerts Page
    Then I assert that Alert status is "Linked Closed"

    Examples:
      | user  |
      | admin |