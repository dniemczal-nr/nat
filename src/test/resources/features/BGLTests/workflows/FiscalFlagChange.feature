#mvn clean verify -Dtags="@FiscalFlagChange" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@FiscalFlagChange
@BGL
@BGLN
@EBE000407-215

Feature: Priority flag change for cases (Suspicious Fact Analysis)
  Description:

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Fiscal flag change for cases with active status - L3 Investigator
    When I log into NetReveal as "l3_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "<active status>"
    And I am on All Cases Page and I select the first not locked case from the list

    And I am on Case Details page and I change Fiscal flag to "yes"
    And I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "yes"
    And I am on Case Details page and I change Fiscal flag to "no"
    And I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "no"
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Fiscal Flag   |
      | Comment     | changed to value: Y  |
      | PerformedBy | Demo L3 Investigator |
      | fromStatus  | <active status>      |
      | toStatus    | <active status>      |
      | Reason      | Update Fiscal Flag   |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Fiscal Flag   |
      | Comment     | changed to value: N  |
      | PerformedBy | Demo L3 Investigator |
      | fromStatus  | <active status>      |
      | toStatus    | <active status>      |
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

  Scenario Outline: Fiscal flag change for cases (17-24)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "<status>"
    And I am on All Cases Page and I filter the list with user Assignee "<assignedTo>"
    And I am on All Cases Page and I select the first not locked case from the list
    Then I am on Case Details Page and I assert that fiscal flag change is not available
    And I am on Case Details Page and I click Assign to me action button
    And I am on Case Details page and I change Fiscal flag to "yes"
    And I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "yes"
    And I am on Case Details page and I change Fiscal flag to "no"
    And I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Fiscal flag is set to "no"
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Fiscal Flag   |
      | Comment     | changed to value: Y  |
      | PerformedBy | Demo L3 Investigator |
      | fromStatus  | <active status>      |
      | toStatus    | <active status>      |
      | Reason      | Update Fiscal Flag   |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Fiscal Flag   |
      | Comment     | changed to value: N  |
      | PerformedBy | Demo L3 Investigator |
      | fromStatus  | <active status>      |
      | toStatus    | <active status>      |
      | Reason      | Update Fiscal Flag   |
    And I am on Main Menu
    And I am logging out
    Examples:
      | user            | status                   | assignedTo           |
      | l2_investigator | Suspicious Fact Analysis | Demo L2 Investigator |
      | l2_investigator | Awaiting information     | Demo L2 Investigator |
      | l2_investigator | Update SAR/Investigation | Demo L2 Investigator |
      | l2_investigator | SAR Ready                | Demo L2              |
      | L1_Analyst      | In Progress              | Demo L1              |
      | L1_Analyst      | Awaiting Information     | Demo L1              |
      | L1_QA           | Reopened After QA        | Demo L1              |
      | L1_QA           | Quality Assurance        | Demo L1              |
      | l2_investigator | Under Investigation      | Demo L2              |

  Scenario:  Fiscal flag change for cases - linked alert
    When I log into NetReveal as "l2_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "Under Investigation"
    And I am on All Cases Page and I filter the list with user Assignee "Demo L2"
    And I am on All Cases Page and I select the first not locked case from the list
    Then I am on Case Details Page and I assert that fiscal flag change is not available
    And I am on Case Details page and I select the first alert from Current Alerts
    Then I am on Alert Details Page and I assert that fiscal flag change is not available
    And I am on Alert Details Page and I go to attached case
    And I am on Case Details Page and I click Assign to me action button
    And I am on Case Details page and I change Fiscal flag to "yes"
    And I am on Case Details page and I see success label
    And I am on Case Details page and I select the first alert from Current Alerts
    And I am on Alert Details Page and I change fiscal flag to "yes"
