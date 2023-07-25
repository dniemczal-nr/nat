#mvn clean verify -Dcucumber.filter.tags="@31_UnlinkFromMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmCases
@WlmSanAndPep
@11_UnlinkFromMinorGroup
@TESTAUTOAI-688

Feature: WLM - S&P - 011 - Case - Unlink Case from Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Unlink Case from Minor Group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I am providing and submitting a search criteria on All Minor Groups Page:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Status        | New             |
    And I select first available Minor Group
    And I navigate to "Cases" tab on Minor Group Details Page
    And I link another Case to this Minor Group on Minor Group Details Page
    And I unlink all Cases from the Minor Group on Minor Group Details Page
    Then I assert that no Case is linked to the Minor Group on Minor Group Details Page

    Examples:
      | user  |
      | admin |