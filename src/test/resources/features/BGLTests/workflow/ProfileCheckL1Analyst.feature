#mvn clean verify -Dtags="@ProfileCheckL1Analyst" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ProfileCheckL1Analyst
@BGL
@BGLN
@EBE000407-226
@todo

  #todo: lw0 remove ignore when done
@ignore

Feature: Priority flag change for cases (Suspicious Fact Analysis)
  Description:

  Background:
    Given I open NetReveal Environment

    #todo: lw0: test in development

  Scenario Outline: Create and update L1 Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value              |
      | Description   | AutoTest           |
      | Type/Sub-Type | CA - Non Sensitive |
      | Score         | 8888               |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I am on Alert Details Page and I assign the alert to myself
    #todo: lw0: implement steps
    And I am on Alert Details Page and I change alerts description
    Then I assert that action is visible in audit log and has correct data:
      | Action     | Update Alert    |
      | FromStatus | Assigned        |
      | ToStatus   | Assigned        |
      | Reason     | Update Required |
    And I am on Main Menu
    And I am logging out

    Examples:
      | user                       |
      | l1 analyst commercial      |
      | l1 analyst merchant        |
      | l1 analyst private banking |
      | l1 analyst retail banking  |

  Scenario Outline: L1 alert - request info / info result
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value              |
      | Description   | AutoTest           |
      | Type/Sub-Type | CA - Non Sensitive |
      | Score         | 8888               |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I click Request Information Action Button
    And I provide reason and comment and click save button:
      | todo |
    And I am on Alert Details Page and I click Info Result Action Button
    And I provide reason and comment and click save button:
      | todo |

    And I am on Main Menu
    And I am logging out

    Examples:
      | user                       |
      | l1 analyst commercial      |
      | l1 analyst merchant        |
      | l1 analyst private banking |
      | l1 analyst retail banking  |