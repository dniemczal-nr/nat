#mvn clean verify -Dcucumber.filter.tags="@333_Check_Duplicates_Status_In_filters" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@333_Check_Duplicates_Status_In_filters
@BHFS-3021
@screenshot

Feature: Project Specific - 333 - Check for duplicates of Status in filters

  Background:
    Given I open NetReveal Environment

  @BHFS-4297
  @BHFS-4298
  Scenario Outline: Check for duplicates of Status in filters
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "<viewType>" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "<active/inactive_1>" from dropdown list with name: "ACTIVE_FLAG"
    Then I do not see option value: "<status>" from dropdown list with name: "STATUS_ID"
    When I select value: "<active/inactive_2>" from dropdown list with name: "ACTIVE_FLAG"
    Then I see one value: "<status>" in dropdown list with name: "STATUS_ID"
    When I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I click element by id: "Search"
    Then I see at least: "1" rows in All Alerts section
    And I see one option: "<status>" from dropdown list with id: "EIMBHFS_AlertsSearchResults_interactiveListTable_EIMBHFS_AlertStatusResourceKey_filterCell_0"
    When I select option: "<status>" from dropdown list with id: "EIMBHFS_AlertsSearchResults_interactiveListTable_EIMBHFS_AlertStatusResourceKey_filterCell_0"
    Then I see at least: "1" rows in All Alerts section

    Examples:
      | user   | viewType           | active/inactive_1 | status       | active/inactive_2 |
      | admin  | Generic            | Inactive          | Under Review | Active            |
#      | admin  | Watch List Manager | Inactive          | Under Review | Active            |
      | admin  | Generic            | Active            | Confirmed    | Inactive          |
#      | admin  | Watch List Manager | Active            | Confirmed    | Inactive          |