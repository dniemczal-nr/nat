#mvn clean verify -Dcucumber.filter.tags="@35_UnlinkFromCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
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
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                  |
      | Name              | TF Case Test timestamp |
      | Description       | Test Create TF Case    |
      | Type/Sub-Type     | Sanctions & PEP        |
      | Organization Unit | Group                  |
    Then I see successfully created Case on case Details Page
    When I navigate to "Entities" tab on Case Details Page
    And I navigate to "Related Cases" Tab in Entities Tab on Case Details Page
    And I link another Case to current Case in Related Cases tab on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Linked Case is not present on Case Details Page

    Examples:
      | user  |
      | admin |