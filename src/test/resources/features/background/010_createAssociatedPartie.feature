#mvn clean verify -Dcucumber.filter.tags="@createAssociatedParties" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@010_createAssociatedParties
@createAssociatedParties

Feature: 010 - Create a set of the Associated Parties

  Background:
    Given I open NetReveal Environment

  @createPersonalAssociatedParties
  Scenario Outline: 010 - Personal Associated Parties are created
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I select the create <type> Associated Party button
    Then I fill the New Associated Party pop up window's fields for <type>

    Examples:
      | user  | type     |
      | admin | Personal |
      | admin | Personal |
      | admin | Personal |
      | admin | Personal |
      | admin | Personal |
      | admin | Personal |
      | admin | Personal |
      | admin | Personal |
      | admin | Personal |

  @createCorporateAssociatedParties

  Scenario Outline: 010 - Corporate Associated Parties are created

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I select the create <type> Associated Party button
    Then I fill the New Associated Party pop up window's fields for <type>

    Examples:
      | user  | type      |
      | admin | Corporate |
      | admin | Corporate |
      | admin | Corporate |
      | admin | Corporate |
      | admin | Corporate |
      | admin | Corporate |
      | admin | Corporate |
      | admin | Corporate |
      | admin | Corporate |
      | admin | Corporate |