#mvn clean verify -Dtags="@20" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@20
@NetReveal
@AlertDetailsScreen

Feature: 20 Alert Details Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @20-1
  @P2
  @WLM
  @Permissions
  @Visibility
  @Screens
  @Negative
  @AlertDetailsScreenToolbar
  @MyCasesButton
  @CreateNewCaseButton
  @WlmRtSwift
  @TssLevel1
  @Functional
  Scenario Outline: 20-1 Verify that logged user can't see My Cases button in Alert Details screen toolbar
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Alert Source           | <Alert Source>  |
      | Created Between (From) | 01/01/2018      |
      | Active/Inactive        | Active          |
      | Data Source            | <Data Source>   |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I don't see "My Cases button" on toolbar on Alert Details screen
    And I assert that I don't see "Create New Case button" on toolbar on Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-625
    Examples:
      | User Role                                     | Alert Source | Type/Sub-Type          | Data Source |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Real Time    | Filtering Transactions | SWIFT       |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Real Time    | Filtering Transactions | SWIFT       |
      | WLM Real-Time L1 Investigator 4-eyes Required | Real Time    | Filtering Transactions | SWIFT       |

  @ignore
  @20-2
  @P2
  @WLM
  @Permissions
  @Functional
  @Screens
  @Visibility
  @Positive
  @TssLevel1
  Scenario Outline: 20-2 Verify that logged user with <User Role> role can see the Related Alerts section
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Message ID             | EBE000320-625#20-2     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I can see "Related Alerts" tab on Alert Details screen
    When I click on tab with label: "Related Alerts"
    Then I assert that I can see related alerts in the related alerts tab on Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-625
    Examples:
      | User Role                   |
      | WLM Real-Time L1 Supervisor |

  @ignore
  @20-3
  @P2
  @AML
  @Workflows
  @BasePlat
  @Screens
  @Permissions
  @ActionLinkToExistingCase
  @ChangingStatus
  @Positive
  @Functional
  @ActionOnSave
  Scenario Outline: 20-3 Verify that logged user with <User Role> role can Link <Status Before> AML alert to Existing Case and that changes its status to <Status After>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Type/Sub-Type          | AML             |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "Link to Existing Case" button on Alert Details screen
    And I search for cases with following data on Eim Search Cases screen:
      | field           | value |
      | Case Identifier | c%    |
    And I select first case on Eim Search Cases screen
    And I add comment in Action Comment Section without changing Action on Save and click Save button
    Then I assert that I see alert in status "<Status After>" on Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-1036
  @EBE000320-1219
    Examples:
      | User Role        | Status Before | Status After |
      | AML Investigator | New           | Linked       |
      | AML Investigator | Triage        | Linked       |
      | AML Investigator | Escalated     | Linked       |
  @EBE000320-1036
    Examples:
      | User Role      | Status Before | Status After |
      | AML Supervisor | New           | Linked       |
      | AML Supervisor | Triage        | Linked       |
      | AML Supervisor | Escalated     | Linked       |

  @ignore
  @20-4
  @P2
  @AML
  @Workflows
  @BasePlat
  @Permissions
  @ActionLinkToANewCase
  @ChangingStatus
  @Positive
  @Functional
  @ActionOnSave
  Scenario Outline: 20-4 Verify that logged user with <User Role> role can Link <Status Before> AML alert to New Case and that changes its status to <Status After>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
      | Type/Sub-Type          | AML             |
      | Alert Source           | SM              |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "Link to New Case" button on Alert Details screen
    And I add comment in Action Comment Section without changing Action on Save and click Save button
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | <CaseName>                |
      | Description       | <CaseDescription>         |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    Then I assert that the title of the page contains: "<CaseName>"
    When I go to the previous screen by clicking Back button
    Then I assert that I see alert in status "<Status After>" on Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-1219
  @EBE000320-1036
    Examples:
      | User Role        | Status Before | Status After | CaseName            | CaseDescription     |
      | AML Investigator | New           | Linked       | [AUTOTEST] amlCase1 | [AUTOTEST] amlCase1 |
      | AML Investigator | Triage        | Linked       | [AUTOTEST] amlCase2 | [AUTOTEST] amlCase2 |
      | AML Investigator | Escalated     | Linked       | [AUTOTEST] amlCase3 | [AUTOTEST] amlCase3 |
  @EBE000320-1036
    Examples:
      | User Role      | Status Before | Status After | CaseName            | CaseDescription     |
      | AML Supervisor | New           | Linked       | [AUTOTEST] amlCase1 | [AUTOTEST] amlCase1 |
      | AML Supervisor | Triage        | Linked       | [AUTOTEST] amlCase2 | [AUTOTEST] amlCase2 |
      | AML Supervisor | Escalated     | Linked       | [AUTOTEST] amlCase3 | [AUTOTEST] amlCase3 |

  @ignore
  @20-5
  @P2
  @AML
  @Workflows
  @BasePlat
  @Permissions
  @ActionLinkToTheCurrentCase
  @ChangingStatus
  @Positive
  @Functional
  @ActionOnSave
  Scenario Outline: 20-5 Verify that logged user with <User Role> role can Link <Status Before> AML alert to Current Case and that changes its status to <Status After>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | testCase            |
      | Description       | testCase            |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Denmark |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
      | Type/Sub-Type          | AML             |
      | Alert Source           | SM              |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "Link to Current Case" button on Alert Details screen
    And I add comment in Action Comment Section without changing Action on Save and click Save button
    Then I assert that I see alert in status "<Status After>" on Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-1219
  @EBE000320-1036
    Examples:
      | User Role        | Status Before | Status After |
      | AML Investigator | New           | Linked       |
      | AML Investigator | Triage        | Linked       |
      | AML Investigator | Escalated     | Linked       |

  @EBE000320-1036
    Examples:
      | User Role      | Status Before | Status After |
      | AML Supervisor | New           | Linked       |
      | AML Supervisor | Triage        | Linked       |
      | AML Supervisor | Escalated     | Linked       |

  @ignore
  @20-6
  @P2
  @AML
  @Workflows
  @BasePlat
  @Permissions
  @ActionCloseAsSuspicious
  @ActionCloseAsNonSuspicious
  @ActionReOpen
  @ActionUnlink
  @ActionEscalate
  @ActionRevertToTriage
  @ChangingStatus
  @Positive
  @Functional
  Scenario Outline: 20-6 Verify that logged user with <User Role> role can <Action> <Status Before> AML Alert that changes its status to <Status After>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2000        |
      | Type/Sub-Type          | AML               |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status Before>   |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "<Action>" button on Alert Details screen
    And I add comment in Action Comment Section and click Save button
    Then I assert that I see alert in status "<Status After>" on Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-1036
    Examples:
      | User Role        | Active/Inactive | Status Before         | Action                  | Status After          |
      | AML Investigator | Active          | Linked                | Unlink                  | Triage                |
      | AML Investigator | Active          | New                   | Close as Suspicious     | Closed Suspicious     |
      | AML Investigator | Active          | New                   | Close as Non Suspicious | Closed Non Suspicious |
      | AML Investigator | Active          | Triage                | Close as Suspicious     | Closed Suspicious     |
      | AML Investigator | Active          | Triage                | Close as Non Suspicious | Closed Non Suspicious |
      | AML Investigator | Inactive        | Closed Suspicious     | Reopen                  | Triage                |
      | AML Investigator | Inactive        | Closed Non Suspicious | Reopen                  | Triage                |

      | AML Supervisor   | Active          | Linked                | Unlink                  | Triage                |
      | AML Supervisor   | Active          | New                   | Close as Suspicious     | Closed Suspicious     |
      | AML Supervisor   | Active          | New                   | Close as Non Suspicious | Closed Non Suspicious |
      | AML Supervisor   | Active          | Triage                | Close as Suspicious     | Closed Suspicious     |
      | AML Supervisor   | Active          | Triage                | Close as Non Suspicious | Closed Non Suspicious |
      | AML Supervisor   | Inactive        | Closed Suspicious     | Reopen                  | Triage                |
      | AML Supervisor   | Inactive        | Closed Non Suspicious | Reopen                  | Triage                |
  @EBE000320-1036
  @EBE000320-1216
    Examples:
      | User Role        | Active/Inactive | Status Before | Action           | Status After |
      | AML Investigator | Active          | Escalated     | Revert to Triage | Triage       |
      | AML Investigator | Active          | Triage        | Escalate         | Escalated    |
      | AML Supervisor   | Active          | Triage        | Escalate         | Escalated    |
      | AML Supervisor   | Active          | Escalated     | Revert to Triage | Triage       |
  @EBE000320-1036
  @EBE000320-1216
  @EBE000320-1922
    Examples:
      | User Role      | Active/Inactive | Status Before | Action           | Status After |
      | Group CRO Role | Active          | Triage        | Escalate         | Escalated    |
      | Group CRO Role | Active          | Escalated     | Revert to Triage | Triage       |

  @ignore
  @20-7
  @P2
  @AML
  @Workflows
  @BasePlat
  @Permissions
  @ActionClose
  @ActionReopen
  @ChangingStatus
  @Positive
  @Functional
  @EBE000320-1036
  Scenario: 20-7 Verify that logged user with AML Investigator role can close and reopen AML Alert linked to a case
    When I log into NetReveal as "AML Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Active/Inactive        | Active     |
      | Status                 | Triage     |
      | Type/Sub-Type          | AML        |
      | Alert Source           | SM         |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "Link to New Case" button on Alert Details screen
    And I add comment in Action Comment Section and click Save button
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | testCase                  |
      | Description       | testCase                  |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    And In Key Actions section I click on "Close" button on Case Details screen
    And I add comment in Action Comment Section and click Save button
    And I go to the previous screen by clicking Back button
    Then I assert that I see alert in status "Linked Closed" on Alert Details screen
    When I open case related to the alert on Alert Details screen
    And In Key Actions section I click on "Re-Open" button on Case Details screen
    And I add comment in Action Comment Section and click Save button
    And I go to the previous screen by clicking Back button
    Then I assert that I see alert in status "Linked" on Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @20-8
  @P2
  @AML
  @EditAlert
  @Screens
  @BasePlat
  @Workflows
  @Permissions
  @NotChangingStatus
  @Positive
  @Functional
  Scenario Outline: 20-8 Verify that logged user with <User Role> role can edit <Status> AML Alert and it does not change alert's status
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | AML        |
      | Alert Source           | MANUAL     |
      | Active/Inactive        | Active     |
      | Status                 | <Status>   |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I edit alert by replacing "<Field>" field value with "<NewValue>" on Manual AML Alert Details screen
    Then I assert that I see alert in status "<Status>" on Alert Details screen
    And I assert that I see alert's "<Field>" field value equals "<NewValue>" on Manual AML Alert Details Screen
    And I am on Main Menu
    And I log out

  @EBE000320-1036
    Examples:
      | User Role        | Status    | Field       | NewValue |
      | AML Investigator | Triage    | Description | Test01   |
      | AML Investigator | Escalated | Description | Test01   |
      | AML Investigator | Linked    | Description | Test01   |
  @EBE000320-1036
  @EBE000320-1923
    Examples:
      | User Role      | Status    | Field       | NewValue |
      | AML Supervisor | Triage    | Description | Test01   |
      | AML Supervisor | Escalated | Description | Test01   |
      | AML Supervisor | Linked    | Description | Test01   |
  @EBE000320-1036
  @EBE000320-1922
    Examples:
      | User Role      | Status    | Field       | NewValue |
      | Group CRO Role | Triage    | Description | Test01   |
      | Group CRO Role | Escalated | Description | Test01   |
      | Group CRO Role | Linked    | Description | Test01   |

  @ignore
  @P2
  @20-9
  @WLM
  @Permissions
  @Screens
  @Visibility
  @TssLevel1
  @Negative
  @ActionOutcome
  @WlmRtSwift
  @AllMatchesTab
  @Functional
  Scenario Outline: 20-9 Verify that logged <User Role> can't see <Button> button in All Matches section
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Alert Source           | <Alert Source>  |
      | Created Between (From) | 01/01/2018      |
      | Active/Inactive        | Active          |
      | Data Source            | <Data Source>   |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I don't see "<Button>" button on Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-625
  @EBE000320-624
    Examples:
      | User Role                                     | Alert Source | Type/Sub-Type          | Data Source | Button  |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Real Time    | Filtering Transactions | SWIFT       | Exclude |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Real Time    | Filtering Transactions | SWIFT       | Exclude |
      | WLM Real-Time L1 Investigator 4-eyes Required | Real Time    | Filtering Transactions | SWIFT       | Exclude |
      | WLM Real-Time L1 Supervisor                   | Real Time    | Filtering Transactions | SWIFT       | Exclude |

  @ignore
  @20-10
  @P2
  @AML
  @Workflows
  @BasePlat
  @Permissions
  @Negative
  @Functional
  @KeyActionsSection
  Scenario Outline: 20-10 Verify that logged user with <User Role> role cannot perform any workflow action on <Status> AML Alert
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2000        |
      | Type/Sub-Type          | <Type/Sub-Type>   |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Key Actions section is empty on Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-1036
    Examples:
      | User Role             | Active/Inactive | Status                | Type/Sub-Type |
      | AML Read-Only         | Active          | New                   | AML           |
      | AML Read-Only         | Active          | Triage                | AML           |
      | AML Read-Only         | Active          | Escalated             | AML           |
      | AML Read-Only         | Active          | Linked                | AML           |
      | AML Read-Only         | Inactive        | Closed Suspicious     | AML           |
      | AML Read-Only         | Inactive        | Closed Non Suspicious | AML           |
      | AML Read-Only         | Inactive        | Linked Closed         | AML           |

      | AML Quality Assurance | Active          | New                   | AML           |
      | AML Quality Assurance | Active          | Triage                | AML           |
      | AML Quality Assurance | Active          | Escalated             | AML           |
      | AML Quality Assurance | Active          | Linked                | AML           |
      | AML Quality Assurance | Inactive        | Closed Suspicious     | AML           |
      | AML Quality Assurance | Inactive        | Closed Non Suspicious | AML           |
      | AML Quality Assurance | Inactive        | Linked Closed         | AML           |

  @EBE000320-2288
    Examples:
      | User Role     | Active/Inactive | Status                  | Type/Sub-Type |
      | CPL Requestor | Active          | L1 New                  | WLM           |
      | CPL Requestor | Active          | L1 Review Requested     | WLM           |
      | CPL Requestor | Active          | L2 Pending              | WLM           |
      | CPL Requestor | Active          | L2 Awaiting Information | WLM           |
      | CPL Requestor | Active          | L2 Information Received | WLM           |
      | CPL Requestor | Active          | L2 Review Requested     | WLM           |
      | CPL Requestor | Active          | L3 Pending              | WLM           |
      | CPL Requestor | Active          | L3 Review Requested     | WLM           |
      | CPL Requestor | Active          | L3 Awaiting Information | WLM           |
      | CPL Requestor | Active          | L3 Information Received | WLM           |
      | CPL Requestor | Active          | L3 Awaiting Advice      | WLM           |
      | CPL Requestor | Active          | L3 Advice Received      | WLM           |
      | CPL Requestor | Inactive        | L1 Released             | WLM           |
      | CPL Requestor | Inactive        | L2 Released             | WLM           |
      | CPL Requestor | Inactive        | L3 Released             | WLM           |
      | CPL Requestor | Inactive        | L3 Cancelled            | WLM           |
      | CPL Requestor | Inactive        | L3 Frozen               | WLM           |
      | CPL Requestor | Inactive        | L3 Seized               | WLM           |

  @ignore
  @P2
  @20-11
  @WLM
  @Permissions
  @TssLevel1
  @Workflows
  @WorkflowLevel1
  @Positive
  @ActionEscalate
  @ChangingStatus
  Scenario Outline: 20-11 Verify that logged user with <User Role> role can Escalate an alert (<Status Before> -> <Status After>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to "Alert Details" tab on Alert Details screen
    And I note down opened alertID on Alert Details screen
    And I provide outcome "Escalate to L2" for all matches
    Then I assert that I see "Escalate" button in Key Actions section on Alert Details screen
    When I go to EIM: screen by clicking on "Escalate" button on Alert Details screen
    And I select Get next alert Action on Save and save changes
    Then I assert that changed alert has now status "<Status After>" in the database
    And I am on Main Menu
    And I log out

  @EBE000320-622
    Examples:
      | User Role                                     | Status Before    | Status After |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Pending 2    |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Pending 2    |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Pending 2    |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Pending 2    |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Pending 2    |

  @ignore
  @20-12
  @P2
  @WLM
  @AML
  @BasePlat
  @Permissions
  @TssLevel1
  @Workflows
  @WorkflowLevel1
  @Positive
  @ActionAssign
  @NonChangingStatus
  @ChangingStatus
  Scenario Outline: 20-12 Verify that logged user with <User 1 Role> role can <Button> an alert to another user (<Status Before> -> <Status After>, Assigned)
    When I log into NetReveal as "<User 1 Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Type/Sub-Type          | <Type>          |
      | Alert Source           | <Alert Source>  |
      | Created Between (From) | 01/01/2018      |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I see "<Button>" button in Key Actions section on Alert Details screen
    When I go to EIM: screen by clicking on "<Button>" button on Alert Details screen
    And I add comment in Action Comment Section and click Save button
    And I search for "admin lastname" Name in Find User section on EIM Search User screen
    And I select "admin lastname" from search results list in Matching Users section on EIM Search User screen
    Then I assert that I see that "admin lastname" is displayed in Assigned To field on Alert Details screen
    And I assert that I see alert in status "<Status After>" on Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-623
    Examples:
      | User 1 Role                 | Button | Status Before    | Type                   | Alert Source | Status After |
      | WLM Real-Time L1 Supervisor | Assign | New              | Filtering Transactions | Real Time    | New          |
      | WLM Real-Time L1 Supervisor | Assign | Review Requested | Filtering Transactions | Real Time    | New          |
  @EBE000320-1217
  @EBE000320-1036
    Examples:
      | User 1 Role      | Button | Status Before | Type | Alert Source | Status After |
      | AML Investigator | Assign | New           | AML  | SM           | Triage       |
      | AML Investigator | Assign | Triage        | AML  | SM           | Triage       |
      | AML Investigator | Assign | Escalated     | AML  | SM           | Escalated    |

      | AML Supervisor   | Assign | New           | AML  | SM           | Triage       |
      | AML Supervisor   | Assign | Triage        | AML  | SM           | Triage       |
      | AML Supervisor   | Assign | Escalated     | AML  | SM           | Escalated    |
  @EBE000320-1036
  @EBE000320-1922
    Examples:
      | User 1 Role    | Button | Status Before | Type | Alert Source | Status After |
      | Group CRO Role | Assign | New           | AML  |              | Triage       |
      | Group CRO Role | Assign | Triage        | AML  |              | Triage       |
      | Group CRO Role | Assign | Escalated     | AML  |              | Escalated    |

  @ignore
  @P2
  @20-13
  @WLM
  @Permissions
  @Workflows
  @Positive
  @ActionRelease
  @ChangingStatus
  Scenario Outline: 20-13 Verify that logged user with <User Role> role can Release an alert (<Status Before> -> <Status After>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to "Alert Details" tab on Alert Details screen
    And I note down opened alertID on Alert Details screen
    Then I assert that I see "Release" button in Key Actions section on Alert Details screen
    When I click on link with text: "Release"
    And I select Get next alert Action on Save and save changes
    Then I assert that changed alert has now status "<Status After>" in the database
    And I am on Main Menu
    And I log out

  @EBE000320-622
    Examples:
      | User Role                                     | Status Before    | Status After     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Review Requested |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Released         |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Released         |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Released         |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Review Requested |

  @ignore
  @P2
  @20-14
  @WLM
  @Permissions
  @TssLevel1
  @Workflows
  @BasePlat
  @WorkflowLevel1
  @Negative
  @ActionRequestBlock
  @ActionRequestTransactionInformation
  @ActionBlock
  @ActionRelease
  @ActionEscalate
  @ActionAssign
  @ChangingStatus
  @NonChangingStatus
  Scenario Outline: 20-14 Verify that logged user with <User Role> role cannot <Button> an alert in status <Status>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Type/Sub-Type          | <Type/Sub-Type>   |
      | Alert Source           | <Source>          |
      | Created Between (From) | 01/01/2018        |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I cannot see "<Button>" button in Key Actions sections on Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-622
    Examples:
      | User Role                                     | Active/Inactive | Type/Sub-Type          | Source    | Status           | Button                          |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Active          | Filtering Transactions | Real Time | New              | Request Block                   |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Active          | Filtering Transactions | Real Time | New              | Request Transaction Information |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Active          | Filtering Transactions | Real Time | Review Requested | Block                           |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Active          | Filtering Transactions | Real Time | New              | Assign                          |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Active          | Filtering Transactions | Real Time | Review Requested | Assign                          |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Active          | Filtering Transactions | Real Time | New              | Request Block                   |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Active          | Filtering Transactions | Real Time | New              | Request Transaction Information |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Active          | Filtering Transactions | Real Time | Review Requested | Block                           |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Active          | Filtering Transactions | Real Time | New              | Assign                          |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Active          | Filtering Transactions | Real Time | Review Requested | Assign                          |
      | WLM Real-Time L1 Investigator 4-eyes Required | Active          | Filtering Transactions | Real Time | New              | Request Block                   |
      | WLM Real-Time L1 Investigator 4-eyes Required | Active          | Filtering Transactions | Real Time | New              | Request Transaction Information |
      | WLM Real-Time L1 Investigator 4-eyes Required | Active          | Filtering Transactions | Real Time | Review Requested | Block                           |
      | WLM Real-Time L1 Investigator 4-eyes Required | Active          | Filtering Transactions | Real Time | New              | Assign                          |
      | WLM Real-Time L1 Investigator 4-eyes Required | Active          | Filtering Transactions | Real Time | Review Requested | Assign                          |
      | WLM Real-Time L1 Investigator 4-eyes Required | Active          | Filtering Transactions | Real Time | Review Requested | Escalate                        |
      | WLM Real-Time L1 Investigator 4-eyes Required | Active          | Filtering Transactions | Real Time | Review Requested | Release                         |
  @EBE000320-1036
  @EBE000320-1922
    Examples:
      | User Role      | Active/Inactive | Type/Sub-Type | Source | Status                | Button                  |
      | Group CRO Role | Active          | AML           |        | New                   | Close as Suspicious     |
      | Group CRO Role | Active          | AML           |        | New                   | Close as Non Suspicious |
      | Group CRO Role | Active          | AML           |        | New                   | Link to Existing Case   |
      | Group CRO Role | Active          | AML           |        | New                   | Link to Current Case    |
      | Group CRO Role | Active          | AML           |        | New                   | Link to New Case        |
      | Group CRO Role | Active          | AML           |        | Triage                | Close as Suspicious     |
      | Group CRO Role | Active          | AML           |        | Triage                | Close as Non Suspicious |
      | Group CRO Role | Active          | AML           |        | Triage                | Link to Existing Case   |
      | Group CRO Role | Active          | AML           |        | Triage                | Link to Current Case    |
      | Group CRO Role | Active          | AML           |        | Triage                | Link to New Case        |
      | Group CRO Role | Active          | AML           |        | Escalated             | Close as Suspicious     |
      | Group CRO Role | Active          | AML           |        | Escalated             | Close as Non Suspicious |
      | Group CRO Role | Active          | AML           |        | Escalated             | Link to Existing Case   |
      | Group CRO Role | Active          | AML           |        | Escalated             | Link to Current Case    |
      | Group CRO Role | Active          | AML           |        | Escalated             | Link to New Case        |
      | Group CRO Role | Active          | AML           |        | Linked                | Unlink                  |
      | Group CRO Role | Inactive        | AML           |        | Closed Suspicious     | Re-open                 |
      | Group CRO Role | Inactive        | AML           |        | Closed Non Suspicious | Re-open                 |

  @ignore
  @20-15
  @P2
  @WLM
  @Permissions
  @TssLevel1
  @Workflows
  @WorkflowLevel1
  @Positive
  @ActionAddNote
  @NonChangingStatus
  Scenario Outline: 20-15 Verify that logged user with <User Role> role can Add Note to an alert
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | New                    |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to Notes tab on Alert Details screen
    Then I assert that I can see the Add Note icon on Alert Details screen
    When I click on Add a note to alert icon, populate text field with "Test" value on Add Note pop-up and save changes on Alert Details screen
    Then I assert that a record "Test" is added in the Notes tab on Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-623
    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @ignore
  @20-16
  @P2
  @WLM
  @Permissions
  @Permissions
  @Visibility
  @Screens
  @Negative
  @RelatedAlertsTab
  @TssLevel1
  @Functional
  Scenario Outline: 20-16 Verify that logged user with <User Role> role can't see the Related Alerts section
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Message ID             | EBE000320-625#20-16    |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I can't see Related Alerts tab on Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-625
    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @20-17
  @P2
  @NetRevealSanity
  @WLM
  @FilteringTransactions
  @Batch
  @ChangingStatus
  @ActionMatch
  @ActionConfirm
  @Positive
  @Functional
  Scenario: 20-17 Verify that logged user can perform Match and Confirm actions on Filtering Transactions batch alert
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Active/Inactive        | Active                 |
      | Status                 | New                    |
      | Source                 | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "Assign" button on Alert Details screen
    And I search for "admin lastname" Name in Find User section on EIM Search User screen
    And I select "admin lastname" from search results list in Matching Users section on EIM Search User screen
    And I add comment in Action Comment Section and click Save button
    Then I assert that I see that "admin lastname" is displayed in Assigned To field on Alert Details screen
    When I go to EIM: screen by clicking on "Match" button on Alert Details screen
    Then I assert that success message is displayed
    When I go to EIM: screen by clicking on "Confirm" button on Alert Details screen
    And I add comment in Action Comment Section and click Save button
    Then I assert that I see alert in status "Confirmed" on Alert Details screen
    And I am on Main Menu
    And I log out

  @20-18
  @NetRevealSanity
  @P2
  @WLM
  @Sanctions&Pep
  @RealTime
  @ChangingStatus
  @ActionMatch
  @Positive
  @Functional
  Scenario: 20-18 Verify that logged user can perform Match action on Sanctions & Pep alert
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 26/05/2020      |
      | Active/Inactive        | Active          |
      | Status                 | New             |
      | Type/Sub-Type          | Sanctions & PEP |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "Assign" button on Alert Details screen
    And I search for "admin lastname" Name in Find User section on EIM Search User screen
    And I select "admin lastname" from search results list in Matching Users section on EIM Search User screen
    And I add comment in Action Comment Section and click Save button
    Then I assert that I see that "admin lastname" is displayed in Assigned To field on Alert Details screen
    When I go to EIM: screen by clicking on "Match" button on Alert Details screen
    Then I assert that I see alert in status "Suspected" on Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @20-19
  @P2
  @AML
  @BasePlat
  @Workflows
  @Negative
  @NonChangingStatus
  @StatusClosedByRiskEventTriage
  @EBE000320-1242
  @EBE000320-1520
  Scenario: 20-19 Verify that AML alert can exist in status 'Closed by Risk Event Triage' and can't be moved back to any other status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I provide and submit following values on Create Alert screen:
      | field             | value                                  |
      | Description       | [AutoTest]AmlSaClosedByRiskEventTriage |
      | Type/Sub-Type     | AML - Suspicious Activity              |
      | Organization Unit | Nordea Bank Denmark                    |
      | Alert Reason      | Money Laundering                       |
      | Score             | 10                                     |
    And I note down opened alertID on Alert Details screen
    And I update status of created alert to "Closed by Risk Event Triage" in DB
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                       |
      | Created Between (From) | 26/05/2020                  |
      | Active/Inactive        | Inactive                    |
      | Status                 | Closed by Risk Event Triage |
      | Type/Sub-Type          | AML - Suspicious Activity   |
      | Alert Source           | MANUAL                      |
    Then I assert that I see at least one alert in Matching Alerts section on All Alerts screen
    When I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Key Actions section is empty on Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @20-20
  @AML
  @Permissions
  @P2
  @Visibility
  @Negative
  @Functional
  Scenario Outline: 20-20 Verify that logged user with <User> role cannot edit details of <Active/Inactive> alert in <Status> status
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Type/Sub-Type          | AML               |
      | Alert Source           | MANUAL            |
      | Created Between (From) | 01/01/2018        |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I cannot edit the alert's details on the Manual Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-1036
    Examples:
      | User                  | Active/Inactive | Status                      |
      | AML Investigator      | Inactive        | Linked Closed               |
      | AML Investigator      | Inactive        | Closed Suspicious           |
      | AML Investigator      | Inactive        | Closed Non Suspicious       |
      | AML Investigator      | Inactive        | Closed by Risk Event Triage |

      | AML Supervisor        | Inactive        | Linked Closed               |
      | AML Supervisor        | Inactive        | Closed Suspicious           |
      | AML Supervisor        | Inactive        | Closed Non Suspicious       |
      | AML Supervisor        | Inactive        | Closed by Risk Event Triage |

      | Group CRO Role        | Inactive        | Linked Closed               |
      | Group CRO Role        | Inactive        | Closed Suspicious           |
      | Group CRO Role        | Inactive        | Closed Non Suspicious       |
      | Group CRO Role        | Inactive        | Closed by Risk Event Triage |

      | AML Read-Only         | Active          | Triage                      |
      | AML Read-Only         | Active          | Escalated                   |
      | AML Read-Only         | Active          | Linked                      |
      | AML Read-Only         | Inactive        | Linked Closed               |
      | AML Read-Only         | Inactive        | Closed Suspicious           |
      | AML Read-Only         | Inactive        | Closed Non Suspicious       |
      | AML Read-Only         | Inactive        | Closed by Risk Event Triage |

      | AML Quality Assurance | Active          | Triage                      |
      | AML Quality Assurance | Active          | Escalated                   |
      | AML Quality Assurance | Active          | Linked                      |
      | AML Quality Assurance | Inactive        | Linked Closed               |
      | AML Quality Assurance | Inactive        | Closed Suspicious           |
      | AML Quality Assurance | Inactive        | Closed Non Suspicious       |
      | AML Quality Assurance | Inactive        | Closed by Risk Event Triage |

  @ignore
  @20-21
  @AML
  @Permissions
  @P2
  @Visibility
  @Negative
  @Functional
  @EBE000320-1162
  Scenario Outline: 20-21 Verify that it is impossible to move an AML alert into 'Closed by Risk Event Triage' status by any workflow available for the user
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                     |
      | Created Between (From) | 01/01/2018                |
      | Type/Sub-Type          | AML - Suspicious Activity |
      | Active/Inactive        | <Active/Inactive>         |
      | Status                 | <Status>                  |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I see "<NumberOfActions>" Key Actions which cannot move an alert into the 'Closed by Risk Event Triage' status
    And I am on Main Menu
    And I log out

  @EBE000320-1036
    Examples:
      | User Role        | Active/Inactive | Status                | NumberOfActions |
      | AML Investigator | Active          | New                   | 6               |
      | AML Investigator | Active          | Triage                | 7               |
      | AML Investigator | Active          | Linked                | 1               |
      | AML Investigator | Inactive        | Linked Closed         | 0               |
      | AML Investigator | Active          | Escalated             | 7               |
      | AML Investigator | Inactive        | Closed Suspicious     | 1               |
      | AML Investigator | Inactive        | Closed Non Suspicious | 1               |

  @EBE000320-1036
  @EBE000320-1216
    Examples:
      | User Role      | Active/Inactive | Status                | NumberOfActions |
      | AML Supervisor | Active          | New                   | 6               |
      | AML Supervisor | Active          | Triage                | 7               |
      | AML Supervisor | Active          | Linked                | 1               |
      | AML Supervisor | Inactive        | Linked Closed         | 0               |
      | AML Supervisor | Active          | Escalated             | 7               |
      | AML Supervisor | Inactive        | Closed Suspicious     | 1               |
      | AML Supervisor | Inactive        | Closed Non Suspicious | 1               |

  @ignore
  @20-22
  @AML
  @Positive
  @Functional
  @NetReveal
  @P2
  @EBE000320-1549
  Scenario Outline: 20-22 Verify that for an <Type/Sub-Type> alert, all required alert sub-categories are available on the Manual Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Active/Inactive        | Active          |
      | Alert Source           | MANUAL          |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I select the "Cash" alert category on the Manual Alert Details screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details screen:
      | Large cash deposit amount(s)    |
      | Large cash withdrawal amount(s) |
      | Large volume of cash deposits   |
      | Multiple cash deposits          |
      | Multiple cash withdrawals       |
      | Unusual foreign exchange        |
    When I select the "Cheque" alert category on the Manual Alert Details screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details screen:
      | Large cheque transaction amount(s)      |
      | Large volume of cheque transactions     |
      | Multiple cheques from different sources |
    When I select the "Deposits" alert category on the Manual Alert Details screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details screen:
      | Deposit(s) from high risk country |
      | Multiple Branches                 |
      | Unusually high deposit volume     |
      | Unusually high deposit amount(s)  |
      | Unusual safe deposit box activity |
    When I select the "Other" alert category on the Manual Alert Details screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details screen:
      | Intended Use breach |
      | Tip off             |
    When I select the "Suspicious Presentation" alert category on the Manual Alert Details screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details screen:
      | Branch distant from customer address         |
      | Customer reluctant to provide information    |
      | Identification concerns                      |
      | Incomplete/Inconsistent customer information |
      | Suspicious behaviour                         |
    And I am on Main Menu
    And I log out

    Examples:
      | Type/Sub-Type             |
      | AML                       |
      | AML - Suspicious Activity |

  @ignore
  @20-23
  @OrganizationUnit
  @Positive
  @Functional
  @NetReveal
  @P2
  @EBE000320-1549
  Scenario: 20-23 Verify that all required Organization Units are available in the Organization Unit dropdown on the Manual Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Active/Inactive        | Active     |
      | Alert Source           | MANUAL     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that the following values are present in the Organization Unit dropdown on the Manual Alert Details screen:
      | Nordea Bank Denmark                |
      | Nordea Bank Denmark - CBB          |
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank Denmark - PeB          |
      | Nordea Bank Denmark - Wealth       |
      | Nordea Bank Denmark - Wholesale    |
      | Nordea Bank Estonia                |
      | Nordea Bank Estonia - Employee     |
      | Nordea Bank Finland                |
      | Nordea Bank Finland - CBB          |
      | Nordea Bank Finland - Employee     |
      | Nordea Bank Finland - PeB          |
      | Nordea Bank Finland - Wealth       |
      | Nordea Bank Finland - Wholesale    |
      | Nordea Bank Frankfurt              |
      | Nordea Bank Frankfurt - Employee   |
      | Nordea Bank Frankfurt - Wholesale  |
      | Nordea Bank London                 |
      | Nordea Bank London - Employee      |
      | Nordea Bank London - Wholesale     |
      | Nordea Bank Luxembourg             |
      | Nordea Bank Luxembourg - Employee  |
      | Nordea Bank Luxembourg - Wholesale |
      | Nordea Bank Norway                 |
      | Nordea Bank Norway - CBB           |
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Norway - PeB           |
      | Nordea Bank Norway - Wealth        |
      | Nordea Bank Norway - Wholesale     |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - CBB           |
      | Nordea Bank Sweden - Employee      |
      | Nordea Bank Sweden - PeB           |
      | Nordea Bank Sweden - Wealth        |
      | Nordea Bank Sweden - Wholesale     |
      | Nordea Group                       |
      | Shared                             |
    And I am on Main Menu
    And I log out

  @ignore
  @20-25
  @P2
  @AML
  @Permissions
  @Functional
  @Positive
  Scenario Outline: 20-25 Verify that user logged with <User Role> role can access Alert Details screen from My Active Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                     |
      | Type/Sub-Type          | AML - Suspicious Activity |
      | Created Between (From) | 01/01/2018                |
      | Active/Inactive        | Active                    |
      | Status                 | Triage                    |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "Assign" button on Alert Details screen
    And I populate mandatory fields on Action Comment Section and click Save button
    And I search for "<User Name>*" Name in Find User section on EIM Search User screen
    And I click on link with text: "<User Name>"
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I provide and submit a search criteria on My Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
    And I open the first not locked alert from the search results list on My Alerts screen
    Then I assert that the title of the page contains: "Alert:"
    And I am on Main Menu
    And I log out

  @EBE000320-1036
    Examples:
      | User Role        | User Name           |
      | AML Investigator | qa_aml_investigator |
      | AML Supervisor   | qa_aml_supervisor   |
      | Group CRO Role   | qa_group_cro        |
      | AML Read-Only    | qa_aml_read_only    |
  @EBE000320-1036
  @EBE000320-1934
    Examples:
      | User Role             | User Name                |
      | AML Quality Assurance | QA_aml_quality_assurance |

  @ignore
  @20-26
  @P2
  @AML
  @Permissions
  @Functional
  @Positive
  Scenario Outline: 20-26 Verify that user logged with <User Role> role can access Alert Details screen from All Alerts screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                     |
      | Type/Sub-Type          | AML - Suspicious Activity |
      | Created Between (From) | 01/01/2018                |
      | Active/Inactive        | Active                    |
      | Status                 | Triage                    |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that the title of the page contains: "Alert:"
    And I am on Main Menu
    And I log out

  @EBE000320-1036
    Examples:
      | User Role        |
      | AML Investigator |
      | AML Supervisor   |
      | Group CRO Role   |
  @EBE000320-1036
  @EBE000320-1933
    Examples:
      | User Role     |
      | AML Read-Only |
  @EBE000320-1036
  @EBE000320-1934
    Examples:
      | User Role             |
      | AML Quality Assurance |

  @ignore
  @20-27
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel1
  @Workflows
  @WorkflowLevel1
  @Positive
  @ActionEscalate
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1617
  @EBE000320-2269
  Scenario Outline: 20-27 Verify that a user with the <User Role> role can perform the Escalate action on level 1 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM RT Alert Details screen
    And I perform the "Escalate" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action   | From Status     | To Status      | Reason   |
      | Escalate | <Status Before> | <Status After> | Escalate |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Status Before       | Status After | Outcome        | Check Reason        | Match Type | 4-eyes |
      | TSS L1 Investigator EE group | L1 New              | L2 Pending   | Escalate to L2 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L1 Investigator EE group | L1 New              | L2 Pending   | Escalate to L2 | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L1 Investigator EE group | L1 Review Requested | L2 Pending   | Escalate to L2 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L1 Investigator EE group | L1 New              | L2 Pending   | Escalate to L2 | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L1 Investigator EE group | L1 New              | L2 Pending   | Escalate to L2 | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L1 Investigator EE group | L1 Review Requested | L2 Pending   | Escalate to L2 | tss_g_sanc_ent_bic6 | Sanctions  | On     |

  @ignore
  @20-28
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel2
  @Workflows
  @WorkflowLevel2
  @Positive
  @ActionEscalate
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1618
  @EBE000320-2269
  Scenario Outline: 20-28 Verify that a user with the <User Role> role can perform the Escalate action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM RT Alert Details screen
    And I perform the "Escalate" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action   | From Status     | To Status      | Reason   |
      | Escalate | <Status Before> | <Status After> | Escalate |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Status Before           | Status After | Outcome        | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator EE group | L2 Pending              | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator EE group | L2 Pending              | L3 Pending   | Escalate to L3 | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L2 Investigator EE group | L2 Review Requested     | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator EE group | L2 Awaiting Information | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator EE group | L2 Information Received | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L2 Investigator EE group | L2 Pending              | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator EE group | L2 Pending              | L3 Pending   | Escalate to L3 | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L2 Investigator EE group | L2 Review Requested     | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator EE group | L2 Awaiting Information | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator EE group | L2 Information Received | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | On     |

  @ignore
  @20-29
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel1
  @Workflows
  @WorkflowLevel1
  @Positive
  @ActionRequestReview
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1617
  @EBE000320-2269
  Scenario Outline: 20-29 Verify that a user with the <User Role> role can perform the Request Review action on level 1 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "Request Review" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action         | From Status     | To Status      | Reason         |
      | Request Review | <Status Before> | <Status After> | Request Review |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                       | Status Before | Status After        | Outcome                     | Check Reason        | Match Type | 4-eyes |
      | TSS L1 Investigator EE group RR | L1 New        | L1 Review Requested | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L1 Trainee EE group RR      | L1 New        | L1 Review Requested | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L1 Investigator EE group RR | L1 New        | L1 Review Requested | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L1 Trainee EE group RR      | L1 New        | L1 Review Requested | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | On     |

  @ignore
  @20-30
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel2
  @Workflows
  @WorkflowLevel2
  @Positive
  @ActionRequestReview
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1618
  @EBE000320-2269
  Scenario Outline: 20-30 Verify that a user with the <User Role> role can perform the Request Review action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "Request Review" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action         | From Status     | To Status      | Reason         |
      | Request Review | <Status Before> | <Status After> | Request Review |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                       | Status Before           | Status After        | Outcome                     | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator EE group RR | L2 Pending              | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator EE group RR | L2 Awaiting Information | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator EE group RR | L2 Information Received | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee EE group RR      | L2 Pending              | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee EE group RR      | L2 Awaiting Information | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee EE group RR      | L2 Information Received | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L2 Investigator EE group RR | L2 Pending              | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator EE group RR | L2 Awaiting Information | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator EE group RR | L2 Information Received | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee EE group RR      | L2 Pending              | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee EE group RR      | L2 Awaiting Information | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee EE group RR      | L2 Information Received | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |

  @ignore
  @20-31
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel3
  @Workflows
  @WorkflowLevel3
  @Positive
  @ActionRequestReview
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1619
  @EBE000320-2269
  Scenario Outline: 20-31 Verify that a user with the <User Role> role can perform the Request Review action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "Request Review" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action         | From Status     | To Status      | Reason         |
      | Request Review | <Status Before> | <Status After> | Request Review |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                                | Status Before           | Status After        | Outcome                          | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator EE group RR | L3 Pending              | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group RR | L3 Awaiting Information | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group RR | L3 Advice Received      | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group RR | L3 Information Received | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator EE group RR    | L3 Pending              | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group RR    | L3 Awaiting Information | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group RR    | L3 Advice Received      | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group RR    | L3 Information Received | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Trainee EE group RR      | L3 Pending              | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee EE group RR      | L3 Awaiting Information | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee EE group RR      | L3 Advice Received      | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee EE group RR      | L3 Information Received | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee EE group RR         | L3 Pending              | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee EE group RR         | L3 Awaiting Information | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee EE group RR         | L3 Advice Received      | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee EE group RR         | L3 Information Received | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator EE group RR | L3 Pending              | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator EE group RR | L3 Awaiting Information | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator EE group RR | L3 Advice Received      | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator EE group RR | L3 Information Received | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator EE group RR    | L3 Pending              | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator EE group RR    | L3 Awaiting Information | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator EE group RR    | L3 Advice Received      | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator EE group RR    | L3 Information Received | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Trainee EE group RR      | L3 Pending              | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee EE group RR      | L3 Awaiting Information | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee EE group RR      | L3 Advice Received      | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee EE group RR      | L3 Information Received | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Trainee EE group RR         | L3 Pending              | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee EE group RR         | L3 Awaiting Information | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee EE group RR         | L3 Advice Received      | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee EE group RR         | L3 Information Received | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |

  @ignore
  @20-32
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel1
  @Workflows
  @WorkflowLevel1
  @Positive
  @ActionRelease
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1617
  @EBE000320-2269
  Scenario Outline: 20-32 Verify that a user with the <User Role> role can perform the Release action on level 1 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM RT Alert Details screen
    And I perform the "Release" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action  | From Status     | To Status      | Reason  |
      | Release | <Status Before> | <Status After> | Release |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Status Before       | Status After | Outcome                     | Check Reason        | Match Type | 4-eyes |
      | TSS L1 Investigator EE group | L1 New              | L1 Released  | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L1 Investigator EE group | L1 Review Requested | L1 Released  | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L1 Investigator EE group | L1 Review Requested | L1 Released  | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | On     |

  @ignore
  @20-33
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel2
  @Workflows
  @WorkflowLevel2
  @Positive
  @ActionRelease
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1618
  @EBE000320-2269
  Scenario Outline: 20-33 Verify that a user with the <User Role> role can perform the Release action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM RT Alert Details screen
    And I perform the "Release" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action  | From Status     | To Status      | Reason  |
      | Release | <Status Before> | <Status After> | Release |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Status Before           | Status After | Outcome                     | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator EE group | L2 Pending              | L2 Released  | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator EE group | L2 Review Requested     | L2 Released  | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator EE group | L2 Awaiting Information | L2 Released  | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator EE group | L2 Information Received | L2 Released  | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L2 Investigator EE group | L2 Review Requested     | L2 Released  | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |

  @ignore
  @20-34
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel3
  @Workflows
  @WorkflowLevel3
  @Positive
  @ActionRelease
  @AuditLog
  @ChangingStatus
  @EBE000320-1823
  @EBE000320-1619
  @EBE000320-2269
  Scenario Outline: 20-34 Verify that a user with the <User Role> role can perform the Release action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM RT Alert Details screen
    And I perform the "Release" key action on the WLM RT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action  | From Status     | To Status      | Reason  |
      | Release | <Status Before> | <Status After> | Release |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status Before           | Status After | Outcome                          | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator EE group | L3 Pending              | L3 Released  | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Review Requested     | L3 Released  | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Awaiting Information | L3 Released  | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Advice Received      | L3 Released  | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Information Received | L3 Released  | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Pending              | L3 Released  | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Review Requested     | L3 Released  | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Awaiting Information | L3 Released  | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Advice Received      | L3 Released  | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Information Received | L3 Released  | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator EE group | L3 Review Requested     | L3 Released  | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Review Requested     | L3 Released  | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |

  @ignore
  @20-35
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel2
  @Workflows
  @WorkflowLevel2
  @Positive
  @ActionRequestTransactionInformation
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1618
  @EBE000320-2269
  Scenario Outline: 20-35 Verify that a user with the <User Role> role can perform the Request Transaction Information action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM RT Alert Details screen
    And I perform the "Request Transaction Information" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert and Don't Send Email options on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action                          | From Status     | To Status      | Reason                           |
      | Request Transaction Information | <Status Before> | <Status After> | Transaction Information Required |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Status Before           | Status After            | Outcome             | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator EE group | L2 Pending              | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator EE group | L2 Review Requested     | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator EE group | L2 Information Received | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee EE group      | L2 Pending              | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee EE group      | L2 Review Requested     | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee EE group      | L2 Information Received | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L2 Investigator EE group | L2 Pending              | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator EE group | L2 Review Requested     | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator EE group | L2 Information Received | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee EE group      | L2 Pending              | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee EE group      | L2 Review Requested     | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee EE group      | L2 Information Received | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |

  @ignore
  @20-36
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel3
  @Workflows
  @WorkflowLevel3
  @Positive
  @ActionRequestTransactionInformation
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1619
  @EBE000320-2269
  Scenario Outline: 20-36 Verify that a user with the <User Role> role can perform the Request Transaction Information action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM RT Alert Details screen
    And I perform the "Request Transaction Information" key action on the WLM RT Alert Details screen
    And I add a comment and select the Don't Send Email option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action                          | From Status     | To Status      | Reason                           |
      | Request Transaction Information | <Status Before> | <Status After> | Transaction Information Required |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status Before           | Status After            | Outcome             | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator EE group | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Trainee EE group      | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee EE group      | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee EE group      | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee EE group      | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee EE group         | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee EE group         | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee EE group         | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee EE group         | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator EE group | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator EE group | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Investigator EE group | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator EE group | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Investigator EE group | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator EE group | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Investigator EE group | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator EE group | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Trainee EE group      | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee EE group      | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee EE group      | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee EE group      | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Trainee EE group         | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee EE group         | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee EE group         | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee EE group         | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |

  @ignore
  @20-37
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel2
  @Workflows
  @WorkflowLevel2
  @Positive
  @ActionInfoReceived
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1618
  @EBE000320-2269
  Scenario Outline: 20-37 Verify that a user with the <User Role> role can perform the Info Received action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I perform the "Info Received" key action on the WLM RT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action        | From Status     | To Status      | Reason        |
      | Info Received | <Status Before> | <Status After> | Info Received |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Status Before           | Status After            | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator EE group | L2 Awaiting Information | L2 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee EE group      | L2 Awaiting Information | L2 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L2 Investigator EE group | L2 Awaiting Information | L2 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee EE group      | L2 Awaiting Information | L2 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |

  @ignore
  @20-38
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel3
  @Workflows
  @WorkflowLevel3
  @Positive
  @ActionInfoReceived
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1619
  @EBE000320-2269
  Scenario Outline: 20-38 Verify that a user with the <User Role> role can perform the Info Received action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I perform the "Info Received" key action on the WLM RT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action        | From Status     | To Status      | Reason        |
      | Info Received | <Status Before> | <Status After> | Info Received |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status Before           | Status After            | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator EE group | L3 Awaiting Information | L3 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Awaiting Information | L3 Information Received | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Awaiting Information | L3 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Awaiting Information | L3 Information Received | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Trainee EE group      | L3 Awaiting Information | L3 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee EE group         | L3 Awaiting Information | L3 Information Received | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator EE group | L3 Awaiting Information | L3 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator EE group | L3 Awaiting Information | L3 Information Received | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Awaiting Information | L3 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Awaiting Information | L3 Information Received | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Trainee EE group      | L3 Awaiting Information | L3 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Trainee EE group         | L3 Awaiting Information | L3 Information Received | tss_g_fraud_iban    | Fraud      | On     |

  @ignore
  @20-39
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel3
  @Workflows
  @WorkflowLevel3
  @Positive
  @ActionRequestAdvice
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1619
  @EBE000320-2269
  Scenario Outline: 20-39 Verify that a user with the <User Role> role can perform the Request Advice action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM RT Alert Details screen
    And I perform the "Request Advice" key action on the WLM RT Alert Details screen
    And I add a comment and select the Don't Send Email option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action         | From Status     | To Status      | Reason          |
      | Request Advice | <Status Before> | <Status After> | Advice Required |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status Before           | Status After       | Outcome        | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator EE group | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Trainee EE group      | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee EE group      | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee EE group      | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee EE group      | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee EE group      | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee EE group         | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee EE group         | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee EE group         | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee EE group         | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee EE group         | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator EE group | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator EE group | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Investigator EE group | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator EE group | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Investigator EE group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator EE group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Investigator EE group | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator EE group | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Investigator EE group | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator EE group | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Trainee EE group      | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee EE group      | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee EE group      | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee EE group      | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee EE group      | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Trainee EE group         | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee EE group         | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee EE group         | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee EE group         | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee EE group         | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |

  @ignore
  @20-40
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel3
  @Workflows
  @WorkflowLevel3
  @Positive
  @ActionAdviceReceived
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1619
  @EBE000320-2269
  Scenario Outline: 20-40 Verify that a user with the <User Role> role can perform the Advice Received action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I perform the "Advice Received" key action on the WLM RT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action          | From Status     | To Status      | Reason          |
      | Advice Received | <Status Before> | <Status After> | Advice Received |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status Before      | Status After       | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator EE group | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Trainee EE group      | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee EE group         | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator EE group | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator EE group | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Trainee EE group      | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Trainee EE group         | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Fraud      | On     |

  @ignore
  @20-41
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel3
  @Workflows
  @WorkflowLevel3
  @Positive
  @ActionCancel
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1619
  @EBE000320-2269
  Scenario Outline: 20-41 Verify that a user with the <User Role> role can perform the Cancel action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM RT Alert Details screen
    And I perform the "Cancel" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action | From Status     | To Status      | Reason |
      | Cancel | <Status Before> | <Status After> | Cancel |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status Before           | Status After | Outcome                            | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator EE group | L3 Pending              | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Review Requested     | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Awaiting Information | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Advice Received      | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Information Received | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Pending              | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Review Requested     | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Awaiting Information | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Advice Received      | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group    | L3 Information Received | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator EE group | L3 Review Requested     | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator EE group    | L3 Review Requested     | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Fraud      | On     |

  @ignore
  @20-42
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel3
  @Workflows
  @WorkflowLevel3
  @Positive
  @ActionFreeze
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1619
  @EBE000320-2269
  Scenario Outline: 20-42 Verify that a user with the <User Role> role can perform the Freeze action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM RT Alert Details screen
    And I perform the "Freeze" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action | From Status     | To Status      | Reason |
      | Freeze | <Status Before> | <Status After> | Freeze |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status Before           | Status After | Outcome           | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator EE group | L3 Pending              | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Review Requested     | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Awaiting Information | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Advice Received      | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator EE group | L3 Information Received | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L3 Sanction Investigator EE group | L3 Review Requested     | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Sanctions  | On     |

  @ignore
  @20-43
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel3
  @Workflows
  @WorkflowLevel3
  @Positive
  @ActionSeize
  @ChangingStatus
  @AuditLog
  @EBE000320-1823
  @EBE000320-1619
  @EBE000320-2269
  Scenario Outline: 20-43 Verify that a user with the <User Role> role can perform the Seize action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM RT Alert Details screen
    And I perform the "Seize" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    When I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action | From Status     | To Status      | Reason |
      | Seize  | <Status Before> | <Status After> | Seize  |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                          | Status Before           | Status After | Outcome      | Check Reason     | Match Type | 4-eyes |
      | TSS L3 Fraud Investigator EE group | L3 Pending              | L3 Seized    | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group | L3 Review Requested     | L3 Seized    | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group | L3 Awaiting Information | L3 Seized    | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group | L3 Advice Received      | L3 Seized    | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator EE group | L3 Information Received | L3 Seized    | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |

      | TSS L3 Fraud Investigator EE group | L3 Review Requested     | L3 Seized    | Fraud: Seize | tss_g_fraud_iban | Fraud      | On     |

  @ignore
  @20-44
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel1
  @Workflows
  @WorkflowLevel1
  @Negative
  @ActionBlock
  @NotChangingStatus
  @EBE000320-1823
  @EBE000320-1617
  Scenario Outline: 20-44 Verify that a user with the <User Role> role cannot perform the <Action> action from the <Status Before> status on level 1 (4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Action   | Status Before       | Check Reason        | 4-eyes |
      | TSS L1 Trainee EE group      | Escalate | L1 New              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L1 Trainee EE group      | Escalate | L1 Review Requested | tss_g_sanc_ent_bic6 | Off    |
      | TSS L1 Trainee EE group      | Release  | L1 New              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L1 Trainee EE group      | Release  | L1 Review Requested | tss_g_sanc_ent_bic6 | Off    |

      | TSS L1 Trainee EE group      | Escalate | L1 New              | tss_g_sanc_ent_bic6 | On     |
      | TSS L1 Trainee EE group      | Escalate | L1 Review Requested | tss_g_sanc_ent_bic6 | On     |
      | TSS L1 Trainee EE group      | Release  | L1 New              | tss_g_sanc_ent_bic6 | On     |
      | TSS L1 Trainee EE group      | Release  | L1 Review Requested | tss_g_sanc_ent_bic6 | On     |
      | TSS L1 Investigator EE group | Release  | L1 New              | tss_g_sanc_ent_bic6 | On     |

  @ignore
  @20-45
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel2
  @Workflows
  @WorkflowLevel2
  @Negative
  @ActionBlock
  @NotChangingStatus
  @EBE000320-1823
  @EBE000320-1618
  Scenario Outline: 20-45 Verify that a user with the <User Role> role cannot perform the <Action> action from the <Status Before> status on level 2 (4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Action   | Status Before           | Check Reason        | 4-eyes |
      | TSS L2 Trainee EE group      | Escalate | L2 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Trainee EE group      | Escalate | L2 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Trainee EE group      | Escalate | L2 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Trainee EE group      | Escalate | L2 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Trainee EE group      | Release  | L2 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Trainee EE group      | Release  | L2 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Trainee EE group      | Release  | L2 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Trainee EE group      | Release  | L2 Information Received | tss_g_sanc_ent_bic6 | Off    |

      | TSS L2 Trainee EE group      | Escalate | L2 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Trainee EE group      | Escalate | L2 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Trainee EE group      | Escalate | L2 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Trainee EE group      | Escalate | L2 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Trainee EE group      | Release  | L2 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Trainee EE group      | Release  | L2 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Trainee EE group      | Release  | L2 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Trainee EE group      | Release  | L2 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Investigator EE group | Release  | L2 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Investigator EE group | Release  | L2 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Investigator EE group | Release  | L2 Information Received | tss_g_sanc_ent_bic6 | On     |

  @ignore
  @20-46
  @P2
  @WLM
  @Sepa
  @Permissions
  @TssLevel3
  @Workflows
  @WorkflowLevel3
  @Negative
  @ActionBlock
  @NotChangingStatus
  @EBE000320-1823
  @EBE000320-1619
  Scenario Outline: 20-46 Verify that a user with the <User Role> role cannot perform the <Action> action from the <Status Before> status on level 3 (4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Action  | Status Before           | Check Reason        | 4-eyes |
      | TSS L3 Sanction Trainee EE group      | Release | L3 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee EE group      | Release | L3 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee EE group      | Release | L3 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee EE group      | Release | L3 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee EE group      | Release | L3 Advice Received      | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee EE group      | Cancel  | L3 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee EE group      | Cancel  | L3 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee EE group      | Cancel  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee EE group      | Cancel  | L3 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee EE group      | Cancel  | L3 Advice Received      | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee EE group      | Freeze  | L3 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee EE group      | Freeze  | L3 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee EE group      | Freeze  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee EE group      | Freeze  | L3 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee EE group      | Freeze  | L3 Advice Received      | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Fraud Trainee EE group         | Release | L3 Pending              | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee EE group         | Release | L3 Review Requested     | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee EE group         | Release | L3 Awaiting Information | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee EE group         | Release | L3 Information Received | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee EE group         | Release | L3 Advice Received      | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee EE group         | Cancel  | L3 Pending              | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee EE group         | Cancel  | L3 Review Requested     | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee EE group         | Cancel  | L3 Awaiting Information | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee EE group         | Cancel  | L3 Information Received | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee EE group         | Cancel  | L3 Advice Received      | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee EE group         | Seize   | L3 Pending              | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee EE group         | Seize   | L3 Review Requested     | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee EE group         | Seize   | L3 Awaiting Information | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee EE group         | Seize   | L3 Information Received | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee EE group         | Seize   | L3 Advice Received      | tss_g_fraud_iban    | Off    |

      | TSS L3 Sanction Trainee EE group      | Release | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee EE group      | Release | L3 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee EE group      | Release | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee EE group      | Release | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee EE group      | Release | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee EE group      | Cancel  | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee EE group      | Cancel  | L3 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee EE group      | Cancel  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee EE group      | Cancel  | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee EE group      | Cancel  | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee EE group      | Freeze  | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee EE group      | Freeze  | L3 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee EE group      | Freeze  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee EE group      | Freeze  | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee EE group      | Freeze  | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Fraud Trainee EE group         | Release | L3 Pending              | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee EE group         | Release | L3 Review Requested     | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee EE group         | Release | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee EE group         | Release | L3 Information Received | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee EE group         | Release | L3 Advice Received      | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee EE group         | Cancel  | L3 Pending              | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee EE group         | Cancel  | L3 Review Requested     | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee EE group         | Cancel  | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee EE group         | Cancel  | L3 Information Received | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee EE group         | Cancel  | L3 Advice Received      | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee EE group         | Seize   | L3 Pending              | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee EE group         | Seize   | L3 Review Requested     | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee EE group         | Seize   | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee EE group         | Seize   | L3 Information Received | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee EE group         | Seize   | L3 Advice Received      | tss_g_fraud_iban    | On     |
      | TSS L3 Sanction Investigator EE group | Release | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator EE group | Release | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator EE group | Release | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator EE group | Release | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator EE group | Cancel  | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator EE group | Cancel  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator EE group | Cancel  | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator EE group | Cancel  | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator EE group | Freeze  | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator EE group | Freeze  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator EE group | Freeze  | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator EE group | Freeze  | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Fraud Investigator EE group    | Release | L3 Pending              | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator EE group    | Release | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator EE group    | Release | L3 Information Received | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator EE group    | Release | L3 Advice Received      | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator EE group    | Cancel  | L3 Pending              | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator EE group    | Cancel  | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator EE group    | Cancel  | L3 Information Received | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator EE group    | Cancel  | L3 Advice Received      | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator EE group    | Seize   | L3 Pending              | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator EE group    | Seize   | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator EE group    | Seize   | L3 Information Received | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator EE group    | Seize   | L3 Advice Received      | tss_g_fraud_iban    | On     |

  @ignore
  @P2
  @WLM
  @Sepa
  @Positive
  @MatchHighlight
  @20-47
  Scenario Outline: Verify that match is highlighted in parsed fields section Alert Details SEPA RT screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Data Source            | <Data Source>          |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I open "Parsed Fields" tab on Alert Details screen
    Then I assert that I see following highlighted matches in parsed fields section on Alert Details SEPA RT screen:
      | <Highlighted Matches> |
    And I am on Main Menu
    And I log out

    @EBE000320-2246
    @EBE000320-2577
    Examples:
      | Data Source | Message ID                                        | Highlighted Matches                                                                                                                                                                                                                                                                                                   |
      | SWIFT_MX    | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4           | creditor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Lombard Odier (Europe) SA UK Branch,debtor_name=Lombard Odier (Europe) SA UK Branch                                                                                                                                                           |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_2#p4                   | creditor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Lombard Odier (Europe) SA UK Branch,debtor_address_line=ROBERT MUGABE,debtor_name=ROBERT MUGABE                                                                                                                                               |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_1_2#p4                 | creditor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Bn Muhadjir Lombard Odier (Europe) SA UK Branch,debtor_name=ROBERT MUGABE,debtor_address_line=ROBERT MUGABE Del Toro Abbas                                                                                                                    |
      | SWIFT_MX    | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4               | creditor_account=AE991111000307846,debtor_account=AE991111000307846                                                                                                                                                                                                                                                   |
      | SWIFT_MX    | 112-DbtrAddrssLn-tss_l_sanc_ind_alias_fil#p4      | debtor_name=S Muhadjir,debtor_address_line=S Muhadjir                                                                                                                                                                                                                                                                 |
      | SWIFT_MX    | 563-RemitInfUnstrctrd-tss_g_sanc_ind_ship_name#p8 | remittance_information_unstructured=Shiba                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | 132-UltmtDbtrNm-tss_l_sanc_ind_alias_mwl#p8       | ultimate_debtor_name=Bn Muhadjir                                                                                                                                                                                                                                                                                      |
      | SWIFT_MX    | 124-UltmtCrdtrNm-tss_l_sanc_ind_alias_fwl#p8      | ultimate_creditor_name=Son Muhadjir                                                                                                                                                                                                                                                                                   |
      | SWIFT_MX    | SEPA_Highlight_007#p4                             | creditor_name=Bank Insinger de Beaufort NV (UK Branch),debtor_name=Bank Insinger de Beaufort NV (UK Branch),ultimate_debtor_name=Bank Insinger de Beaufort NV (UK Branch),ultimate_creditor_name=Bank Insinger de Beaufort NV (UK Branch)                                                                             |
      | SWIFT_MX    | SEPA_Highlight_008#p4                             | creditor_name=International Union of Public Associations 'Great Don Army',debtor_name=International Union of Public Associations 'Great Don Army',ultimate_debtor_name=International Union of Public Associations 'Great Don Army',ultimate_creditor_name=International Union of Public Associations 'Great Don Army' |
      | SWIFT_MX    | SEPA_Highlight_009#p4                             | creditor_name=Ammarah Al Amara Zona Economica Especial de Sarakhs,debtor_name=Ammarah Al Amara Zona Economica Especial de Sarakhs,ultimate_debtor_name=Ammarah Al Amara Zona Economica Especial de Sarakhs,ultimate_creditor_name=Ammarah Al Amara Zona Economica Especial de Sarakhs                                 |
      | SWIFT_MX    | SEPA_Highlight_010#p4                             | creditor_name=Al Watan Al Masraf Al Zirae,debtor_name=Al Watan Al Masraf Al Zirae,ultimate_debtor_name=Al Watan Al Masraf Al Zirae,ultimate_creditor_name=Al Watan Al Masraf Al Zirae                                                                                                                                 |
      | SWIFT_MX    | SEPA_Highlight_011#p4                             | remittance_information_unstructured=620005000                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2625#p3#blank_space_global#012                             | remittance_information_unstructured=7406784 9010723 9165786                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2625#p3#blank_space_global#030                            | remittance_information_unstructured=7406784 9165786                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_local#005                             | remittance_information_unstructured=91917739900001                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_local#023                             | remittance_information_unstructured=9191773 9900001                                                                                                                                                                                                                                                                         |

  @ignore
  @P2
  @WLM
  @Sepa
  @Positive
  @MatchHighlight
  @EBE000320-2246
  @20-48
  Scenario Outline: Verify that match is highlighted in all matches section on Alert Details SEPA RT screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Data Source            | <Data Source>          |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I see following highlighted matches in all matches section on Alert Details SEPA RT screen:
      | <Highlighted Matches> |
    And I am on Main Menu
    And I log out

  @EBE000320-2577Regression
    Examples:
      | Data Source | Message ID                                        | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4           | GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,Lombard Odier (Europe) South America UK Branch,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_2#p4                   | GB,SA UK,ROBERT MUGABE,Lombard Odier (Europe) South America UK Branch,ROBERT MUGABE,GB,ROBERT MUGABE,SA UK,Lombard Odier (Europe) South America UK Branch,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_1_2#p4                 | GB,Del Toro Abbas,GB,SA UK,ROBERT MUGABE,Bn Muhadjir,Lombard Odier (Europe) South America UK Branch,ROBERT MUGABE,GB,GB,ROBERT MUGABE,SA UK,Lombard Odier (Europe) South America UK Branch,ROBERT MUGABE,GB,Del Toro Abbas                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
      | SWIFT_MX    | SEPA_Highlight_001#p4                             | ROBERT MUGABE,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | SEPA_Highlight_002#p4                             | ROBERT MUGABE,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | SEPA_Highlight_003#p4                             | ROBERT MUGABE,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | SEPA_Highlight_004#p4                             | ROBERT MUGABE,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | SEPA_Highlight_005#p4                             | ROBERT MUGABEX                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
      | SWIFT_MX    | SEPA_Highlight_006#p4                             | Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4               | GB,AE991111000307846,AE991111000307846,GB,AE991111000307846,GB,GB,AE991111000307846,AE991111000307846,GB,AE991111000307846,GB,GB,AE991111000307846,AE991111000307846,GB                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                 | IR,IR,IR,IR                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | 112-DbtrAddrssLn-tss_l_sanc_ind_alias_fil#p4      | GB,GB,S Muhadjir,GB,GB,S Muhadjir,S Muhadjir,S Muhadjir,S Muhadjir,S Muhadjir,GB,GB,S Muhadjir,S Muhadjir,S Muhadjir,S Muhadjir                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | 563-RemitInfUnstrctrd-tss_g_sanc_ind_ship_name#p8 | Shiba                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
      | SWIFT_MX    | 132-UltmtDbtrNm-tss_l_sanc_ind_alias_mwl#p8       | Bn Muhadjir,GB,                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | 124-UltmtCrdtrNm-tss_l_sanc_ind_alias_fwl#p8      | Son Muhadjir,Son Muhadjir,Son Muhadjir,GB,GB,Son Muhadjir,GB,GB,GB,Son Muhadjir,Son Muhadjir                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |

  @ignore
  @P2
  @WLM
  @Sepa
  @Positive
  @MatchHighlight
  @EBE000320-2246
  @20-49
  Scenario Outline: Verify that matches are highlighted in complete SWIFT message on Alert Details SEPA RT screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Data Source            | <Data Source>          |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I see following highlighted matches in complete SWIFT message section on Alert Details SEPA RT screen
      | <Highlighted Matches> |
    And I am on Main Menu
    And I log out

  @EBE000320-2577Regression
  @EBE000320-2800
    Examples:
      | Data Source | Message ID                                | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4   | Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch |
      | SWIFT_MX    | SEPA_Highlight_001#p4                     | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | SWIFT_MX    | SEPA_Highlight_002#p4                     | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | SWIFT_MX    | SEPA_Highlight_003#p4                     | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | SWIFT_MX    | SEPA_Highlight_004#p4                     | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | SWIFT_MX    | SEPA_Highlight_005#p4                     | ROBERT MUGABEX                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
      | SWIFT_MX    | SEPA_Highlight_006#p4                     | Guantánamo,Guantánamo,Guantánamo,USD                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |

    @EBE000320-2801
    Examples:
      | Data Source | Message ID                                | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_2#p4           | Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_1_2#p4         | Lombard Odier (Europe) SA UK Branch,Bn Muhadjir,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE,ROBERT MUGABE,Del Toro Abbas                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |

    @EBE000320-2802
    Examples:
      | Data Source | Message ID                                | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2625#p4#Concatenated_global#003 | 7406784,9010723,7406784,9010723,7406784,9010723                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | EBE000320-2625#p8#Concatenated_global#004 | 7406784,9010723                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_global#006 | 7406784,9010723,7406784,9010723,7406784,9010723                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | EBE000320-2625#p4#blank_space_global#009  | 7406784,9010723,9165786,7406784,9010723,9165786,7406784,9010723,9165786                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2625#p8#blank_space_global#010  | 7406784,9010723,9165786                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2625#p3#blank_space_global#012  | 7406784,9010723,9165786,7406784,9010723,9165786,7406784,9010723,9165786                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2625#p4#single_global#015       | 7406784,7406784,7406784                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2625#p8#single_global#016       | 7406784                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2625#p3#single_global#018       | 7406784,7406784,7406784                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2625#p4#Concatenated_global#021 | 7406784,9010723,7406784,9010723,7406784,9010723                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | EBE000320-2625#p8#Concatenated_global#022 | 7406784,9010723                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_global#024 | 7406784,9010723,7406784,9010723,7406784,9010723                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | EBE000320-2625#p4#blank_space_global#027  | 7406784,9165786,7406784,9165786,7406784,9165786                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | EBE000320-2625#p8#blank_space_global#028  | 7406784,9165786                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | EBE000320-2625#p3#blank_space_global#030  | 7406784,9165786,7406784,9165786,7406784,9165786                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | SWIFT_MX    | SEPA_Highlight_011#p4                     | 620005000,620005000,620005000                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |

  @ignore
  @20-50
  @P2
  @WLM
  @Permissions
  @Functional
  @Positive
  Scenario Outline: 20-50 Verify that there is 'Reviewed' column visible in All Matches section in Alert Details screen for <User Role> for alerts in status <Status>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Data Source            | SWIFT_MX   |
      | Active/Inactive        | Active     |
      | Status                 | <Status>   |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that "All Matches" section is maximized is by default on Alert Details screen
    And I assert that "Reviewed?" column is visible in All Matches sections on WLM SEPA Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-1629
    Examples:
      | User Role                    | Status              |
      | qa_l1_investigator           | L1 Review Requested |
      | qa_l3_fraud_investigator     | L3 Review Requested |
      | qa_l3_sanctions_investigator | L3 Review Requested |

  @ignore
  @20-51
  @P2
  @WLM
  @Permissions
  @Functional
  @Negative
  Scenario Outline: 20-51 Verify that there is 'Reviewed' column is not visible in All Matches section in Alert Details screen for <User Role> for alerts in status <Status>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2000        |
      | Data Source            | SWIFT_MX          |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that "All Matches" section is minimized by default on Alert Details screen
    When I click on tab with label: "All Matches"
    Then I assert that "Reviewed?" column is not visible in All Matches sections on WLM SEPA Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-1631
    Examples:
      | User Role                    | Active/Inactive | Status                  |
      | qa_l1_investigator           | Active          | L1 New                  |
      | qa_l1_investigator           | Inactive        | L1 Released             |

      | qa_l1_supervisor             | Active          | L1 New                  |
      | qa_l1_supervisor             | Inactive        | L1 Released             |

      | qa_l1_trainee                | Active          | L1 New                  |
      | qa_l1_trainee                | Inactive        | L1 Released             |

      | qa_l2_investigator           | Active          | L2 Pending              |
      | qa_l2_investigator           | Active          | L2 Awaiting Information |
      | qa_l2_investigator           | Active          | L2 Information Received |

      | qa_l2_supervisor             | Active          | L2 Pending              |
      | qa_l2_supervisor             | Active          | L2 Awaiting Information |
      | qa_l2_supervisor             | Active          | L2 Information Received |

      | qa_l2_trainee                | Active          | L2 Pending              |
      | qa_l2_trainee                | Active          | L2 Awaiting Information |
      | qa_l2_trainee                | Active          | L2 Information Received |

      | qa_l3_sanctions_investigator | Active          | L3 Pending              |
      | qa_l3_sanctions_investigator | Active          | L3 Awaiting Information |
      | qa_l3_sanctions_investigator | Active          | L3 Information Received |
      | qa_l3_sanctions_investigator | Active          | L3 Awaiting Advice      |
      | qa_l3_sanctions_investigator | Active          | L3 Advice Received      |
      | qa_l3_sanctions_investigator | Inactive        | L3 Released             |
      | qa_l3_sanctions_investigator | Inactive        | L3 Cancelled            |
      | qa_l3_sanctions_investigator | Inactive        | L3 Frozen               |
      | qa_l3_sanctions_investigator | Inactive        | L3 Seized               |

      | qa_l3_fraud_investigator     | Active          | L3 Pending              |
      | qa_l3_fraud_investigator     | Active          | L3 Awaiting Information |
      | qa_l3_fraud_investigator     | Active          | L3 Information Received |
      | qa_l3_fraud_investigator     | Active          | L3 Awaiting Advice      |
      | qa_l3_fraud_investigator     | Active          | L3 Advice Received      |
      | qa_l3_fraud_investigator     | Inactive        | L3 Released             |
      | qa_l3_fraud_investigator     | Inactive        | L3 Cancelled            |
      | qa_l3_fraud_investigator     | Inactive        | L3 Frozen               |
      | qa_l3_fraud_investigator     | Inactive        | L3 Seized               |

      | qa_l3_sanctions_trainee      | Active          | L3 Pending              |
      | qa_l3_sanctions_trainee      | Active          | L3 Awaiting Information |
      | qa_l3_sanctions_trainee      | Active          | L3 Information Received |
      | qa_l3_sanctions_trainee      | Active          | L3 Awaiting Advice      |
      | qa_l3_sanctions_trainee      | Active          | L3 Advice Received      |
      | qa_l3_sanctions_trainee      | Inactive        | L3 Released             |
      | qa_l3_sanctions_trainee      | Inactive        | L3 Cancelled            |
      | qa_l3_sanctions_trainee      | Inactive        | L3 Frozen               |
      | qa_l3_sanctions_trainee      | Inactive        | L3 Seized               |

      | qa_l3_fraud_trainee          | Active          | L3 Pending              |
      | qa_l3_fraud_trainee          | Active          | L3 Awaiting Information |
      | qa_l3_fraud_trainee          | Active          | L3 Information Received |
      | qa_l3_fraud_trainee          | Active          | L3 Awaiting Advice      |
      | qa_l3_fraud_trainee          | Active          | L3 Advice Received      |
      | qa_l3_fraud_trainee          | Inactive        | L3 Released             |
      | qa_l3_fraud_trainee          | Inactive        | L3 Cancelled            |
      | qa_l3_fraud_trainee          | Inactive        | L3 Frozen               |
      | qa_l3_fraud_trainee          | Inactive        | L3 Seized               |

      | qa_l3_supervisor             | Active          | L3 Pending              |
      | qa_l3_supervisor             | Active          | L3 Awaiting Information |
      | qa_l3_supervisor             | Active          | L3 Information Received |
      | qa_l3_supervisor             | Active          | L3 Awaiting Advice      |
      | qa_l3_supervisor             | Active          | L3 Advice Received      |
      | qa_l3_supervisor             | Inactive        | L3 Released             |
      | qa_l3_supervisor             | Inactive        | L3 Cancelled            |
      | qa_l3_supervisor             | Inactive        | L3 Frozen               |
      | qa_l3_supervisor             | Inactive        | L3 Seized               |

  @ignore
  @20-52
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-52 Verify that all the necessary fields are available in Watch Record Information Entry section on Alert Details screen for the Person category
    Given There is an alert with "WSR200727000000008408" ID in the database
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                 |
      | Alert ID               | WSR200727000000008408 |
      | Created Between (From) | 01/01/2000            |
      | Type/Sub-Type          | WLM                   |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that general data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | U Id:              |
      | Categorization:    |
      | Record Type:       |
      | Gender:            |
      | Names:             |
      | Country:           |
      | Place Of Birth:    |
      | Addresses:         |
      | Date of Birth:     |
      | Category1:         |
      | Role Datas:        |
      | Category2:         |
      | Id Information:    |
      | Category3:         |
      | Profile Notes:     |
      | Active Status:     |
      | Last Updated Date: |
    And I assert that specific data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | type                 |
      | title                |
      | first name           |
      | middle name          |
      | last name            |
      | maiden name          |
      | full name            |
      | suffix               |
      | original script name |
      | single string name   |
      | country type         |
      | country              |
      | country              |
      | place of birth       |
      | date of birth        |
      | birth notes          |
      | date notes           |
    And I am on Main Menu
    And I log out

  @ignore
  @20-53
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-53 Verify that all the necessary fields are available in Watch Record Information Entry section on Alert Details screen for the Entity category
    Given There is an alert with "WSR200727000000008181" ID in the database
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                 |
      | Alert ID               | WSR200727000000008181 |
      | Created Between (From) | 01/01/2000            |
      | Type/Sub-Type          | WLM                   |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that general data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | U Id:              |
      | Categorization:    |
      | Record Type:       |
      | Names:             |
      | Country:           |
      | Id Information:    |
      | Addresses:         |
      | Category1:         |
      | Category2:         |
      | Id Information:    |
      | Category3:         |
      | Profile Notes:     |
      | Active Status:     |
      | Last Updated Date: |
    And I assert that specific data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | type                 |
      | full name            |
      | original script name |
      | single string name   |
      | country type         |
      | country              |
      | doc id value         |
      | doc id               |
      | doc id type          |
      | doc id notes         |
      | address line         |
      | address city         |
      | address country      |
      | address url          |
      | address_url          |
    And I am on Main Menu
    And I log out

  @ignore
  @20-54
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-54 Verify that all the necessary fields are available in Watch Record Information Entry section on Alert Details screen for the Location category
    Given There is an alert with "WSR200727000000008322" ID in the database
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                 |
      | Alert ID               | WSR200727000000008322 |
      | Created Between (From) | 01/01/2000            |
      | Type/Sub-Type          | WLM                   |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that general data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | U Id:                                   |
      | Categorization:                         |
      | Sanctions Lists / Other Official Lists: |
      | Names:                                  |
      | Country:                                |
      | Category2:                              |
      | Category3:                              |
      | Active Status:                          |
      | Id Information:                         |
      | Profile Notes:                          |
      | Last Updated Date:                      |
    And I assert that specific data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | list definition name |
      | since date           |
      | to date              |
      | type                 |
      | full name            |
      | original script name |
      | single string name   |
      | country type         |
      | country              |
    And I am on Main Menu
    And I log out

  @ignore
  @20-55
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-55 Verify that all the necessary fields are available in Watch Record Information Entry section on Alert Details screen for the Ship category
    Given There is an alert with "WSR200727000000008423" ID in the database
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                 |
      | Alert ID               | WSR200727000000008423 |
      | Created Between (From) | 01/01/2000            |
      | Type/Sub-Type          | WLM                   |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that general data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | U Id:                                   |
      | Categorization:                         |
      | Sanctions Lists / Other Official Lists: |
      | Names:                                  |
      | Vessel Details:                         |
      | Id Information:                         |
      | Addresses:                              |
      | Country:                                |
      | Category2:                              |
      | Category3:                              |
      | Active Status:                          |
      | Id Information:                         |
      | Profile Notes:                          |
      | Last Updated Date:                      |
    And I assert that specific data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | list definition name |
      | since date           |
      | to date              |
      | type                 |
      | full name            |
      | original script name |
      | single_string_name   |
      | vessel call sign     |
      | vessel type          |
      | vessel tonnage       |
      | vessel grt           |
      | vessel owner         |
      | vessel flag          |
      | doc id value         |
      | doc id type          |
      | doc id notes         |
      | address line         |
      | address city         |
      | address country      |
      | address url          |
      | country type         |
      | country              |
      | list_definition_name |
      | since_date           |
      | to_date              |
      | single string name   |
      | doc id               |
      | address_url          |
    And I am on Main Menu
    And I log out

  @ignore
  @20-56
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-56 Verify that all the necessary fields are available in Watch Record Information Entry section on Alert Details screen for the Aircraft category
    Given There is an alert with "WSR200727000000008287" ID in the database
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                 |
      | Alert ID               | WSR200727000000008287 |
      | Created Between (From) | 01/01/2000            |
      | Type/Sub-Type          | WLM                   |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that general data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | U Id:                                   |
      | Categorization:                         |
      | Sanctions Lists / Other Official Lists: |
      | Names:                                  |
      | Id Information:                         |
      | Country:                                |
      | Addresses:                              |
      | Category2:                              |
      | Category3:                              |
      | Active Status:                          |
      | Id Information:                         |
      | Profile Notes:                          |
      | Last Updated Date:                      |
    And I assert that specific data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | list definition_name |
      | since date           |
      | to date              |
      | type                 |
      | full name            |
      | original script name |
      | single string name   |
      | doc id value         |
      | doc id type          |
      | doc id notes         |
      | country type         |
      | country              |
      | address line         |
      | address city         |
      | address country      |
      | address url          |
      | list_definition_name |
      | since_date           |
      | to_date              |
      | doc id               |
      | address_url          |
    And I am on Main Menu
    And I log out

  @ignore
  @20-57
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  @EBE000320-1629
  @EBE000320-2713Regression
  Scenario: 20-57 Verify that Parsed Fields section contains data table on WLM SEPA Alert Details screen
    When I send "SEPA_TRANSFORMERS_Adress_001_I.xml" file from SVN to queue "GPE2FACP.SCT.SCREENING.REQ.QL"
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                          |
      | Created Between (From) | 01/01/2018                     |
      | Data Source            | SWIFT_MX                       |
      | Type/Sub-Type          | WLM                            |
      | Message ID             | SEPA_TRANSFORMERS_Adress_001_I |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I can see "Parsed Fields" tab on Alert Details screen
    When I click on tab with label: "Parsed Fields"
    Then I assert that following fields are visible in Parsed Fields section on WLM SEPA Alert Details screen:
      | transaction_identification          |
      | creditor_name                       |
      | creditor_address_line               |
      | creditor_account                    |
      | creditor_agent_bic                  |
      | debtor_address_line                 |
      | debtor_agent_bic                    |
      | remittance_information_unstructured |
      | ultimate_creditor_name              |
    And I am on Main Menu
    And I log out

  @ignore
  @20-58
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  @EBE000320-1629
  @EBE000320-2713Regression
  Scenario: 20-58 Verify that Complete SEPA Message section contains a message in XML format on WLM SEPA Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | WLM        |
      | Source                 | Real Time  |
      | Data Source            | SWIFT_MX   |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I can see "Complete SWIFT Message" tab on Alert Details screen
    When I click on tab with label: "Complete SWIFT Message"
    Then I assert that "Document xmlns" is visible in Complete SEPA Message section on WLM SEPA Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @20-59
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  @EBE000320-1629
  Scenario: 20-59 Verify that Outcome section contains necessary elements on WLM SEPA Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | WLM        |
      | Source                 | Real Time  |
      | Data Source            | SWIFT_MX   |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that "Outcome" section is present on Alert Details screen
    And I assert that Outcome section contains following buttons on WLM SEPA Alert Details screen
      | Cancel |
      | Save   |
    And I assert that Outcome section contains "1" dropdown on WLM SEPA Alert Details screen
    And I assert that Outcome section contains "1" text area on WLM SEPA Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @20-60
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  Scenario Outline: 20-60 Verify that bottom Key Actions section contains the same elements as primary Key Actions section on WLM SEPA Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2000        |
      | Type/Sub-Type          | WLM               |
      | Source                 | <Source>          |
      | Data Source            | SWIFT_MX          |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that 'Parsed Fields' section is displayed by default on WLM SEPA Alert Details screen
    And I assert that bottom Key Actions section is the same as primary Key Actions section on WLM SEPA Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-1629
  @EBE000320-2713
    Examples:
      | Active/Inactive | Status                  | Source    |
      | Active          | L1 New                  | Real Time |
      | Active          | L1 Review Requested     | Real Time |
      | Active          | L2 Pending              | Real Time |
      | Active          | L2 Awaiting Information | Real Time |
      | Active          | L2 Information Received | Real Time |
      | Active          | L2 Review Requested     | Real Time |
      | Active          | L3 Pending              | Real Time |
      | Active          | L3 Review Requested     | Real Time |
      | Active          | L3 Awaiting Information | Real Time |
      | Active          | L3 Information Received | Real Time |
      | Active          | L3 Awaiting Advice      | Real Time |
      | Active          | L3 Advice Received      | Real Time |
      | Inactive        | L1 Released             | Real Time |
      | Inactive        | L2 Released             | Real Time |
      | Inactive        | L3 Released             | Real Time |
      | Inactive        | L3 Cancelled            | Real Time |
      | Inactive        | L3 Frozen               | Real Time |
      | Inactive        | L3 Seized               | Real Time |

  @ignore
  @20-61
  @P2
  @WLM
  @Permissions
  @Functional
  @Positive
  @CPL
  Scenario Outline: 20-61 Verify that logged user with <User Role> role can add alert to CPL via workflow action on alert in <Status Before> status on WLM SEPA Alert Details screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Type/Sub-Type          | WLM             |
      | Data Source            | SWIFT_MX        |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I go to EIM: screen by clicking on "<Action>" button on Alert Details screen
    Then I assert that "Request Adding to CPL:" label is visible on EIM Action Comment screen
    When I select Request Adding to CPL action and Click Save on EIM Action Comment screen
    And I click "Save and submit" button on CPL Comment screen
    Then I assert that I see an error or warning message
    When I add "<Comment>" and click Save and submit on CPL Comment screen
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "New" status on CPL Requests screen
    And I filter results by "Comment" column with "<Comment>" value
    Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
    And I am on Main Menu
    And I log out

  @EBE000320-2288
    Examples:
      | User Role                                | View                         | Outcome | Action | Status Before           | Comment                        |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Cancel  | Cancel | L3 Review Requested     | L3 Review Requested Cancel     |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Cancel  | Cancel | L3 Awaiting Information | L3 Awaiting Information Cancel |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Cancel  | Cancel | L3 Information Received | L3 Information Received Cancel |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Cancel  | Cancel | L3 Advice Received      | L3 Advice Received Cancel      |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Freeze  | Freeze | L3 Pending              | L3 Pending Freeze              |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Freeze  | Freeze | L3 Review Requested     | L3 Review Requested Freeze     |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Freeze  | Freeze | L3 Awaiting Information | L3 Awaiting Information Freeze |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Freeze  | Freeze | L3 Information Received | L3 Information Received Freeze |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Freeze  | Freeze | L3 Advice Received      | L3 Advice Received Freeze      |
      | L3 Fraud Investigator + CPL Requestor    | Watch List Manager Fraud     | Cancel  | Cancel | L3 Pending              | L3 Pending Cancel              |
      | L3 Fraud Investigator + CPL Requestor    | Watch List Manager Fraud     | Cancel  | Cancel | L3 Review Requested     | L3 Review Requested Cancel     |
      | L3 Fraud Investigator + CPL Requestor    | Watch List Manager Fraud     | Cancel  | Cancel | L3 Awaiting Information | L3 Awaiting Information Cancel |
      | L3 Fraud Investigator + CPL Requestor    | Watch List Manager Fraud     | Cancel  | Cancel | L3 Information Received | L3 Information Received Cancel |
      | L3 Fraud Investigator + CPL Requestor    | Watch List Manager Fraud     | Cancel  | Cancel | L3 Advice Received      | L3 Advice Received Cancel      |
      | L3 Fraud Investigator + CPL Requestor    | Watch List Manager Fraud     | Seize   | Seize  | L3 Pending              | L3 Pending Seize               |
      | L3 Fraud Investigator + CPL Requestor    | Watch List Manager Fraud     | Seize   | Seize  | L3 Review Requested     | L3 Review Requested Seize      |
      | L3 Fraud Investigator + CPL Requestor    | Watch List Manager Fraud     | Seize   | Seize  | L3 Awaiting Information | L3 Awaiting Information Seize  |
      | L3 Fraud Investigator + CPL Requestor    | Watch List Manager Fraud     | Seize   | Seize  | L3 Information Received | L3 Information Received Seize  |
      | L3 Fraud Investigator + CPL Requestor    | Watch List Manager Fraud     | Seize   | Seize  | L3 Advice Received      | L3 Advice Received Seize       |

  @EBE000320-2288
  @EBE000320-2873Regression
    Examples:
      | User Role                                | View                         | Outcome | Action | Status Before | Comment           |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Cancel  | Cancel | L3 Pending    | L3 Pending Cancel |

  @ignore
  @20-62
  @P2
  @WLM
  @Screens
  @Functional
  @Positive
  @EBE000320-2288
  @CPL
  Scenario Outline: 20-62 Verify that Originally blocked payment section is displayed properly for CPL alerts on WLM SEPA Alert Details screen
    Given I have file "<Request message>" available in SVN
    When I log into NetReveal as "L3 Sanction Investigator + CPL Requestor"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Add Payment to CPL"
    And I insert request message from SVN "<Request message>" file into message box on Add Payment to CPL screen
    And I insert "<Requestor's comment>" into comment box on Add Payment to CPL screen
    And I click on "Submit" button on Add Payment to CPL screen
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "New" status on CPL Requests screen
    And I filter results by "Comment" column with "<Requestor's comment>" value
    Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
    When I sort by column: "Last Updated" in "DESC" order
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    And I perform "Add" key action on Cancelled Payment List Entry screen
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I open list "Cancelled Payments list" on Standard List Manager screen
    And I rebuild all indexes on Standard Lists Manager screen
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    And I change Data Source to "SWIFT_MX" on Ad hoc Lookup screen
    And I provide following values to Datasource fields section on Ad hoc Lookup screen
      | creditor_account | <IBAN> |
      | debtor_account   | <IBAN> |
    And I process values with storing alerts on Ad hoc Lookup screen
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | WLM        |
      | Active/Inactive        | Active     |
      | Status                 | L1 New     |
    And I filter results by "Detection Check" column with "cpl" value
    And I sort by column: "Alert Identifier" in "DESC" order
    Then I assert that I see at least one alert in Matching Alerts section on All Alerts screen
    When I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that "Watch Record Information Entry" section is not present on Alert Details screen
    And I assert that "Originally blocked payment" section is present on Alert Details screen
    And I assert that Originally blocked payment section contains "<Requestor's comment>" comment on WLM SEPA Alert Details screen
    And I assert that Originally blocked payment section contains parsed message on WLM SEPA Alert Details screen
      | account_in XXXASDASDFG                        |
      | account_out XXXASDASDFG                       |
      | agent_bic_in DEUTDEF0                         |
      | agent_bic_out NDEANOKKVPU                     |
      | amount 40                                     |
      | beneficiary_account XXXASDASDFG               |
      | beneficiary_address_line Jana Nowaka          |
      | beneficiary_address_line_l1 Jurek Odbieracz   |
      | beneficiary_address_line_l2 Jana Nowaka       |
      | beneficiary_agent_bic NDEANOKKVPU             |
      | beneficiary_agent_bic_bic6 NDEANO             |
      | beneficiary_agent_bic_iso2 NO                 |
      | beneficiary_name Jurek Odbieracz              |
      | creditor_account XXXASDASDFG                  |
      | creditor_address_line Jana Nowaka             |
      | creditor_address_line_l1 Jurek Odbieracz      |
      | creditor_address_line_l2 Jana Nowaka          |
      | creditor_agent_bic NDEANOKKVPU                |
      | creditor_agent_bic_bic6 NDEANO                |
      | creditor_agent_bic_iso2 NO                    |
      | creditor_country CU                           |
      | creditor_name Jurek Odbieracz                 |
      | currency EUR                                  |
      | debtor_account XXXASDASDFG                    |
      | debtor_address_line Jerzy Wysylacz            |
      | debtor_address_line_l1 8139 GOOD STREET       |
      | debtor_address_line_l2 Jerzy Wysylacz         |
      | debtor_agent_bic DEUTDEF0                     |
      | debtor_agent_bic_bic6 DEUTDE                  |
      | debtor_agent_bic_iso2 DE                      |
      | debtor_country CU                             |
      | debtor_name Jerzy Wysylacz                    |
      | direction I                                   |
      | interbank_settlement_amount_currency EUR      |
      | message_identification autoTest_cplAlert02    |
      | mti pacs.008.001.01                           |
      | ordering_account XXXASDASDFG                  |
      | ordering_address_line Jerzy Wysylacz          |
      | ordering_address_line_l1 8139 GOOD STREET     |
      | ordering_address_line_l2 Jerzy Wysylacz       |
      | ordering_agent_bic DEUTDEF0                   |
      | ordering_agent_bic_bic6 DEUTDE                |
      | ordering_agent_bic_iso2 DE                    |
      | ordering_name Jerzy Wysylacz                  |
      | organisation_in NDEANOKKVPU                   |
      | organisation_in_bic6 NDEANO                   |
      | organisation_in_iso2 NO                       |
      | organisation_out DEUTDEF0                     |
      | organisation_out_bic6 DEUTDE                  |
      | organisation_out_iso2 DE                      |
      | receiver_bic NDEANOKKVPU                      |
      | remittance_information_unstructured Jan Nowak |
      | sender_bic DEUTDEF0                           |
      | total_settlement_amount_currency E...         |
    And I am on Main Menu
    And I log out

    Examples:
      | Request message             | Requestor's comment | View               | IBAN        |
      | cplReqestsTestMessage02.xml | autoTest_cplAlert02 | Watch List Manager | XXXASDASDFG |

  @ignore
  @20-63
  @P2
  @WLM
  @Sepa
  @Workflows
  @Positive
  @ConfirmReview
  @AuditLog
  @EBE000320-2269
  Scenario Outline: 20-63 Verify that performing the Confirm Review action creates an entry in the Audit Log (status: <Status>, match: <Match Type>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | Nordea Bank Estonia    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM RT Alert Details screen
    And I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM RT Alert Details screen:
      | Action         | From Status | To Status | Reason    |
      | Confirm Review | <Status>    | <Status>  | <Outcome> |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status              | Outcome                          | Check Reason        | Match Type |
      | TSS L1 Investigator EE group          | L1 Review Requested | NSI - Vessel not Individual      | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L2 Investigator EE group          | L2 Review Requested | Pass - Permissible Sectoral      | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L3 Sanction Investigator EE group | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L3 Fraud Investigator EE group    | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      |

  @ignore
  @20-85
  @P2
  @WLM
  @Sepa
  @EBE000320-2511
  Scenario Outline: 20-85 Verify that matches present in alert details but they are suppressed:
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I provide and submit a search criteria on All Alerts screen:
      | field         | value                  |
      | Alert Source  | Real Time              |
      | Type/Sub-Type | Filtering Transactions |
      | Message ID    | <Msg Id>               |
    And I open the first alert from the search results list on All Alerts screen
    Then I assert that following data is in All Matches section on Alert Details screen:
      | Check Name   | Match Data   | Outcome Comment   |
      | <Check Name> | <Match Data> | <Outcome Comment> |
    And I am on Main Menu
    And I log out

    Examples:
      | Msg Id                | Check Name                                                               | Match Data                                                                                                                                                                                                                                                                                                  | Outcome Comment          |
      | EBE000320-2511#001#p4 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Mugabe                                                                                                                                                                                                                           | Not presented for review |
      | EBE000320-2511#001#p4 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Gabriel Mugabe                                                                                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#001#p4 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert G Mugabe                                                                                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#001#p3 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Mugabe                                                                                                                                                                                                                           | Not presented for review |
      | EBE000320-2511#001#p3 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Gabriel Mugabe                                                                                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#001#p3 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert G Mugabe                                                                                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#001#p8 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Mugabe                                                                                                                                                                                                                           | Not presented for review |
      | EBE000320-2511#001#p8 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Gabriel Mugabe                                                                                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#001#p8 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert G Mugabe                                                                                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#003#p4 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe                                                                                                                                                                                                                                  | Not presented for review |
      | EBE000320-2511#003#p4 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe                                                                                                                                                                                                                                 | Not presented for review |
      | EBE000320-2511#003#p4 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe                                                                                                                                                                                                                                | Not presented for review |
      | EBE000320-2511#003#p3 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe                                                                                                                                                                                                                                  | Not presented for review |
      | EBE000320-2511#003#p3 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe                                                                                                                                                                                                                                 | Not presented for review |
      | EBE000320-2511#003#p3 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe                                                                                                                                                                                                                                | Not presented for review |
      | EBE000320-2511#003#p8 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe                                                                                                                                                                                                                                  | Not presented for review |
      | EBE000320-2511#003#p8 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe                                                                                                                                                                                                                                 | Not presented for review |
      | EBE000320-2511#003#p8 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe                                                                                                                                                                                                                                | Not presented for review |
      | EBE000320-2511#004#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Viktorovich Galkin                                                                                                                                               | Not presented for review |
      | EBE000320-2511#004#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match &g… | Not presented for review |
      | EBE000320-2511#004#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Halkin…                                                                 | Not presented for review |
      | EBE000320-2511#004#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#004#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Alexander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galk… | Not presented for review |
      | EBE000320-2511#004#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Galkin                                                                                                                                                           | Not presented for review |
      | EBE000320-2511#004#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Oleksandr Galkin…                                                                    | Not presented for review |
      | EBE000320-2511#004#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr V Galkin                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#004#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Viktorovich Galkin                                                                                                                                               | Not presented for review |
      | EBE000320-2511#004#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match &g… | Not presented for review |
      | EBE000320-2511#004#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Halkin…                                                                 | Not presented for review |
      | EBE000320-2511#004#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#004#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Alexander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galk… | Not presented for review |
      | EBE000320-2511#004#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Galkin                                                                                                                                                           | Not presented for review |
      | EBE000320-2511#004#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Oleksandr Galkin…                                                                    | Not presented for review |
      | EBE000320-2511#004#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr V Galkin                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#004#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Viktorovich Galkin                                                                                                                                               | Not presented for review |
      | EBE000320-2511#004#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match &g… | Not presented for review |
      | EBE000320-2511#004#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Halkin…                                                                 | Not presented for review |
      | EBE000320-2511#004#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#004#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Alexander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galk… | Not presented for review |
      | EBE000320-2511#004#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Galkin                                                                                                                                                           | Not presented for review |
      | EBE000320-2511#004#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Oleksandr Galkin…                                                                    | Not presented for review |
      | EBE000320-2511#004#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr V Galkin                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#005#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin                                                                                                                                                      | Not presented for review |
      | EBE000320-2511#005#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Alexandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Te… | Not presented for review |
      | EBE000320-2511#005#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr V Halkin…                                                       | Not presented for review |
      | EBE000320-2511#005#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin                                                                                                                                                    | Not presented for review |
      | EBE000320-2511#005#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin F… | Not presented for review |
      | EBE000320-2511#005#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin                                                                                                                                                      | Not presented for review |
      | EBE000320-2511#005#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Alexandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Te… | Not presented for review |
      | EBE000320-2511#005#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr V Halkin…                                                       | Not presented for review |
      | EBE000320-2511#005#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin                                                                                                                                                    | Not presented for review |
      | EBE000320-2511#005#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin F… | Not presented for review |
      | EBE000320-2511#005#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin                                                                                                                                                      | Not presented for review |
      | EBE000320-2511#005#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Alexandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Te… | Not presented for review |
      | EBE000320-2511#005#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr V Halkin…                                                       | Not presented for review |
      | EBE000320-2511#005#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin                                                                                                                                                    | Not presented for review |
      | EBE000320-2511#005#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin F… | Not presented for review |
      | EBE000320-2511#006#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass…            | Not presented for review |
      | EBE000320-2511#006#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafá Tlas creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tlass Tala…                           | Not presented for review |
      | EBE000320-2511#006#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass                                                                                                                                                                        | Not presented for review |
      | EBE000320-2511#006#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass…                                                                                                    | Not presented for review |
      | EBE000320-2511#006#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass                                                                                                                                                                  | Not presented for review |
      | EBE000320-2511#006#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa T Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass…                                                                                               | Not presented for review |
      | EBE000320-2511#006#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass                                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#006#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass                                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#006#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass…            | Not presented for review |
      | EBE000320-2511#006#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafá Tlas creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tlass Tala…                           | Not presented for review |
      | EBE000320-2511#006#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass                                                                                                                                                                        | Not presented for review |
      | EBE000320-2511#006#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass…                                                                                                    | Not presented for review |
      | EBE000320-2511#006#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass                                                                                                                                                                  | Not presented for review |
      | EBE000320-2511#006#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa T Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass…                                                                                               | Not presented for review |
      | EBE000320-2511#006#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass                                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#006#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass                                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#006#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass…            | Not presented for review |
      | EBE000320-2511#006#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafá Tlas creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tlass Tala…                           | Not presented for review |
      | EBE000320-2511#006#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass                                                                                                                                                                        | Not presented for review |
      | EBE000320-2511#006#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass…                                                                                                    | Not presented for review |
      | EBE000320-2511#006#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass                                                                                                                                                                  | Not presented for review |
      | EBE000320-2511#006#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa T Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass…                                                                                               | Not presented for review |
      | EBE000320-2511#006#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass                                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#006#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass                                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#008#p4 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe                                                                                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#008#p4 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe                                                                                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#008#p4 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe                                                                                                                                                                                                                        | Not presented for review |
      | EBE000320-2511#008#p3 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe                                                                                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#008#p3 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe                                                                                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#008#p3 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe                                                                                                                                                                                                                        | Not presented for review |
      | EBE000320-2511#008#p8 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe                                                                                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#008#p8 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe                                                                                                                                                                                                                         | Not presented for review |
      | EBE000320-2511#008#p8 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe                                                                                                                                                                                                                        | Not presented for review |
      | EBE000320-2511#009#p4 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert G Mugabe                                                                                                                                                                                                                                | Not presented for review |
      | EBE000320-2511#009#p3 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert G Mugabe                                                                                                                                                                                                                                | Not presented for review |
      | EBE000320-2511#009#p8 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert G Mugabe                                                                                                                                                                                                                                | Not presented for review |
      | EBE000320-2511#010#p4 | Creditor Name against Global Sanctions Entity Name                       | creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Ports                                                                                                                                                                                                                                      | Not presented for review |
      | EBE000320-2511#010#p4 | Creditor Address Line against Global Sanctions Entity Name               | creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal-300                                                                                                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#010#p3 | Creditor Name against Global Sanctions Entity Name                       | creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Ports                                                                                                                                                                                                                                      | Not presented for review |
      | EBE000320-2511#010#p3 | Creditor Address Line against Global Sanctions Entity Name               | creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal-300                                                                                                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#010#p8 | Creditor Name against Global Sanctions Entity Name                       | creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Ports                                                                                                                                                                                                                                      | Not presented for review |
      | EBE000320-2511#010#p8 | Creditor Address Line against Global Sanctions Entity Name               | creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal-300                                                                                                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#011#p4 | Creditor Name against Local Sanctions Entity Name                        | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = IBDA C Free Text Match >= 85% IBDA-C                                                                                                                                                                                           | Not presented for review |
      | EBE000320-2511#011#p4 | Creditor Address Line against Local Sanctions Entity Name                | organisation = GB Restrictive Exact Match Nordea Bank London creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Novorossiya                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#011#p3 | Creditor Name against Local Sanctions Entity Name                        | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = IBDA C Free Text Match >= 85% IBDA-C                                                                                                                                                                                           | Not presented for review |
      | EBE000320-2511#011#p3 | Creditor Address Line against Local Sanctions Entity Name                | organisation = GB Restrictive Exact Match Nordea Bank London creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Novorossiya                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#011#p8 | Creditor Name against Local Sanctions Entity Name                        | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = IBDA C Free Text Match >= 85% IBDA-C                                                                                                                                                                                           | Not presented for review |
      | EBE000320-2511#011#p8 | Creditor Address Line against Local Sanctions Entity Name                | organisation = GB Restrictive Exact Match Nordea Bank London creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Novorossiya                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#012#p4 | Remittance Additional Information against Global Sanctions Aircraft Name | remittance_additional_information = RA 02791 Free Text Match >= 85% RA-02791                                                                                                                                                                                                                                | Not presented for review |
      | EBE000320-2511#012#p3 | Remittance Additional Information against Global Sanctions Aircraft Name | remittance_additional_information = RA 02791 Free Text Match >= 85% RA-02791                                                                                                                                                                                                                                | Not presented for review |
      | EBE000320-2511#012#p8 | Remittance Additional Information against Global Sanctions Aircraft Name | remittance_additional_information = RA 02791 Free Text Match >= 85% RA-02791                                                                                                                                                                                                                                | Not presented for review |
      | EBE000320-2511#013#p4 | Remittance Additional Information against Local Sanctions Aircraft Name  | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% VQ-BTG                                                                                                                                                               | Not presented for review |
      | EBE000320-2511#013#p3 | Remittance Additional Information against Local Sanctions Aircraft Name  | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% VQ-BTG                                                                                                                                                               | Not presented for review |
      | EBE000320-2511#013#p8 | Remittance Additional Information against Local Sanctions Aircraft Name  | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% VQ-BTG                                                                                                                                                               | Not presented for review |
      | EBE000320-2511#014#p4 | Remittance Additional Information against Global Sanctions Ship Name     | remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot-02                                                                                                                                                                                                                        | Not presented for review |
      | EBE000320-2511#014#p3 | Remittance Additional Information against Global Sanctions Ship Name     | remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot-02                                                                                                                                                                                                                        | Not presented for review |
      | EBE000320-2511#014#p8 | Remittance Additional Information against Global Sanctions Ship Name     | remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot-02                                                                                                                                                                                                                        | Not presented for review |
      | EBE000320-2511#015#p4 | Remittance Additional Information against Local Sanctions Ship Name      | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Djebel Amilah Free Text Match >= 85% Jebel Amilah                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#015#p3 | Remittance Additional Information against Local Sanctions Ship Name      | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Djebel Amilah Free Text Match >= 85% Jebel Amilah                                                                                                                                                          | Not presented for review |
      | EBE000320-2511#015#p8 | Remittance Additional Information against Local Sanctions Ship Name      | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Djebel Amilah Free Text Match >= 85% Jebel Amilah                                                                                                                                                          | Not presented for review |

  @ignore
  @20-86
  @P2
  @WLM
  @Sepa
  @EBE000320-2511
  Scenario Outline: 20-86 Verify that matches present in alert details and are not suppressed:
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I provide and submit a search criteria on All Alerts screen:
      | field         | value                  |
      | Alert Source  | Real Time              |
      | Type/Sub-Type | Filtering Transactions |
      | Message ID    | <Msg Id>               |
    And I open the first alert from the search results list on All Alerts screen
    Then I assert that following data is in All Matches section on Alert Details screen:
      | Check Name   | Match Data   | Outcome Comment |
      | <Check Name> | <Match Data> |                 |
    And I am on Main Menu
    And I log out

    Examples:
      | Msg Id                | Check Name                                                               | Match Data                                                                                                                                                                                                                                                                                                |
      | EBE000320-2511#001#p4 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Gabriel Mugabe                                                                                                                                                                                                                 |
      | EBE000320-2511#001#p3 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Gabriel Mugabe                                                                                                                                                                                                                 |
      | EBE000320-2511#001#p8 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Gabriel Mugabe                                                                                                                                                                                                                 |
      | EBE000320-2511#002#p4 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Sahib Hottak Free Text Match >= 85% Sahib                                                                                                                                                                                                                                                 |
      | EBE000320-2511#002#p4 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak                                                                                                                                                                         |
      | EBE000320-2511#002#p3 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Sahib Hottak Free Text Match >= 85% Sahib                                                                                                                                                                                                                                                 |
      | EBE000320-2511#002#p3 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak                                                                                                                                                                         |
      | EBE000320-2511#002#p8 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Sahib Hottak Free Text Match >= 85% Sahib                                                                                                                                                                                                                                                 |
      | EBE000320-2511#002#p8 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak                                                                                                                                                                         |
      | EBE000320-2511#003#p4 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe                                                                                                                                                                                                                        |
      | EBE000320-2511#003#p3 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe                                                                                                                                                                                                                        |
      | EBE000320-2511#003#p8 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe                                                                                                                                                                                                                        |
      | EBE000320-2511#005#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr Halkin…                                                         |
      | EBE000320-2511#005#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr Halkin…                                                         |
      | EBE000320-2511#005#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr Halkin…                                                         |
      | EBE000320-2511#006#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlas Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass Tala creditor_… |
      | EBE000320-2511#006#p4 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlas creditor_name = Mustafa … |
      | EBE000320-2511#006#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlas creditor_name = Mustafa … |
      | EBE000320-2511#006#p3 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlas Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass Tala creditor_… |
      | EBE000320-2511#006#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlas creditor_name = Mustafa … |
      | EBE000320-2511#006#p8 | Creditor Name against Local Sanctions Individual Name                    | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlas Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass Tala creditor_… |
      | EBE000320-2511#007#p4 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Sahib Hottak Free Text Match >= 85% Sahib                                                                                                                                                                                                                                                 |
      | EBE000320-2511#007#p4 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak                                                                                                                                                                         |
      | EBE000320-2511#007#p4 | Ultimate Creditor Name against Global Sanctions Individual Name          | ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib                                                                                                                                                                                                                                        |
      | EBE000320-2511#007#p4 | Ultimate Creditor Name against Global Sanctions Individual Name          | ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak                                                                                                                                                       |
      | EBE000320-2511#007#p3 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Sahib Hottak Free Text Match >= 85% Sahib                                                                                                                                                                                                                                                 |
      | EBE000320-2511#007#p3 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak                                                                                                                                                                         |
      | EBE000320-2511#007#p3 | Ultimate Creditor Name against Global Sanctions Individual Name          | ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib                                                                                                                                                                                                                                        |
      | EBE000320-2511#007#p3 | Ultimate Creditor Name against Global Sanctions Individual Name          | ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak                                                                                                                                                       |
      | EBE000320-2511#007#p8 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Sahib Hottak Free Text Match >= 85% Sahib                                                                                                                                                                                                                                                 |
      | EBE000320-2511#007#p8 | Creditor Name against Global Sanctions Individual Name                   | creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak                                                                                                                                                                         |
      | EBE000320-2511#007#p8 | Ultimate Creditor Name against Global Sanctions Individual Name          | ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib                                                                                                                                                                                                                                        |
      | EBE000320-2511#007#p8 | Ultimate Creditor Name against Global Sanctions Individual Name          | ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak                                                                                                                                                       |
      | EBE000320-2511#008#p4 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe                                                                                                                                                                                                                |
      | EBE000320-2511#008#p3 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe                                                                                                                                                                                                                |
      | EBE000320-2511#008#p8 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe                                                                                                                                                                                                                |
      | EBE000320-2511#009#p4 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Gabriel Mugabe Free Text Match >= 85% Gabriel Mugabe                                                                                                                                                                                                                              |
      | EBE000320-2511#009#p4 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert Mugabe                                                                                                                                                                                                                                |
      | EBE000320-2511#009#p3 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Gabriel Mugabe Free Text Match >= 85% Gabriel Mugabe                                                                                                                                                                                                                              |
      | EBE000320-2511#009#p3 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert Mugabe                                                                                                                                                                                                                                |
      | EBE000320-2511#009#p8 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Gabriel Mugabe Free Text Match >= 85% Gabriel Mugabe                                                                                                                                                                                                                              |
      | EBE000320-2511#009#p8 | Creditor Address Line against Global Sanctions Individual Name           | creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert Mugabe                                                                                                                                                                                                                                |
      | EBE000320-2511#010#p4 | Creditor Name against Global Sanctions Entity Name                       | creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Sea Ports                                                                                                                                                                                                                                |
      | EBE000320-2511#010#p4 | Creditor Address Line against Global Sanctions Entity Name               | creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal 300                                                                                                                                                                                                                                        |
      | EBE000320-2511#010#p3 | Creditor Name against Global Sanctions Entity Name                       | creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Sea Ports                                                                                                                                                                                                                                |
      | EBE000320-2511#010#p3 | Creditor Address Line against Global Sanctions Entity Name               | creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal 300                                                                                                                                                                                                                                        |
      | EBE000320-2511#010#p8 | Creditor Name against Global Sanctions Entity Name                       | creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Sea Ports                                                                                                                                                                                                                                |
      | EBE000320-2511#010#p8 | Creditor Address Line against Global Sanctions Entity Name               | creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal 300                                                                                                                                                                                                                                        |
      | EBE000320-2511#011#p4 | Creditor Name against Local Sanctions Entity Name                        | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = IBDA C Free Text Match >= 85% IBDA C                                                                                                                                                                                         |
      | EBE000320-2511#011#p4 | Creditor Address Line against Local Sanctions Entity Name                | organisation = GB Restrictive Exact Match Nordea Bank London creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Hromadskyy rukh Novorosiya                                                                                                                                         |
      | EBE000320-2511#011#p3 | Creditor Name against Local Sanctions Entity Name                        | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = IBDA C Free Text Match >= 85% IBDA C                                                                                                                                                                                         |
      | EBE000320-2511#011#p3 | Creditor Address Line against Local Sanctions Entity Name                | organisation = GB Restrictive Exact Match Nordea Bank London creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Hromadskyy rukh Novorosiya                                                                                                                                         |
      | EBE000320-2511#011#p8 | Creditor Name against Local Sanctions Entity Name                        | organisation = GB Restrictive Exact Match Nordea Bank London creditor_name = IBDA C Free Text Match >= 85% IBDA C                                                                                                                                                                                         |
      | EBE000320-2511#011#p8 | Creditor Address Line against Local Sanctions Entity Name                | organisation = GB Restrictive Exact Match Nordea Bank London creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Hromadskyy rukh Novorosiya                                                                                                                                         |
      | EBE000320-2511#012#p4 | Remittance Additional Information against Global Sanctions Aircraft Name | remittance_additional_information = RA 02791 Free Text Match >= 85% RA 02791                                                                                                                                                                                                                              |
      | EBE000320-2511#012#p3 | Remittance Additional Information against Global Sanctions Aircraft Name | remittance_additional_information = RA 02791 Free Text Match >= 85% RA 02791                                                                                                                                                                                                                              |
      | EBE000320-2511#012#p8 | Remittance Additional Information against Global Sanctions Aircraft Name | remittance_additional_information = RA 02791 Free Text Match >= 85% RA 02791                                                                                                                                                                                                                              |
      | EBE000320-2511#013#p4 | Remittance Additional Information against Local Sanctions Aircraft Name  | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTG                                                                                                                                                     |
      | EBE000320-2511#013#p4 | Remittance Additional Information against Local Sanctions Aircraft Name  | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTS                                                                                                                                                     |
      | EBE000320-2511#013#p3 | Remittance Additional Information against Local Sanctions Aircraft Name  | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTG                                                                                                                                                     |
      | EBE000320-2511#013#p3 | Remittance Additional Information against Local Sanctions Aircraft Name  | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTS                                                                                                                                                     |
      | EBE000320-2511#013#p8 | Remittance Additional Information against Local Sanctions Aircraft Name  | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTG                                                                                                                                                     |
      | EBE000320-2511#013#p8 | Remittance Additional Information against Local Sanctions Aircraft Name  | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTS                                                                                                                                                     |
      | EBE000320-2511#014#p4 | Remittance Additional Information against Global Sanctions Ship Name     | remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot 02                                                                                                                                                                                                                      |
      | EBE000320-2511#014#p3 | Remittance Additional Information against Global Sanctions Ship Name     | remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot 02                                                                                                                                                                                                                      |
      | EBE000320-2511#014#p8 | Remittance Additional Information against Global Sanctions Ship Name     | remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot 02                                                                                                                                                                                                                      |
      | EBE000320-2511#015#p4 | Remittance Additional Information against Local Sanctions Ship Name      | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Djebel Amilah Free Text Match >= 85% Djebel Amilah                                                                                                                                                       |
      | EBE000320-2511#015#p3 | Remittance Additional Information against Local Sanctions Ship Name      | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Djebel Amilah Free Text Match >= 85% Djebel Amilah                                                                                                                                                       |
      | EBE000320-2511#015#p8 | Remittance Additional Information against Local Sanctions Ship Name      | organisation = GB Restrictive Exact Match Nordea Bank London remittance_additional_information = Djebel Amilah Free Text Match >= 85% Djebel Amilah                                                                                                                                                       |

  @ignore
  @20-87
  @P2
  @WLM
  @Sepa
  @EBE000320-2511
  Scenario Outline: 20-87 Verify that audit log is properly populated for suppressed matches
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I provide and submit a search criteria on All Alerts screen:
      | field         | value                  |
      | Alert Source  | Real Time              |
      | Type/Sub-Type | Filtering Transactions |
      | Message ID    | <Msg Id>               |
    And I open the first alert from the search results list on All Alerts screen
    And I open the "Audit Log" tab on the WLM RT Alert Details screen
    Then I assert that there are following audit log comments: "<Comments>"
    And I am on Main Menu
    And I log out

    Examples:
      | Msg Id                | Comments                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | EBE000320-2511#001#p8 | Not presented for review - substring match: creditor_name = "<cm>Robert Mugabe</cm> Gabriel Mugabe" matched FACTIVA PFA UID 207763: Robert Mugabe (100.0 %),Not presented for review - substring match: creditor_name = "Robert <cm>Mugabe Gabriel Mugabe</cm>" matched FACTIVA PFA UID 207763: Gabriel Mugabe (100.0 %),Not presented for review - substring match: creditor_name = "<cm>Robert Mugabe</cm> Gabriel Mugabe" matched FACTIVA PFA UID 207763: Robert G Mugabe (92.3 %)                                                                |
      | EBE000320-2511#007#p4 | Not presented for review - duplicate match: creditor_name = "<cm>Sahib Hottak</cm>" matched FACTIVA PFA UID 40691: Sahib Hottak (100.0 %),Not presented for review - duplicate match: ultimate_creditor_name = "<cm>Sahib Hottak</cm>" matched FACTIVA PFA UID 40691: Sahib Hottak (100.0 %)                                                                                                                                                                                                                                                         |
      | EBE000320-2511#004#p3 | Not presented for review - lower percentage match: creditor_name = "<cm>Aleksandr Viktorovich Galkin</cm>" matched FACTIVA PFA UID 949637: Oleksander Viktorovych Galkin (88.9 %),Not presented for review - lower percentage match: creditor_name = "<cm>Aleksandr Viktorovich Galkin</cm>" matched FACTIVA PFA UID 949637: Oleksander Viktorovych Halkin (85.2 %),Not presented for review - lower percentage match: creditor_name = "<cm>Aleksandr Viktorovich Galkin</cm>" matched FACTIVA PFA UID 949637: Oleksandr Viktorovych Galkin (92.3 %) |

    @ignore
    @20-88
    @P2
    @WLM
    @Sepa
  Scenario Outline: 20-88 Verify that values in message details tab are correctly displayed in the respective fields on Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I provide and submit a search criteria on All Alerts screen:
      | field         | value                  |
      | Alert Source  | Real Time              |
      | Type/Sub-Type | Filtering Transactions |
      | Message ID    | <Msg Id>               |
    Then I assert that all matching alerts have "<Msg Id>" as message id on All Alerts screen
    When I open the first alert from the search results list on All Alerts screen
    Then I assert that I can see following data message details tab on SEPA Alert Details screen:
      | Receiver BIC   | Sender BIC   | MT   | Value Date   | Amount   | Currency   | I/O   |
      | <Receiver BIC> | <Sender BIC> | <MT> | <Value Date> | <Amount> | <Currency> | <I/O> |
    When I click on tab with label: "Alert Details"
    Then I assert that that message id is equal to "<Msg Id>" in Alert Details tab on SEPA Alert Details screen
    And I am on Main Menu
    And I log out

      @EBE000320-2431
      Examples:
        | Msg Id                | Receiver BIC | Sender BIC  | MT                | Value Date | Amount | Currency | I/O |
        | EBE000320-2431#001#p3 | RECEGBXXXXX  | AAAAGBXXXXX | FIToFICstmrCdtTrf | 10/09/2020 | 100000 | EUR      | O   |
        | EBE000320-2431#002#p4 | RECEGBXXXXX  | AAAAGBXXXXX | PmtRtr            | 10/09/2020 | 100000 | EUR      | O   |
        | EBE000320-2431#003#p8 | RECEGBXXXXX  | AAAAGBXXXXX | FIToFICstmrCdtTrf | 10/09/2020 | 100000 | EUR      | O   |
        | EBE000320-2431#004#p3 | AAAAGBXXXXX  | SENDGBXXXXX | FIToFICstmrCdtTrf | 10/09/2020 | 100000 | EUR      | I   |
        | EBE000320-2431#005#p4 | AAAAGBXXXXX  | SENDGBXXXXX | PmtRtr            | 10/09/2020 | 100000 | EUR      | I   |
        | EBE000320-2431#006#p8 | AAAAGBXXXXX  | SENDGBXXXXX | FIToFICstmrCdtTrf | 10/09/2020 | 100000 | EUR      | I   |
