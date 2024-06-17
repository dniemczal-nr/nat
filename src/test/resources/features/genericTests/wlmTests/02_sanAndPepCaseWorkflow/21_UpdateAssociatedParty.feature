#mvn clean verify -Dcucumber.filter.tags="@21_UpdateAssociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmCases
@WlmSanAndPep
@21_UpdateAssociatedParty
@TESTAUTOAI-698

Feature: WLM - S&P - 021 - Case - Update Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Specified user can Update Associated Party on Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Type/Sub-Type | Sanctions & PEP     |
      | Date From     | 01/05/2009          |
      | Status        | Under Investigation |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Case Details Page
    And I add personal Associated Party by clicking plus icon on Case Details Page
    Then I assert that remembered Associated Party is present on Case Details Page
    When I select the first available Associated Party on Associated Parties Page
    And I update Associated Information about Occupation Details and remember it on Associated Party Details Page
    Then I assert that remembered Associated Party Occupation is changed on Case Details Page

    Examples:
      | user  |
      | admin |