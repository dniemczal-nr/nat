#mvn clean verify -Dtags="@FiscalFlagChange" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@FiscalFlagChange
@BGL
@EBE000407-216
@ignore
  #ignore - cannot guarantee case existance in the system
@todo
  #todo: lw0: ocenić czy to ma sens i poprawić tak żeby miało zagwarantowy case

Feature: Priority flag change for cases (Suspicious Fact Analysis)
  Description:

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Fiscal flag change for cases with active status - L3 Investigator
    When I log into NetReveal as "Test L3 Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "<active status>"
    Then I am on All Cases Page and I select the first not locked case from the list
    When I am on Case Details page and I change Fiscal flag to "yes"
    And I am on Case Details page and I see success label
    Then I am on Case Details page and I assert that Fiscal flag is set to "yes"
    When I am on Case Details page and I change Fiscal flag to "no"
    And I am on Case Details page and I see success label
    Then I am on Case Details page and I assert that Fiscal flag is set to "no"
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Fiscal Flag   |
      | Comment     | changed to value: Y  |
      | PerformedBy | Test L3 Investigator |
      | FromStatus  | <active status>      |
      | ToStatus    | <active status>      |
      | Reason      | Update Fiscal Flag   |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Fiscal Flag   |
      | Comment     | changed to value: N  |
      | PerformedBy | Test L3 Investigator |
      | FromStatus  | <active status>      |
      | ToStatus    | <active status>      |
      | Reason      | Update Fiscal Flag   |
    And I am on Main Menu
    And I am logging out

    Examples:
      | active status              |
      | Awaiting Information       |
      | Under Investigation        |
      | 4-eyes                     |
      | Suspicious Facts Analysis  |
      | SAR Ready                  |
      | SAR Review                 |
      | Challenge                  |
      | Update SAR / Investigation |

  Scenario Outline: Fiscal flag change for cases (17-20)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "<status>"
    And I am on All Cases Page and I filter the list with user Assignee "<assignedTo>"
    And I am on All Cases Page and I select the first not locked case from the list
    Then I am on Case Details Page and I assert that fiscal flag change is not available
    When I am on Case Details Page and I click Assign to me action button
    And I am on Case Details page and I change Fiscal flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "yes"
    When I am on Case Details page and I change Fiscal flag to "no"
    And I am on Case Details page and I see success label
    Then I am on Case Details page and I assert that Fiscal flag is set to "no"
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag  |
      | Comment    | changed to value: Y |
      | FromStatus | <active status>     |
      | ToStatus   | <active status>     |
      | Reason     | Update Fiscal Flag  |
    And I assert that action is visible in case audit log and has correct data:
      | Action     | Update Fiscal Flag  |
      | Comment    | changed to value: N |
      | FromStatus | <active status>     |
      | ToStatus   | <active status>     |
      | Reason     | Update Fiscal Flag  |
    And I am on Main Menu
    And I am logging out

    Examples:
      | user                 | status                     | assignedTo        |
      | Test L2 Investigator | Suspicious Fact Analysis   | Demo BGL group L2 |
      | Test L2 Investigator | Awaiting information       | Demo BGL group L2 |
      | Test L2 Investigator | Update SAR / Investigation | Demo BGL group L2 |
      | Test L2 Investigator | SAR Ready                  | Demo BGL group L2 |

  @EBE000407-236
  Scenario Outline: Fiscal flag change for alerts (21-24)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am on All Alerts Page and I list all alerts
    And I am on All Alerts Page and I filter the list with Status "<status>"
    And I am on All Alerts Page and I filter the list with user Assignee "<assignedTo>"
    And I am on All Alerts Page and I select the first non locked alert from the list
    Then I am on Alert Details Page and I assert that fiscal flag change is not available
    When I am on Alert Details Page and I assign the alert to myself
    And I am on Alert Details Page and I change Fiscal flag to "yes"
    Then I am on Alert Details Page and I see success label
    And I am on Alerts Details page and I assert that Fiscal flag is set to "yes"
    When I am on Alert Details Page and I change Fiscal flag to "no"
    Then I am on Alert Details Page and I see success label
    And I am on Alerts Details page and I assert that Fiscal flag is set to "no"
    And I assert that action is visible in audit log and has correct data:
      | Action     | Update Fiscal Flag  |
      | Comment    | changed to value: Y |
      | FromStatus | <status>            |
      | ToStatus   | <status>            |
      | Reason     | Update Fiscal Flag  |
    And I am on Main Menu
    And I am logging out

    Examples:
      | user                 | status                     | assignedTo        |
      | Test L2 Investigator | Suspicious Fact Analysis   | Demo BGL group L2 |
      | Test L2 Investigator | Awaiting Information       | Demo BGL group L2 |
      | Test L2 Investigator | Update SAR / Investigation | Demo BGL group L2 |
      | Test L2 Investigator | SAR Ready                  | Demo BGL group L2 |

  Scenario:  Fiscal flag change for cases - linked alert
    When I log into NetReveal as "Test L2 Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "SAR Ready"
    And I am on All Cases Page and I filter the list with user Assignee "Demo BGL group L2"
    And I am on All Cases Page and I select the first not locked case from the list
    Then I am on Case Details Page and I assert that fiscal flag change is not available
    When I am on Case Details page and I select the first alert from Current Alerts
    Then I am on Alert Details Page and I assert that fiscal flag change is not available
    When I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Assign to me action button
    And I am on Case Details page and I change Fiscal flag to "yes"
    Then I am on Case Details page and I see success label
    When I am on Case Details page and I assert that Fiscal flag is set to "yes"
    And I am on Case Details page and I select the first alert from Current Alerts
    And I am on Alert Details Page and I change Fiscal flag to "yes"
    Then I am on Alert Details Page and I see success label
    And I am on Main Menu
    And I am logging out