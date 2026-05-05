#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-2576" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-2576
@aml_regression
@aml_regression_set_02
@full_regression

Feature: [VMNRUPGRX-2576] User is unable to search AML Alerts with Product type field

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in All Alerts are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
      | Status          | New                       |
    Then I see at least: "1" rows in All Alerts section
    And I assert that I am on the "View: Generic" screen on All Alerts Page
    And I assert that I can see any element with the following texts
      | Alert Identifier             |
      | Type/Sub-Type                |
      | Description                  |
      | Age in days                  |
      | Assigned To                  |
      | Main Customer                |
      | Customer Segment             |
      | Customer Previously Reported |
      | Case Name                    |
      | Priority                     |
      | Status                       |
      | Main Employee Name           |
      | Score                        |
      | Organization Unit            |
      | Related Cases                |
      | Other Details                |
      | Due Date                     |

    Examples:
      | user  |
      | admin |

