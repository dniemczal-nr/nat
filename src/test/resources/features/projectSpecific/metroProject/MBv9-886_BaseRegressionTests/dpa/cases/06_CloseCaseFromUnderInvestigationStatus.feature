#mvn clean verify -Dcucumber.filter.tags="@06_CloseCaseFromUnderInvestigationStatusDpa" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Dpa_closing
@Dpa_cases
@06_AmlCloseCaseStatusDpa

Feature: AML - Permissions - 06 - Case - Close case from Under Investigation status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can perform close case from Under Investigation status action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" and type "AML - Suspicious Activity" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Close" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Closed" on Case Details Page

    Examples:
      | user  | status              |
      | admin | Case QA             |

  Scenario Outline: Checking if user with permissions can perform close case from Under Investigation status action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "<status>" and type "AML - Suspicious Activity" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I am getting Case ID from main content on Case Details Page
    And I click key action type: "Close" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Closed" on Case Details Page
    When I change closed_timestamp for closed case for dpa purposes and set year <year>

    Examples:
      | user  | status              | year |
      | admin | Under Investigation | 2010 |
      | admin | Under Investigation | 2023 |
