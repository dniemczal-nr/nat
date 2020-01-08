#mvn clean verify -Dtags="@26" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ignore
@26
@CaseDetailsScreen
@NetReveal
@NetRevealSanity
@P1

Feature: 26 Case Details Screen

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu

  @26-1
  @Aml
  Scenario: 26-1 Link an AML - Suspicious Activity case to a New Minor Group
    When I open menu item: "Group Work->All Cases"
    And I go to EIM: Create Case to create a new Case:
      | field             | value                     |
      | Name              | testCase                  |
      | Description       | testCase                  |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    And In Key Actions section I click on "Assign" button on Case Details screen
    And I search for "admin lastname" Name in Find User section
    And I click on link with text: "admin lastname"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that Case is assigned to "admin lastname"
    When In Key Actions section I click on "Link to a New Minor Group" button on Case Details screen
    And I create a new Minor Group with following data:
      | field             | value                     |
      | Name              | testMinorGroup            |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I provide and submit a search criteria on All Minor Groups screen:
      | field | value          |
      | Name  | testMinorGroup |
    Then I see "testMinorGroup" link in Matching Matching Minor Groups section
    When I am on Main Menu
    Then I log out