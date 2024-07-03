#mvn clean verify -Dcucumber.filter.tags="@16_LinkToExistingCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_AML
@Allianz_AmlInsuranceAlerts
@16_Insurance_LinkToExistingCase

Feature: AML - 016 - Alert - Link an Alert to existing Case on All Alerts Page (mass action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can link an Alert on All Alerts Page (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Insurance" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field            | value           |
      | Date From        | 01/01/2000      |
      | Active/Inactive  | Active          |
      | Type/Sub-Type    | AML - Insurance |
      | Status           | New             |
      | Main Customer Id | AT-*            |
    And I am getting Alert ID from first Alert on All Alerts Page
    And I am linking Alert to Existing Case Mass Action
    And I continue linking to existing Case Mass action on Alert Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I search remembered Alert ID using subsearcher on Case Details Page
    And I wait for end of the processing
    Then I assert that Alert with remembered id is present on Case Details Page
    When I select remembered Alert on Case Details Page
    Then I assert that Alert status is "Linked" on Alert Details Page
    When I make sure that Alert Details information are visible on Alert Details Page

    Examples:
      | user  |
      | admin |