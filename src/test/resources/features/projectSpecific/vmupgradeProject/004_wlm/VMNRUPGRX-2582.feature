#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-2582" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-2582
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-2582] - Detection - Subjects VM FF - Full VMUK Subject against Full WC Sanctions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in popup are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I select value: "Subjects VM" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "AML Analytics FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Employees VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I select value: "Subjects VM FF" from multi-choice dropdown list with name: "DATA_SOURCE_ID"
    And I enter value: "01/01/2015" to text field with Id: "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM"
    And I click button with label: "Submit"
    And I click on element with XPath: "//a[@title='Report: Batch Report']"
    And I click element by id: "chart2"
    And I scroll to element with id: "chart6"
    Then I assert that I can see any element with the following texts
      | Virgin Money UK(100%) |
    And I assert table with name "dc-table-column _0" has at least one row
    When I click on element with XPath: "//table[@id='dcDataTable']//td[contains(@class, 'dc-table-column _0')]/a"
    And I compare value: "<string>" with: "<string>"




    Examples:
      | user  |
      | admin |
