#mvn clean verify -Dcucumber.filter.tags="@GEN_166_CloseMinorGroupDpa" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Dpa_closing
@MinorGroupDpa
@GEN_166_CloseMinorGroupDpa

Feature: Permissions - 166 - Minor Groups - Close Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can execute close key action on minor group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group
    And I am getting Minor Group Name on Minor Group Details Page
    And I select key action type: "Close" on Minor Groups Details Page
    Then I assert that Minor Group status is "Closed"
    When I change closed_timestamp for closed minor group for dpa purposes and set year <year>

    Examples:
      | user  | year |
      | admin | 2010 |
      | admin | 2023 |