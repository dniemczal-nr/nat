#mvn clean verify -Dcucumber.filter.tags="@35_UnlinkFromCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmCases
@WlmSanAndPep
@35_UnlinkFromCase
@TESTAUTOAI-663

Feature: WLM - S&P - 035 - Case - Unlink Case from Another Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Specified user can Unlink Case from Another Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value      |
      | Type/Sub-Type | WLM        |
      | Date From     | 01/05/2009 |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Related Cases" Tab in Entities Tab on Case Details Page
    And I link another Case to current Case in Related Cases tab on Case Details Page
    And I apply the following filters in Related Cases view on Case Details Page:
      | field | value          |
      | Name  | rememberedName |
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Linked Case is not present on Case Details Page

    Examples:
      | user  |
      | admin |