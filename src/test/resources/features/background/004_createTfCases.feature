#mvn clean verify -Dcucumber.filter.tags="@createTfCases" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# Author: Bartosz Galazka (Poznan Office)

@Background
@CreateCases
@CreateTfCases

Feature: Workflow Actions that create Transaction Filtering cases with relevant statuses

  Background:
    Given I open NetReveal Environment

  @TfCaseClosed
  Scenario Outline: Create Transaction Filtering Case with Closed status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I hove over element with title: "Create New Case"
    And I click button with label: "Transaction Filtering"
    And I enter unique value including: "Test" to text field: "CASE_NAME"
    And I click button with label: "Update Case Details"
    And I wait for end of the processing
    And I hove over Key Actions button
    And I click button with label: "Close"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Case status is "Closed" on Case Details Page

    Examples:
      | No |
      | 1  |
      | 2  |
      | 3  |
      | 4  |
      | 5  |
      | 6  |
      | 7  |
      | 8  |
      | 9  |
      | 10 |

  @TfCaseUnderInvestigation
  Scenario Outline: Create Transaction Filtering Case with Under Investigation status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I hove over element with title: "Create New Case"
    And I click button with label: "Transaction Filtering"
    And I enter unique value including: "Test" to text field: "CASE_NAME"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I click button with label: "Update Case Details"
    And I wait for end of the processing
    Then I assert that Case status is "Under Investigation" on Case Details Page

    Examples:
      | No |
      | 1  |
      | 2  |
      | 3  |
      | 4  |
      | 5  |
      | 6  |
      | 7  |
      | 8  |
      | 9  |
      | 10 |
      | 11 |
      | 12 |
      | 13 |
      | 14 |
      | 15 |
      | 16 |
      | 16 |
      | 17 |
      | 18 |
      | 19 |
      | 20 |
      | 21 |
      | 22 |
      | 23 |
      | 24 |
      | 25 |
      | 26 |
      | 27 |
      | 28 |
      | 29 |

  @TfCaseAwaitingInformation
  Scenario Outline: Create Transaction Filtering Case with Awaiting Information status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I hove over element with title: "Create New Case"
    And I click button with label: "Transaction Filtering"
    And I enter unique value including: "Test" to text field: "CASE_NAME"
    And I click button with label: "Update Case Details"
    And I wait for end of the processing
    And I hove over Key Actions button
    And I click button with label: "Request Info"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Case status is "Awaiting Information" on Case Details Page

    Examples:
      | No |
      | 1  |
      | 2  |
      | 3  |
      | 4  |
      | 5  |
      | 6  |
      | 7  |
      | 8  |
      | 9  |
      | 10 |
      | 11 |
      | 12 |
      | 13 |
      | 14 |
      | 15 |

  #NR JOB changing status to QA probably does not work
  @TfCaseQA
  Scenario Outline: Create Transaction Filtering Case with Under Investigation status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I hove over element with title: "Create New Case"
    And I click button with label: "Transaction Filtering"
    And I enter unique value including: "Test" to text field: "CASE_NAME"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I click button with label: "Update Case Details"
    And I wait for end of the processing
    And I hove over Key Actions button
    And I click button with label: "Close"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I wait here for: "2" seconds
    Then I assert that Case status is "Closed" on Case Details Page
    When I click button with label: "Re-Open"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I assert that Case status is "Under Investigation" on Case Details Page
    And I click button with label: "Close"

    Examples:
      | No |
      | 1  |
      | 2  |
      | 3  |
      | 4  |
      | 5  |
      | 6  |
      | 7  |
      | 8  |
      | 9  |
      | 10 |
      | 11 |
      | 12 |
      | 13 |
      | 14 |
      | 15 |