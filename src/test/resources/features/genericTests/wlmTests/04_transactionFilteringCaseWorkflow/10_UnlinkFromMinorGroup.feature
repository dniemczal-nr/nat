#mvn clean verify -Dcucumber.filter.tags="@10_UnlinkFromMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmCases
@WlmTf
@10_UnlinkFromMinorGroup
@TESTAUTOAI-631

Feature: WLM - TF - 010 - Case - Unlink Case from Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Unlink Case from Minor Group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group that has linked to at least one case
    And I navigate to "Cases" tab on Minor Group Details Page
    And I unlink all Cases from the Minor Group on Minor Group Details Page
    Then I assert that no Case is linked to the Minor Group on Minor Group Details Page

    Examples:
      | user  |
      | admin |