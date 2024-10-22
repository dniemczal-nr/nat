#mvn clean verify -Dcucumber.filter.tags="@SNBv8_1900_FixCustomerPEPStatusFieldOnAllAlertsScreen" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1620_C1DeliveryDefects
@SNBv8_1900_FixCustomerPEPStatusFieldOnAllAlertsScreen

Feature: Fix Customer PEP status field on All Alerts Screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Fix Customer PEP status field on All Alerts Screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field               | value      |
      | Date From           | 01/01/2000 |
      | Type/Sub Type       | WLM        |
    And I click element by id: "SNB_WLM_AlertsSearch__PEP_FLAG"
    When I select value: "Yes" from dropdown list with name: "PEP_FLAG"
    And I see at least: "1" rows in All Alerts section
    And I wait for end of the processing
    When I select value: "No" from dropdown list with name: "PEP_FLAG"
    And I click element by id: "Search"
    #Then I see no rows in section name: "SNB_WLM_AlertsSearchResultstab"
    And I see at least: "1" rows in All Alerts section
    And I logout

    Examples:
      | user  |
      | admin |