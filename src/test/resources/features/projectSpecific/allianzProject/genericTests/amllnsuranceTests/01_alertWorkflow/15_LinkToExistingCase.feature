#mvn clean verify -Dcucumber.filter.tags="@15_LinkToExistingCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_AML
@Allianz_AmlInsuranceAlerts
@15_Insurance_LinkToExistingCase

Feature: AML - 015 - Alert - Link an Alert to existing Case through Related Cases on My Alerts Page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can link an Alert to existing Case through Related Cases on My Alerts Page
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
    And I click back button 2 times on Case Details Page
    And I assign first not locked Alert using first Related Cases hyperlink on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "Triage" on Alert Details Page
    When I make sure that information about assignment is visible on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser>" on Alert Details Page
    When I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I am providing and submitting a search criteria on My Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
      | Alert ID  | remembered |
    And I open Related Cases pop-up for first Alert On My Alerts Page
    And I remember first Case Name from Related Cases pop-up on My Alerts Page
    And I link first not locked Alert to Case using first hyperlink in Related Cases pop-up on My Alerts Page
    Then I assert that remembered Case Name is present on My Alerts Page
    When I select the first available alert on My Alerts Page
    Then I assert that Alert status is "Linked" on Alert Details Page

    Examples:
      | user  | assignedToUser |
      | admin | System User    |