#mvn clean verify -Dcucumber.filter.tags="@PRO_293_Duplicate_UnderInvestigation_And_Closed_Case_Statuses_Differing_Results"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@Smoke_Tests
@PRO_293_Duplicate_UnderInvestigation_And_Closed_Case_Statuses_Differing_Results
@BHFSGEP-7616
@screenshot

Feature: Project Specific - 293 - Duplicate "Under Investigation" and "Closed" Case statuses with differing results

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Duplicate "Under Investigation" and "Closed" Case statuses with differing results
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "<id>" to text field with ValueName: "CASE_IDENTIFIER"
    And I click element by id: "EIM_SearchOtherAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Closed (IDV)" from dropdown list with name: "STATUS_ID"
    And I click element by id: "Search"
    Then I see value: "Closed (IDV)" in cell: "5" in row: "1" in section id: "EIM_ListCaseSearchResults_1_interactiveListTable_wrapper"
    When I click on first Case Name to see Case Details on all Cases Page
    Then I see link with text: "Closed (IDV): Key Actions"
    When I click element by id: "back"
    And I select value: "Under Investigation (IDV)" from dropdown list with name: "STATUS_ID"
    And I click element by id: "Search"
    Then I see value: "Under Investigation (IDV)" in cell: "5" in row: "1" in section id: "EIM_ListCaseSearchResults_1_interactiveListTable_wrapper"
    When I click on first Case Name to see Case Details on all Cases Page
    Then I see link with text: "Under Investigation (IDV): Key Actions"
    When I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    And I click on maximise with id: "outerSectionEIM_CaseFilter"
    And I select value: "Under Investigation (IDV)" from dropdown list with name: "STATUS_ID"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I click element by id: "Search"
    Then I see value: "Under Investigation (IDV)" in cell: "4" in row: "1" in section id: "EIM_MyCases_interactiveListTable_wrapper"

    Examples:
      | user  | id |
      | admin | C% |
