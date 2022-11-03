#clean verify -Dcucumber.filter.tags=@SNBV8_903 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_903

Feature: SNBV8-903 - Validating All Matches on Alert Details screen for All Users

  Background:
    Given I open NetReveal Environment

  Scenario Outline: All Matches on Alert Details screen is empty for All Users
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Generic"
    And I enter value: "01/09/2022" to text field with Id: "EIM_AlertsSearch__EIM_SearchAlertCreatedBetween__FROM"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I click element by id: "popup_WLM_AlertKeyInformation_ScoreDetails_EimInt_v47row0__WLM_IndividualScore_v47__WLM_SoreInividualMatchPopup_EimInt_v47"
    Then I see value: "Score Of Individual Match Data" in field: "ui-dialog-title"

    Examples:
      | users              |
      | opsinvestigator    |
      | opssupervisor      |
      | sanctinvestigator  |
      | sanctsupervisor    |