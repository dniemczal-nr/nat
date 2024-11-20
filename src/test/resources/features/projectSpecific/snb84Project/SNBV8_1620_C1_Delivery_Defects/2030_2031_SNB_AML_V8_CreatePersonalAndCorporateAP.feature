#mvn clean verify -Dcucumber.filter.tags="@2030_2031_SNB_AML_V8_CreatePersonalAndCorporateAP" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1620_C1DeliveryDefects
@2030_2031_SNB_AML_V8_CreatePersonalAndCorporateAP

Feature: SNBV8-2030-2031 - Create Personal And Corporate AP

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create Personal AP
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

  Scenario Outline: Create Corporate AP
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