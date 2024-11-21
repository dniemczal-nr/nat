#mvn clean verify -Dcucumber.filter.tags="@2030_SNB_AML_V8_CreateCorporateAssociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1620_C1DeliveryDefects
@2030_SNB_AML_V8_CreateCorporateAssociatedParty

Feature: SNBV8-2030 - Create Corporate Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Corporate Associated Party
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I wait for end of the processing
    And I create new Corporate Associated Party on Associated Parties Page
    And I search Associated Party with specific name on Associated Parties Page
    Then I assert that Associated Party is created and contains data entered during creation on Associated Parties Page

    Examples:
      | user  |
      | admin |