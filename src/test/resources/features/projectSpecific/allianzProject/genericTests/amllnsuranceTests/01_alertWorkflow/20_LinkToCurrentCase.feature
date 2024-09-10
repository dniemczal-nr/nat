#mvn clean verify -Dcucumber.filter.tags="@20_LinkToCurrentCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_AML
@Allianz_AmlInsuranceAlerts
@20_Insurance_LinkToCurrentCase

Feature: AML - 020 - Alert - Link an Alert to current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can link an Alert to current Case (key action)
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
    And I will remember First Available Alert Id on All Alerts Page
    And I select the first Main Customer link of alert on All Alerts Page
    And I navigate to "Cases" tab on Customer Details Page
    And I link Customer To new Case in Cases tab on Customer Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Related Alerts" Tab in Entities Tab on Case Details Page
    And I apply the following filters in Related Alerts view on Case Details Page:
      | field    | value      |
      | Alert ID | remembered |
    And I select first Alert in Related Alerts tab on Case Details Page
    And I select key action "Link to Current Case" on AML Alert Details Page
    And I continue linking to current Case action with action on save "Go to case details" on Alert Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Current Alerts" Tab in Entities Tab on Case Details Page
    And I apply the following filters in Current Alerts view on Case Details Page:
      | field    | value      |
      | Alert ID | remembered |
    Then I assert that Alert with remembered id is present on Case Details Page
    When I select remembered Alert on Case Details Page
    Then I assert that Alert status is "Linked" on Alert Details Page
    And I make sure that Alert Details information are visible on Alert Details Page

    Examples:
      | user  |
      | admin |