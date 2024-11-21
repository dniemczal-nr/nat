#mvn clean verify -Dcucumber.filter.tags="@2031_SNB_AML_V8_CreatePersonalAssociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PsBackground
@2031_SNB_AML_V8_CreatePersonalAssociatedParty

Feature: SNBV8-2031 - Create Personal Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Personal Associated Party
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I wait for end of the processing
    And I create new Personal Associated Party on Associated Parties Page
    And I search Associated Party with specific name on Associated Parties Page
    Then I assert that Associated Party is created and contains data entered during creation on Associated Parties Page

    Examples:
      | user  |
      | admin |