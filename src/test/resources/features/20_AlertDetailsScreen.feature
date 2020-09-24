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
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
      | Type/Sub-Type          | AML             |
      | Alert Source           | SM              |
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

  @EBE000320-1219
  @EBE000320-1036
    Examples:
      | User Role        | Status Before | Status After |
      | AML Investigator | New           | Linked       |
      | AML Investigator | Triage        | Linked       |
      | AML Investigator | Escalated     | Linked       |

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
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status Before>   |
      | Type/Sub-Type          | AML               |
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
  @EBE000320-1036
  @EBE000320-1216
    Examples:
      | User Role        | Active/Inactive | Status Before | Action           | Status After |
      | AML Investigator | Active          | Escalated     | Revert to Triage | Triage       |
      | AML Investigator | Active          | Triage        | Escalate         | Escalated    |
      | AML Supervisor   | Active          | Triage        | Escalate         | Escalated    |
      | AML Supervisor   | Active          | Escalated     | Revert to Triage | Triage       |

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
      | Alert Source           | MANUAL     |
      | Active/Inactive        | Active     |
      | Status                 | <Status>   |
      | Type/Sub-Type          | AML        |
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
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |
      | Type/Sub-Type          | AML               |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Key Actions section is empty on Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-1036
    Examples:
      | User Role             | Active/Inactive | Status                |
      | AML Read-Only         | Active          | New                   |
      | AML Read-Only         | Active          | Triage                |
      | AML Read-Only         | Active          | Escalated             |
      | AML Read-Only         | Active          | Linked                |
      | AML Read-Only         | Inactive        | Closed Suspicious     |
      | AML Read-Only         | Inactive        | Closed Non Suspicious |
      | AML Read-Only         | Inactive        | Linked Closed         |

      | AML Quality Assurance | Active          | New                   |
      | AML Quality Assurance | Active          | Triage                |
      | AML Quality Assurance | Active          | Escalated             |
      | AML Quality Assurance | Active          | Linked                |
      | AML Quality Assurance | Inactive        | Closed Suspicious     |
      | AML Quality Assurance | Inactive        | Closed Non Suspicious |
      | AML Quality Assurance | Inactive        | Linked Closed         |

  @EBE000320-1036
  @EBE000320-1922
    Examples:
      | User Role      | Active/Inactive | Status                |
      | Group CRO Role | Active          | New                   |
      | Group CRO Role | Active          | Triage                |
      | Group CRO Role | Active          | Escalated             |
      | Group CRO Role | Active          | Linked                |
      | Group CRO Role | Inactive        | Closed Suspicious     |
      | Group CRO Role | Inactive        | Closed Non Suspicious |
      | Group CRO Role | Inactive        | Linked Closed         |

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
    And I go to Alert Details tab on Alert Details screen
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
    And I go to Alert Details tab on Alert Details screen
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
  @EBE000320-1216
    Examples:
      | User Role      | Active/Inactive | Type/Sub-Type | Source | Status                | Button                  |
      | AML Supervisor | Active          | AML           |        | New                   | Close as Suspicious     |
      | AML Supervisor | Active          | AML           |        | New                   | Close as Non Suspicious |
      | AML Supervisor | Active          | AML           |        | New                   | Link to Existing Case   |
      | AML Supervisor | Active          | AML           |        | New                   | Link to Current Case    |
      | AML Supervisor | Active          | AML           |        | New                   | Link to New Case        |
      | AML Supervisor | Active          | AML           |        | Triage                | Close as Suspicious     |
      | AML Supervisor | Active          | AML           |        | Triage                | Close as Non Suspicious |
      | AML Supervisor | Active          | AML           |        | Triage                | Link to Existing Case   |
      | AML Supervisor | Active          | AML           |        | Triage                | Link to Current Case    |
      | AML Supervisor | Active          | AML           |        | Triage                | Link to New Case        |
      | AML Supervisor | Active          | AML           |        | Escalated             | Close as Suspicious     |
      | AML Supervisor | Active          | AML           |        | Escalated             | Close as Non Suspicious |
      | AML Supervisor | Active          | AML           |        | Escalated             | Link to Existing Case   |
      | AML Supervisor | Active          | AML           |        | Escalated             | Link to Current Case    |
      | AML Supervisor | Active          | AML           |        | Escalated             | Link to New Case        |
      | AML Supervisor | Active          | AML           |        | Linked                | Unlink                  |
      | AML Supervisor | Inactive        | AML           |        | Closed Suspicious     | Re-open                 |
      | AML Supervisor | Inactive        | AML           |        | Closed Non Suspicious | Re-open                 |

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
      | AML Supervisor   | Active          | New                   | 1               |
      | AML Supervisor   | Active          | Triage                | 2               |
      | AML Supervisor   | Active          | Escalated             | 2               |
      | AML Supervisor   | Active          | Linked                | 0               |
      | AML Supervisor   | Inactive        | Linked Closed         | 0               |
      | AML Supervisor   | Inactive        | Closed Suspicious     | 0               |
      | AML Supervisor   | Inactive        | Closed Non Suspicious | 0               |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L1 Investigator NO group | L1 New              | L2 Pending   | Escalate to L2 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L1 Investigator NO group | L1 New              | L2 Pending   | Escalate to L2 | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L1 Investigator NO group | L1 Review Requested | L2 Pending   | Escalate to L2 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L1 Investigator NO group | L1 New              | L2 Pending   | Escalate to L2 | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L1 Investigator NO group | L1 New              | L2 Pending   | Escalate to L2 | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L1 Investigator NO group | L1 Review Requested | L2 Pending   | Escalate to L2 | tss_g_sanc_ent_bic6 | Sanctions  | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L2 Investigator NO group | L2 Pending              | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Pending              | L3 Pending   | Escalate to L3 | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L2 Investigator NO group | L2 Review Requested     | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Awaiting Information | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Information Received | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L2 Investigator NO group | L2 Pending              | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator NO group | L2 Pending              | L3 Pending   | Escalate to L3 | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L2 Investigator NO group | L2 Review Requested     | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator NO group | L2 Awaiting Information | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator NO group | L2 Information Received | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L1 Investigator NO group RR | L1 New        | L1 Review Requested | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L1 Trainee NO group RR      | L1 New        | L1 Review Requested | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L1 Investigator NO group RR | L1 New        | L1 Review Requested | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L1 Trainee NO group RR      | L1 New        | L1 Review Requested | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L2 Investigator NO group RR | L2 Pending              | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group RR | L2 Awaiting Information | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group RR | L2 Information Received | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group RR      | L2 Pending              | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group RR      | L2 Awaiting Information | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group RR      | L2 Information Received | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L2 Investigator NO group RR | L2 Pending              | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator NO group RR | L2 Awaiting Information | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator NO group RR | L2 Information Received | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee NO group RR      | L2 Pending              | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee NO group RR      | L2 Awaiting Information | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee NO group RR      | L2 Information Received | L2 Review Requested | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L3 Sanction Investigator NO group RR | L3 Pending              | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group RR | L3 Awaiting Information | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group RR | L3 Advice Received      | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group RR | L3 Information Received | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group RR    | L3 Pending              | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group RR    | L3 Awaiting Information | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group RR    | L3 Advice Received      | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group RR    | L3 Information Received | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Trainee NO group RR      | L3 Pending              | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group RR      | L3 Awaiting Information | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group RR      | L3 Advice Received      | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group RR      | L3 Information Received | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee NO group RR         | L3 Pending              | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group RR         | L3 Awaiting Information | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group RR         | L3 Advice Received      | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group RR         | L3 Information Received | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator NO group RR | L3 Pending              | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group RR | L3 Awaiting Information | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group RR | L3 Advice Received      | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group RR | L3 Information Received | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group RR    | L3 Pending              | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group RR    | L3 Awaiting Information | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group RR    | L3 Advice Received      | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group RR    | L3 Information Received | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Trainee NO group RR      | L3 Pending              | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee NO group RR      | L3 Awaiting Information | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee NO group RR      | L3 Advice Received      | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee NO group RR      | L3 Information Received | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Trainee NO group RR         | L3 Pending              | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee NO group RR         | L3 Awaiting Information | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee NO group RR         | L3 Advice Received      | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee NO group RR         | L3 Information Received | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L1 Investigator NO group | L1 New              | L1 Released  | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L1 Investigator NO group | L1 Review Requested | L1 Released  | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L1 Investigator NO group | L1 Review Requested | L1 Released  | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L2 Investigator NO group | L2 Pending              | L2 Released  | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Review Requested     | L2 Released  | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Awaiting Information | L2 Released  | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Information Received | L2 Released  | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L2 Investigator NO group | L2 Review Requested     | L2 Released  | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Released  | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Released  | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Released  | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Released  | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Released  | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Released  | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Released  | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Released  | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Released  | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Released  | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Released  | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Released  | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L2 Investigator NO group | L2 Pending              | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Review Requested     | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Information Received | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group      | L2 Pending              | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group      | L2 Review Requested     | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group      | L2 Information Received | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L2 Investigator NO group | L2 Pending              | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator NO group | L2 Review Requested     | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator NO group | L2 Information Received | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee NO group      | L2 Pending              | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee NO group      | L2 Review Requested     | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee NO group      | L2 Information Received | L2 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee NO group      | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee NO group         | L3 Review Requested     | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Information | Request Information | tss_g_fraud_iban    | Fraud      | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L2 Investigator NO group | L2 Awaiting Information | L2 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group      | L2 Awaiting Information | L2 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L2 Investigator NO group | L2 Awaiting Information | L2 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee NO group      | L2 Awaiting Information | L2 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Information | L3 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Information | L3 Information Received | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Information | L3 Information Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Information | L3 Information Received | tss_g_fraud_iban    | Fraud      | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee NO group      | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee NO group         | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Fraud      | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Fraud      | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Fraud      | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Sanctions  | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L3 Fraud Investigator NO group | L3 Pending              | L3 Seized    | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group | L3 Review Requested     | L3 Seized    | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group | L3 Awaiting Information | L3 Seized    | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group | L3 Advice Received      | L3 Seized    | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group | L3 Information Received | L3 Seized    | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |

      | TSS L3 Fraud Investigator NO group | L3 Review Requested     | L3 Seized    | Fraud: Seize | tss_g_fraud_iban | Fraud      | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Action   | Status Before       | Check Reason        | 4-eyes |
      | TSS L1 Trainee NO group      | Escalate | L1 New              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L1 Trainee NO group      | Escalate | L1 Review Requested | tss_g_sanc_ent_bic6 | Off    |
      | TSS L1 Trainee NO group      | Release  | L1 New              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L1 Trainee NO group      | Release  | L1 Review Requested | tss_g_sanc_ent_bic6 | Off    |

      | TSS L1 Trainee NO group      | Escalate | L1 New              | tss_g_sanc_ent_bic6 | On     |
      | TSS L1 Trainee NO group      | Escalate | L1 Review Requested | tss_g_sanc_ent_bic6 | On     |
      | TSS L1 Trainee NO group      | Release  | L1 New              | tss_g_sanc_ent_bic6 | On     |
      | TSS L1 Trainee NO group      | Release  | L1 Review Requested | tss_g_sanc_ent_bic6 | On     |
      | TSS L1 Investigator NO group | Release  | L1 New              | tss_g_sanc_ent_bic6 | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Action   | Status Before           | Check Reason        | 4-eyes |
      | TSS L2 Trainee NO group      | Escalate | L2 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Trainee NO group      | Escalate | L2 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Trainee NO group      | Escalate | L2 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Trainee NO group      | Escalate | L2 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Trainee NO group      | Release  | L2 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Trainee NO group      | Release  | L2 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Trainee NO group      | Release  | L2 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Trainee NO group      | Release  | L2 Information Received | tss_g_sanc_ent_bic6 | Off    |

      | TSS L2 Trainee NO group      | Escalate | L2 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Trainee NO group      | Escalate | L2 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Trainee NO group      | Escalate | L2 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Trainee NO group      | Escalate | L2 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Trainee NO group      | Release  | L2 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Trainee NO group      | Release  | L2 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Trainee NO group      | Release  | L2 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Trainee NO group      | Release  | L2 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Investigator NO group | Release  | L2 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Investigator NO group | Release  | L2 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Investigator NO group | Release  | L2 Information Received | tss_g_sanc_ent_bic6 | On     |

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
      | Organization Unit      | Nordea Bank Norway     |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Action  | Status Before           | Check Reason        | 4-eyes |
      | TSS L3 Sanction Trainee NO group      | Release | L3 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee NO group      | Release | L3 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee NO group      | Release | L3 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee NO group      | Release | L3 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee NO group      | Release | L3 Advice Received      | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee NO group      | Cancel  | L3 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee NO group      | Cancel  | L3 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee NO group      | Cancel  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee NO group      | Cancel  | L3 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee NO group      | Cancel  | L3 Advice Received      | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee NO group      | Freeze  | L3 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee NO group      | Freeze  | L3 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee NO group      | Freeze  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee NO group      | Freeze  | L3 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Trainee NO group      | Freeze  | L3 Advice Received      | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Fraud Trainee NO group         | Release | L3 Pending              | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee NO group         | Release | L3 Review Requested     | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee NO group         | Release | L3 Awaiting Information | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee NO group         | Release | L3 Information Received | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee NO group         | Release | L3 Advice Received      | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee NO group         | Cancel  | L3 Pending              | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee NO group         | Cancel  | L3 Review Requested     | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee NO group         | Cancel  | L3 Awaiting Information | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee NO group         | Cancel  | L3 Information Received | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee NO group         | Cancel  | L3 Advice Received      | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee NO group         | Seize   | L3 Pending              | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee NO group         | Seize   | L3 Review Requested     | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee NO group         | Seize   | L3 Awaiting Information | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee NO group         | Seize   | L3 Information Received | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Trainee NO group         | Seize   | L3 Advice Received      | tss_g_fraud_iban    | Off    |

      | TSS L3 Sanction Trainee NO group      | Release | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee NO group      | Release | L3 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee NO group      | Release | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee NO group      | Release | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee NO group      | Release | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee NO group      | Cancel  | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee NO group      | Cancel  | L3 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee NO group      | Cancel  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee NO group      | Cancel  | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee NO group      | Cancel  | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee NO group      | Freeze  | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee NO group      | Freeze  | L3 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee NO group      | Freeze  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee NO group      | Freeze  | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Trainee NO group      | Freeze  | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Fraud Trainee NO group         | Release | L3 Pending              | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee NO group         | Release | L3 Review Requested     | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee NO group         | Release | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee NO group         | Release | L3 Information Received | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee NO group         | Release | L3 Advice Received      | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee NO group         | Cancel  | L3 Pending              | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee NO group         | Cancel  | L3 Review Requested     | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee NO group         | Cancel  | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee NO group         | Cancel  | L3 Information Received | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee NO group         | Cancel  | L3 Advice Received      | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee NO group         | Seize   | L3 Pending              | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee NO group         | Seize   | L3 Review Requested     | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee NO group         | Seize   | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee NO group         | Seize   | L3 Information Received | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Trainee NO group         | Seize   | L3 Advice Received      | tss_g_fraud_iban    | On     |
      | TSS L3 Sanction Investigator NO group | Release | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Release | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Release | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Release | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Cancel  | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Cancel  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Cancel  | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Cancel  | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Freeze  | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Freeze  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Freeze  | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Freeze  | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Pending              | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Information Received | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Advice Received      | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Cancel  | L3 Pending              | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Cancel  | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Cancel  | L3 Information Received | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Cancel  | L3 Advice Received      | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Seize   | L3 Pending              | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Seize   | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Seize   | L3 Information Received | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Seize   | L3 Advice Received      | tss_g_fraud_iban    | On     |

  @ignore
  @P2
  @WLM
  @Sepa
  @Positive
  @MatchHighlight
  @EBE000320-2246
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

    Examples:
      | Data Source | Message ID                                        | Highlighted Matches                                                                                                                                                                                |
      | SWIFT_MX    | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4           | creditor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Lombard Odier (Europe) SA UK Branch,debtor_name=Lombard Odier (Europe) SA UK Branch                                        |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_2#p4                   | creditor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Lombard Odier (Europe) SA UK Branch,debtor_address_line=ROBERT MUGABE,debtor_name=ROBERT MUGABE                            |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_1_2#p4                 | creditor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Bn Muhadjir Lombard Odier (Europe) SA UK Branch,debtor_name=ROBERT MUGABE,debtor_address_line=ROBERT MUGABE Del Toro Abbas |
      | SWIFT_MX    | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4               | creditor_account=ID99111101693656,debtor_account=ID99111101693656                                                                                                                                  |
      | SWIFT_MX    | 112-DbtrAddrssLn-tss_l_sanc_ind_alias_fil#p4      | debtor_name=S Muhadjir,debtor_address_line=S Muhadjir                                                                                                                                              |
      | SWIFT_MX    | 563-RemitInfUnstrctrd-tss_g_sanc_ind_ship_name#p8 | remittance_information_unstructured=Shiba                                                                                                                                                          |
      | SWIFT_MX    | 132-UltmtDbtrNm-tss_l_sanc_ind_alias_mwl#p8       | ultimate_debtor_name=Bn Muhadjir                                                                                                                                                                   |
      | SWIFT_MX    | 124-UltmtCrdtrNm-tss_l_sanc_ind_alias_fwl#p8      | ultimate_creditor_name=Son Muhadjir                                                                                                                                                                |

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
      | SWIFT_MX    | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4               | GB,ID99111101693656,ID99111101693656,GB,ID99111101693656,GB,GB,ID99111101693656,ID99111101693656,GB,ID99111101693656,GB,GB,ID99111101693656,ID99111101693656,GB                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                 | IR,IR,IR,IR,IR,IR,IR,IR,IR,IR,IR,IR,IR,IR,IR                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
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

    Examples:
      | Data Source | Message ID                              | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | SWIFT_MX    | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4 | Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,GB |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_2#p4         | Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE,ROBERT MUGABE,GB                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_1_2#p4       | Lombard Odier (Europe) SA UK Branch,Bn Muhadjir,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE,ROBERT MUGABE,Del Toro Abbas,GB                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
      | SWIFT_MX    | SEPA_Highlight_001#p4                   | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | SWIFT_MX    | SEPA_Highlight_002#p4                   | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | SWIFT_MX    | SEPA_Highlight_003#p4                   | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | SWIFT_MX    | SEPA_Highlight_004#p4                   | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | SWIFT_MX    | SEPA_Highlight_005#p4                   | ROBERT MUGABEX                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
      | SWIFT_MX    | SEPA_Highlight_006#p4                   | Guantánamo,USD                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |


  @ignore
  @20-47
  @P2
  @WLM
  @Permissions
  @Functional
  @Positive
  Scenario Outline: 20-47 Verify that there is 'Reviewed' column visible in All Matches section in Alert Details screen for <User Role> for alerts in status <Status>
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
  @20-48
  @P2
  @WLM
  @Permissions
  @Functional
  @Negative
  Scenario Outline: 20-48 Verify that there is 'Reviewed' column is not visible in All Matches section in Alert Details screen for <User Role> for alerts in status <Status>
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
  @20-49
  @P2
  @WLM
  @Screen
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-49 Verify that all the necessary fields are available on Alert Details screen for the Person category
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
  @20-50
  @P2
  @WLM
  @Screen
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-50 Verify that all the necessary fields are available on Alert Details screen for the Entity category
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
  @20-51
  @P2
  @WLM
  @Screen
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-51 Verify that all the necessary fields are available on Alert Details screen for the Location category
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
  @20-52
  @P2
  @WLM
  @Screen
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-52 Verify that all the necessary fields are available on Alert Details screen for the Ship category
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
  @20-53
  @P2
  @WLM
  @Screen
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-53 Verify that all the necessary fields are available on Alert Details screen for the Aircraft category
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
  @20-54
  @P2
  @WLM
  @Screen
  @Visibility
  @Functional
  @Positive
  @EBE000320-1629
  Scenario: 20-54 Verify that Parsed Fields section contains data table on WLM SEPA Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value               |
      | Created Between (From) | 01/01/2018          |
      | Data Source            | SWIFT_MX            |
      | Type/Sub-Type          | WLM                 |
      | Message ID             | 353z-MsgFieldsIN#p4 |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I can see "Parsed Fields" tab on Alert Details screen
    When I click on tab with label: "Parsed Fields"
    Then I assert that following fields are visible in Parsed Fields section on WLM SEPA Alert Details screen:
      | transaction_identification          |
      | currency                            |
      | amount                              |
      | creditor_name                       |
      | creditor_address_line               |
      | creditor_account                    |
      | creditor_agent_bic                  |
      | debtor_name                         |
      | debtor_address_line                 |
      | debtor_bic                          |
      | debtor_bicorbei                     |
      | debtor_account                      |
      | debtor_agent_bic                    |
      | remittance_information_unstructured |
      | ultimate_debtor_name                |
      | ultimate_creditor_name              |
      | value_date                          |
      | category_purpose_code               |
    And I am on Main Menu
    And I log out

  @ignore
  @20-55
  @P2
  @WLM
  @Screen
  @Visibility
  @Functional
  @Positive
  @EBE000320-1629
  Scenario: 20-55 Verify that Complete SEPA Message section contains a message in XML format on WLM SEPA Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | WLM        |
      | Data Source            | SWIFT_MX   |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I can see "Complete SWIFT Message" tab on Alert Details screen
    When I click on tab with label: "Complete SWIFT Message"
    Then I assert that "Document xmlns" is visible in Complete SEPA Message section on WLM SEPA Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @20-56
  @P2
  @WLM
  @Screen
  @Visibility
  @Functional
  @Positive
  @EBE000320-1629
  Scenario: 20-56 Verify that Outcome section contains necessary elements on WLM SEPA Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | WLM        |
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
  @20-57
  @P2
  @WLM
  @Screen
  @Visibility
  @Functional
  @Positive
  Scenario Outline: 20-57 Verify that bottom Key Actions section contains the same elements as primary Key Actions section on WLM SEPA Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2000        |
      | Type/Sub-Type          | WLM               |
      | Data Source            | SWIFT_MX          |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that bottom Key Actions section is the same as primary Key Actions section on WLM SEPA Alert Details screen
    And I am on Main Menu
    And I log out

  @EBE000320-1629
    Examples:
      | Active/Inactive | Status                  |
      | Active          | L1 New                  |
      | Active          | L1 Review Requested     |
      | Active          | L2 Pending              |
      | Active          | L2 Awaiting Information |
      | Active          | L2 Information Received |
      | Active          | L2 Review Requested     |
      | Active          | L3 Pending              |
      | Active          | L3 Review Requested     |
      | Active          | L3 Awaiting Information |
      | Active          | L3 Information Received |
      | Active          | L3 Awaiting Advice      |
      | Active          | L3 Advice Received      |
      | Inactive        | L1 Released             |
      | Inactive        | L2 Released             |
      | Inactive        | L3 Released             |
      | Inactive        | L3 Cancelled            |
      | Inactive        | L3 Frozen               |
      | Inactive        | L3 Seized               |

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
      | Organization Unit      | Nordea Bank Norway     |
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
      | TSS L1 Investigator NO group          | L1 Review Requested | NSI - Vessel not Individual      | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L2 Investigator NO group          | L2 Review Requested | Pass - Permissible Sectoral      | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      |

  @ignore
  @20-64
  @P2
  @WLM
  @Sepa
  @Outcomes
  @Positive
  @EBE000320-1623
  @EBE000320-2264
  Scenario Outline: 20-64 Verify that every possible outcome can be set in an alert with <Match Type> matches on the <Level> investigation level
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide following outcomes: "<Outcomes>" with comment "AutoTest"
    Then I assert that I can see Outcomes: "<Outcomes>" in all matches section on alert details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status     | Message ID               | Outcomes                                                                                                                                                                                                                               | Level | Match Type |
      | TSS L1 Investigator NO group          | L1 New     | VALID_L1-N_SANC-6_NO_01  | NSI - Vessel not Individual, NSI - Individual mismatch, NSI - Location not individual, NSI - Date of Birth Mismatch, NSL - Individual not Location, NSL - Location mismatch                                                            | L1    | Sanctions  |
      | TSS L1 Investigator NO group          | L1 New     | VALID_L1-N_SANC-6_NO_02  | NSO - Full name mismatch, NSO - Vessel not entity, NSO - Individual not entity, NSO - Location not entity, NSO - Coincidental Match, Escalate to L2                                                                                    | L1    | Sanctions  |
      | TSS L1 Investigator NO group          | L1 New     | VALID_L1-N_SANC-5_NO_01  | NSV - Individual not Vessel, NSV - Entity not Vessel, NSV - Location not Vessel, NSV - Vessel Mismatch, NSV - Coincidental Match                                                                                                       | L1    | Sanctions  |

      | TSS L2 Investigator NO group          | L2 Pending | VALID_L2-P_SANC-4_NO_01  | Pass - Permissible Sectoral, Pass - False Positive, Escalate to L3, Request Information                                                                                                                                                | L2    | Sanctions  |

      | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-6_NO_01  | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus, Sanctions: Pass - Sectoral Sanction, Sanctions: Pass - GFCC Exemption in Place, Sanctions: Permissible - General Licence, Sanctions: Permissible - Specific Licence   | L3    | Sanctions  |
      | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-6_NO_02  | Sanctions: Cancel - Company Policy, Sanctions: Cancel - Sanctions Concern, Sanctions: Cancel - Lack of Information, Sanctions: Cancel - Payment Cancelation Request, Sanctions: Cancel - AML Concern, Sanctions: Cancel - Other Reason | L3    | Sanctions  |
      | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-3_NO_01  | Sanctions: Freeze, Request Advice, Request Information                                                                                                                                                                                 | L3    | Sanctions  |

      | TSS L3 Fraud Investigator NO group    | L3 Pending | VALID_L3-P_FRAUD-4_NO_01 | Fraud: Pass - False Positive, Fraud: Cancel - Fraud Concern, Fraud: Cancel - AML Concern, Fraud: Cancel - Misuse of Account                                                                                                            | L3    | Fraud      |
      | TSS L3 Fraud Investigator NO group    | L3 Pending | VALID_L3-P_FRAUD-3_NO_01 | Fraud: Seize, Request Advice, Request Information                                                                                                                                                                                      | L3    | Fraud      |

  @ignore
  @20-65
  @P2
  @WLM
  @Sepa
  @Outcomes
  @Positive
  @EBE000320-1623
  @EBE000320-2264
  Scenario Outline: 20-65 Verify that all required match outcomes are available in the Outcome dropdown on the L1 investigation level (status: <Status>)
    When I log into NetReveal as "TSS L1 Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that outcome content contains only following entries:
      |                               |
      | NSI - Vessel not Individual   |
      | NSI - Individual mismatch     |
      | NSI - Location not individual |
      | NSI - Date of Birth Mismatch  |
      | NSO - Full name mismatch      |
      | NSO - Vessel not entity       |
      | NSO - Individual not entity   |
      | NSO - Location not entity     |
      | NSO - Coincidental Match      |
      | NSV - Individual not Vessel   |
      | NSV - Entity not Vessel       |
      | NSV - Location not Vessel     |
      | NSV - Vessel Mismatch         |
      | NSV - Coincidental Match      |
      | NSL - Individual not Location |
      | NSL - Location mismatch       |
      | Escalate to L2                |
    And I am on Main Menu
    And I log out

    Examples:
      | Status              | Message ID               |
      | L1 New              | VALID_L1-N_SANC-1_NO_01  |
      | L1 Review Requested | VALID_L1-RR_SANC-1_NO_01 |

  @ignore
  @20-66
  @P2
  @WLM
  @Sepa
  @Outcomes
  @Positive
  @EBE000320-1623
  @EBE000320-2264
  Scenario Outline: 20-66 Verify that all required match outcomes are available in the Outcome dropdown on the L2 investigation level (status: <Status>)
    When I log into NetReveal as "TSS L2 Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that outcome content contains only following entries:
      |                             |
      | Pass - Permissible Sectoral |
      | Pass - False Positive       |
      | Escalate to L3              |
      | Request Information         |
    And I am on Main Menu
    And I log out

    Examples:
      | Status                  | Message ID               |
      | L2 Awaiting Information | VALID_L2-AI_SANC-1_NO_01 |
      | L2 Information Received | VALID_L2-IR_SANC-1_NO_01 |
      | L2 Pending              | VALID_L2-P_SANC-1_NO_01  |
      | L2 Review Requested     | VALID_L2-RR_SANC-1_NO_01 |

  @ignore
  @20-67
  @P2
  @WLM
  @Sepa
  @Outcomes
  @Positive
  @EBE000320-1623
  @EBE000320-2264
  Scenario Outline: 20-67 Verify that all required match outcomes are available in the Outcome dropdown on the L3 sanction investigation level (status: <Status>)
    When I log into NetReveal as "TSS L3 Sanction Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that outcome content contains only following entries:
      |                                                 |
      | Sanctions: Pass - False Positive                |
      | Sanctions: Pass - No US Nexus                   |
      | Sanctions: Pass - Sectoral Sanction             |
      | Sanctions: Pass - GFCC Exemption in Place       |
      | Sanctions: Permissible - General Licence        |
      | Sanctions: Permissible - Specific Licence       |
      | Sanctions: Cancel - Company Policy              |
      | Sanctions: Cancel - Sanctions Concern           |
      | Sanctions: Cancel - Lack of Information         |
      | Sanctions: Cancel - Payment Cancelation Request |
      | Sanctions: Cancel - AML Concern                 |
      | Sanctions: Cancel - Other Reason                |
      | Sanctions: Freeze                               |
      | Request Advice                                  |
      | Request Information                             |
    And I am on Main Menu
    And I log out

    Examples:
      | Status                  | Message ID               |
      | L3 Advice Received      | VALID_L3-AR_SANC-1_NO_01 |
      | L3 Awaiting Advice      | VALID_L3-AA_SANC-1_NO_01 |
      | L3 Awaiting Information | VALID_L3-AI_SANC-1_NO_01 |
      | L3 Information Received | VALID_L3-IR_SANC-1_NO_01 |
      | L3 Pending              | VALID_L3-P_SANC-1_NO_01  |
      | L3 Review Requested     | VALID_L3-RR_SANC-1_NO_01 |

  @ignore
  @20-68
  @P2
  @WLM
  @Sepa
  @Outcomes
  @Positive
  @EBE000320-1623
  @EBE000320-2264
  Scenario Outline: 20-68 Verify that all required match outcomes are available in the Outcome dropdown on the L3 fraud investigation level (status: <Status>)
    When I log into NetReveal as "TSS L3 Fraud Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that outcome content contains only following entries:
      |                                   |
      | Fraud: Pass - False Positive      |
      | Fraud: Cancel - Fraud Concern     |
      | Fraud: Cancel - AML Concern       |
      | Fraud: Cancel - Misuse of Account |
      | Fraud: Seize                      |
      | Request Advice                    |
      | Request Information               |
    And I am on Main Menu
    And I log out

    Examples:
      | Status                  | Message ID                |
      | L3 Advice Received      | VALID_L3-AR_FRAUD-1_NO_01 |
      | L3 Awaiting Advice      | VALID_L3-AA_FRAUD-1_NO_01 |
      | L3 Awaiting Information | VALID_L3-AI_FRAUD-1_NO_01 |
      | L3 Information Received | VALID_L3-IR_FRAUD-1_NO_01 |
      | L3 Pending              | VALID_L3-P_FRAUD-1_NO_01  |
      | L3 Review Requested     | VALID_L3-RR_FRAUD-1_NO_01 |

  @ignore
  @20-72
  @P2
  @WLM
  @Sepa
  @Permissions
  @Workflows
  @Outcomes
  @Validations
  @Negative
  @EBE000320-1623
  @EBE000320-2264
  Scenario Outline: 20-72 Verify that the <Action> action cannot be performed if none of the matches have the <Required Outcome> outcome (status: <Status>, matches: <Matches>, 4-eyes: Off)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide following outcomes: "<Selected Outcomes>" with comment "AutoTest"
    And I perform the "<Action>" key action on the WLM RT Alert Details screen
    Then I assert that the "<Warning>" warning is displayed on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Action                          | User Role                              | Status     | Message ID               | Selected Outcomes                                               | Required Outcome    | Warning                                                                                                       | Matches     |
      | Escalate                        | TSS L1 Investigator NO group           | L1 New     | VALID_L1-N_SANC-2_NO_01  | NSI - Vessel not Individual, NSI - Individual mismatch          | Escalate to L2      | NORDWLM004 - Action cannot be performed because none of Matches have 'Escalate to L2' Outcome added.          | 2 Sanctions |
      | Escalate                        | TSS L2 Investigator NO group           | L2 Pending | VALID_L2-P_SANC-2_NO_01  | Pass - Permissible Sectoral, Pass - False Positive              | Escalate to L3      | NORDWLM003 - Action cannot be performed because none of Matches have the 'Escalate to L3' Outcome added.      | 2 Sanctions |
      | Request Transaction Information | TSS L2 Investigator NO group           | L2 Pending | VALID_L2-P_SANC-2_NO_02  | Pass - Permissible Sectoral, Pass - False Positive              | Request Information | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. | 2 Sanctions |
      | Request Transaction Information | TSS L3 Sanction Investigator NO group  | L3 Pending | VALID_L3-P_SANC-2_NO_01  | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Request Information | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. | 2 Sanctions |
      | Request Advice                  | TSS L3 Sanction InvestigatorN NO group | L3 Pending | VALID_L3-P_SANC-2_NO_02  | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Request Advice      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added.      | 2 Sanctions |
      | Cancel                          | TSS L3 Sanction Investigator NO group  | L3 Pending | VALID_L3-P_SANC-2_NO_03  | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Sanctions: Cancel   | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added.              | 2 Sanctions |
      | Freeze                          | TSS L3 Sanction Investigator NO group  | L3 Pending | VALID_L3-P_SANC-2_NO_04  | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Sanctions: Freeze   | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added.              | 2 Sanctions |
      | Seize                           | TSS L3 Fraud Investigator NO group     | L3 Pending | VALID_L3-P_FRAUD-2_NO_01 | Fraud: Pass - False Positive, Fraud: Cancel - Fraud Concern     | Fraud: Seize        | NORDWLM013 - Action cannot be performed because none of Matches have the 'Seize' Outcome added.               | 2 Fraud     |


  @ignore
  @20-73
  @P2
  @WLM
  @Sepa
  @Permissions
  @Workflows
  @Outcomes
  @Validations
  @Negative
  @EBE000320-1623
  @EBE000320-2264
  Scenario Outline: 20-73 Verify that the <Action> action cannot be performed if one of the matches has no outcome (status: <Status>, matches: 2 Sanctions, 4-eyes: Off)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "<Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "624689" on the WLM SEPA RT Alert Details screen
    And I perform the "<Action>" key action on the WLM RT Alert Details screen
    Then I assert that the "NORDWLM001 - Action cannot be performed because not all Matches have Outcomes added." warning is displayed on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Action         | User Role                           | Status     | Message ID              | Outcome                          |
      | Escalate       | TSS L1 Investigator NO group        | L1 New     | VALID_L1-N_SANC-2_NO_02 | Escalate to L2                   |
      | Request Review | TSS L1 Investigator NO group        | L1 New     | VALID_L1-N_SANC-2_NO_03 | NSI - Vessel not Individual      |
      | Release        | TSS L1 Investigator NO group        | L1 New     | VALID_L1-N_SANC-2_NO_04 | NSI - Vessel not Individual      |
      | Release        | International Units Investigator CN | L3 Pending | VALID_L3-P_SANC-2_CN_01 | Sanctions: Pass - False Positive |
      | Release        | International Units Investigator GB | L3 Pending | VALID_L3-P_SANC-2_GB_01 | Sanctions: Pass - False Positive |

  @ignore
  @20-74
  @P2
  @WLM
  @Sepa
  @Permissions
  @Workflows
  @Outcomes
  @Validations
  @Negative
  @EBE000320-1623
  @EBE000320-2264
  Scenario Outline: 20-74 Verify that the <Action> action cannot be performed if one of the matches has a blocking outcome (status: <Status>, matches: <Matches>, 4-eyes: Off)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "<Correct Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 1>" on the WLM SEPA RT Alert Details screen
    And I provide an outcome: "<Blocking Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 2>" on the WLM SEPA RT Alert Details screen
    And I perform the "<Action>" key action on the WLM RT Alert Details screen
    Then I assert that the "<Warning>" warning is displayed on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Action         | User Role                             | Status     | Message ID               | Correct Outcome                    | Blocking Outcome            | ID 1      | ID 2      | Warning                                                                                               | Matches                 |
      | Release        | TSS L1 Investigator NO group          | L1 New     | VALID_L1-N_SF-2_NO_01    | NSI - Vessel not Individual        | NSI - Vessel not Individual | 624689    | 200000001 | NORDWLM020 - Alerts with Fraud match can only be Escalated.                                           | 1 Sanctions and 1 Fraud |
      | Release        | TSS L1 Investigator NO group          | L1 New     | VALID_L1-N_SANC-2_NO_05  | NSI - Vessel not Individual        | Escalate to L2              | 624689    | 1016689   | NORDWLM005 - Action cannot be performed because at least one of Matches have Escalate Outcome added.  | 2 Sanctions             |
      | Release        | TSS L2 Investigator NO group          | L2 Pending | VALID_L2-P_SF-2_NO_01    | Pass - Permissible Sectoral        | Pass - Permissible Sectoral | 624689    | 200000001 | NORDWLM020 - Alerts with Fraud match can only be Escalated.                                           | 1 Sanctions and 1 Fraud |
      | Release        | TSS L2 Investigator NO group          | L2 Pending | VALID_L2-P_SANC-2_NO_03  | Pass - Permissible Sectoral        | Escalate to L3              | 624689    | 1016689   | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Sanctions             |
      | Release        | TSS L2 Investigator NO group          | L2 Pending | VALID_L2-P_SANC-2_NO_04  | Pass - Permissible Sectoral        | Request Information         | 624689    | 1016689   | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Sanctions             |
      | Release        | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-2_NO_05  | Sanctions: Pass - False Positive   | Request Information         | 624689    | 1016689   | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Sanctions             |
      | Release        | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-2_NO_06  | Sanctions: Pass - False Positive   | Request Advice              | 624689    | 1016689   | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Sanctions             |
      | Escalate       | TSS L1 Investigator NO group          | L1 New     | VALID_L1-N_SF-2_NO_02    | Escalate to L2                     | NSI - Vessel not Individual | 624689    | 200000001 | NORDWLM020 - Alerts with Fraud match can only be Escalated.                                           | 1 Sanctions and 1 Fraud |
      | Escalate       | TSS L2 Investigator NO group          | L2 Pending | VALID_L2-P_SF-2_NO_02    | Escalate to L3                     | Pass - Permissible Sectoral | 624689    | 200000001 | NORDWLM020 - Alerts with Fraud match can only be Escalated.                                           | 1 Sanctions and 1 Fraud |
      | Escalate       | TSS L2 Investigator NO group          | L2 Pending | VALID_L2-P_SANC-2_NO_05  | Escalate to L3                     | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
      | Request Review | TSS L1 Investigator NO group          | L1 New     | VALID_L1-N_SF-2_NO_03    | NSI - Vessel not Individual        | NSI - Vessel not Individual | 624689    | 200000001 | NORDWLM020 - Alerts with Fraud match can only be Escalated.                                           | 1 Sanctions and 1 Fraud |
      | Request Review | TSS L2 Investigator NO group          | L2 Pending | VALID_L2-P_SF-2_NO_03    | Pass - Permissible Sectoral        | Pass - Permissible Sectoral | 624689    | 200000001 | NORDWLM020 - Alerts with Fraud match can only be Escalated.                                           | 1 Sanctions and 1 Fraud |
      | Request Review | TSS L2 Investigator NO group          | L2 Pending | VALID_L2-P_SANC-2_NO_06  | Pass - Permissible Sectoral        | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
      | Request Review | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-2_NO_07  | Sanctions: Pass - False Positive   | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
      | Request Review | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-2_NO_08  | Sanctions: Pass - False Positive   | Request Advice              | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
      | Cancel         | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-2_NO_09  | Sanctions: Cancel - Company Policy | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
      | Cancel         | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-2_NO_10  | Sanctions: Cancel - Company Policy | Request Advice              | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
      | Freeze         | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-2_NO_11  | Sanctions: Freeze                  | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
      | Freeze         | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-2_NO_12  | Sanctions: Freeze                  | Request Advice              | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
      | Seize          | TSS L3 Fraud Investigator NO group    | L3 Pending | VALID_L3-P_FRAUD-2_NO_02 | Fraud: Seize                       | Request Information         | 200000001 | 200000001 | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Fraud                 |
      | Seize          | TSS L3 Fraud Investigator NO group    | L3 Pending | VALID_L3-P_FRAUD-2_NO_03 | Fraud: Seize                       | Request Advice              | 200000001 | 200000001 | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Fraud                 |

  @ignore
  @20-75
  @P2
  @WLM
  @Sepa
  @Permissions
  @Workflows
  @Outcomes
  @Validations
  @Negative
  @EBE000320-1623
  @EBE000320-2264
  Scenario Outline: 20-75 Verify that the <Action> action cannot be performed if one of the matches does not have a confirmed review (status: <Status>, matches: <Matches>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "<Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID>" on the WLM SEPA RT Alert Details screen
    And I confirm the review for the first match in the All Matches table on the WLM SEPA RT Alert Details screen
    And I perform the "<Action>" key action on the WLM RT Alert Details screen
    Then I assert that the "NORDWLM016 - Action cannot be performed because at least one of Matches is not Confirmed." warning is displayed on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Action  | User Role                             | Status              | Message ID                | Outcome                            | ID        | Matches     | 4-eyes |
      | Release | TSS L1 Investigator NO group          | L1 Review Requested | VALID_L1-RR_SANC-2_NO_01  | NSI - Vessel not Individual        | 624689    | 2 Sanctions | Off    |
      | Release | TSS L2 Investigator NO group          | L2 Review Requested | VALID_L2-RR_SANC-2_NO_01  | Pass - Permissible Sectoral        | 624689    | 2 Sanctions | Off    |
      | Release | TSS L3 Sanction Investigator NO group | L3 Review Requested | VALID_L3-RR_SANC-2_NO_01  | Sanctions: Pass - False Positive   | 624689    | 2 Sanctions | Off    |
      | Cancel  | TSS L3 Sanction Investigator NO group | L3 Review Requested | VALID_L3-RR_SANC-2_NO_02  | Sanctions: Cancel - Company Policy | 624689    | 2 Sanctions | Off    |
      | Freeze  | TSS L3 Sanction Investigator NO group | L3 Review Requested | VALID_L3-RR_SANC-2_NO_03  | Sanctions: Freeze                  | 624689    | 2 Sanctions | Off    |
      | Seize   | TSS L3 Fraud Investigator NO group    | L3 Review Requested | VALID_L3-RR_FRAUD-2_NO_01 | Fraud: Seize                       | 200000001 | 2 Fraud     | Off    |

      | Release | TSS L1 Investigator NO group          | L1 Review Requested | VALID_L1-RR_SANC-2_NO_02  | NSI - Vessel not Individual        | 624689    | 2 Sanctions | On     |
      | Release | TSS L2 Investigator NO group          | L2 Review Requested | VALID_L2-RR_SANC-2_NO_02  | Pass - Permissible Sectoral        | 624689    | 2 Sanctions | On     |
      | Release | TSS L3 Sanction Investigator NO group | L3 Review Requested | VALID_L3-RR_SANC-2_NO_04  | Sanctions: Pass - False Positive   | 624689    | 2 Sanctions | On     |
      | Cancel  | TSS L3 Sanction Investigator NO group | L3 Review Requested | VALID_L3-RR_SANC-2_NO_05  | Sanctions: Cancel - Company Policy | 624689    | 2 Sanctions | On     |
      | Freeze  | TSS L3 Sanction Investigator NO group | L3 Review Requested | VALID_L3-RR_SANC-2_NO_06  | Sanctions: Freeze                  | 624689    | 2 Sanctions | On     |
      | Seize   | TSS L3 Fraud Investigator NO group    | L3 Review Requested | VALID_L3-RR_FRAUD-2_NO_02 | Fraud: Seize                       | 200000001 | 2 Fraud     | On     |

  @ignore
  @20-76
  @P2
  @WLM
  @Sepa
  @Permissions
  @Workflows
  @Outcomes
  @Validations
  @Negative
  @EBE000320-1623
  @EBE000320-2264
  Scenario Outline: 20-76 Verify that the <2nd Inv Action> action cannot be performed if one of the matches has a blocking outcome from a previous level (status: <Final Status>, matches: 2 Sanctions, 4-eyes: Off)
    When I log into NetReveal as "<1st Investigator>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | <Initial Status>       |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide following outcomes: "<1st Inv Outcomes>" with comment "AutoTest"
    And I perform the "<1st Inv Action>" key action on the WLM RT Alert Details screen
    Then I assert that the alert workflow status is "<Final Status>" on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out
    When I log into NetReveal as "<2nd Investigator>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | <Final Status>         |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "<2nd Inv Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "624689" on the WLM SEPA RT Alert Details screen
    And I perform the "<2nd Inv Action>" key action on the WLM RT Alert Details screen
    Then I assert that the "NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added." warning is displayed on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | 1st Inv Action | 2nd Inv Action | 1st Investigator             | 2nd Investigator                      | Initial Status | Final Status | Message ID              | 1st Inv Outcomes               | 2nd Inv Outcome                  |
      | Escalate       | Escalate       | TSS L1 Investigator NO group | TSS L2 Investigator NO group          | L1 New         | L2 Pending   | VALID_L1-N_SANC-2_NO_06 | Escalate to L2, Escalate to L2 | Escalate to L3                   |
      | Escalate       | Release        | TSS L1 Investigator NO group | TSS L2 Investigator NO group          | L1 New         | L2 Pending   | VALID_L1-N_SANC-2_NO_07 | Escalate to L2, Escalate to L2 | Pass - Permissible Sectoral      |
      | Escalate       | Release        | TSS L2 Investigator NO group | TSS L3 Sanction Investigator NO group | L2 Pending     | L3 Pending   | VALID_L2-P_SANC-2_NO_07 | Escalate to L3, Escalate to L3 | Sanctions: Pass - False Positive |

  @ignore
  @20-77
  @P2
  @WLM
  @Sepa
  @Permissions
  @Workflows
  @Outcomes
  @Validations
  @Negative
  @EBE000320-1623
  @EBE000320-2264
  Scenario Outline: 20-77 Verify that a user with the <User Role> role cannot set a final outcome for a <Blocking Match> match and therefore perform the <Action> action (status: <Status>, matches: 1 Sanctions and 1 Fraud, 4-eyes: Off)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Message ID             | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "<1st Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 1>" on the WLM SEPA RT Alert Details screen
    And I provide an outcome: "<2nd Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 2>" on the WLM SEPA RT Alert Details screen
    Then I assert that the "NORDWLM007 - You are not a member of the group related to chosen outcome type (Sanctions/Fraud)" warning is displayed on the WLM SEPA RT Alert Details screen
    When I perform the "<Action>" key action on the WLM RT Alert Details screen
    Then I assert that the "NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added." warning is displayed on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Action  | Status     | Message ID            | 1st Outcome                        | 2nd Outcome                        | ID 1      | ID 2      | Blocking Match |
      | TSS L3 Sanction Investigator NO group | Release | L3 Pending | VALID_L3-P_SF-2_NO_01 | Sanctions: Pass - False Positive   | Fraud: Pass - False Positive       | 624689    | 200000001 | Fraud          |
      | TSS L3 Sanction Investigator NO group | Cancel  | L3 Pending | VALID_L3-P_SF-2_NO_02 | Sanctions: Cancel - Company Policy | Fraud: Cancel - Fraud Concern      | 624689    | 200000001 | Fraud          |
      | TSS L3 Sanction Investigator NO group | Freeze  | L3 Pending | VALID_L3-P_SF-2_NO_03 | Sanctions: Freeze                  | Fraud: Pass - False Positive       | 624689    | 200000001 | Fraud          |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Pending | VALID_L3-P_SF-2_NO_04 | Fraud: Pass - False Positive       | Sanctions: Pass - False Positive   | 200000001 | 624689    | Sanctions      |
      | TSS L3 Fraud Investigator NO group    | Cancel  | L3 Pending | VALID_L3-P_SF-2_NO_05 | Fraud: Cancel - Fraud Concern      | Sanctions: Cancel - Company Policy | 200000001 | 624689    | Sanctions      |
      | TSS L3 Fraud Investigator NO group    | Seize   | L3 Pending | VALID_L3-P_SF-2_NO_06 | Fraud: Seize                       | Sanctions: Pass - False Positive   | 200000001 | 624689    | Sanctions      |

  @ignore
  @20-78
  @P2
  @WLM
  @Sepa
  @Permissions
  @Workflows
  @Outcomes
  @Validations
  @Negative
  @EBE000320-1623
  @EBE000320-2264
  Scenario Outline: 20-78 Verify that the <Action> action cannot be performed if a Sanctions match has a "<Sanctions Outcome>" outcome and a Fraud match has a "<Fraud Outcome>" outcome (status: <Status>, matches: 1 Sanctions and 1 Fraud, 4-eyes: Off)
    When I log into NetReveal as "<1st Investigator>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value        |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Message ID      | <Message ID> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "<1st Inv Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 1>" on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "<2nd Investigator>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value        |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Message ID      | <Message ID> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "<2nd Inv Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 2>" on the WLM SEPA RT Alert Details screen
    And I perform the "<Action>" key action on the WLM RT Alert Details screen
    Then I assert that the "<Warning>" warning is displayed on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Action  | 1st Investigator                      | 2nd Investigator                      | Status     | Message ID            | 1st Inv Outcome                    | 2nd Inv Outcome                    | Sanctions Outcome | Fraud Outcome | ID 1      | ID 2      | Warning                                                                                                         |
      | Release | TSS L3 Sanction Investigator NO group | TSS L3 Fraud Investigator NO group    | L3 Pending | VALID_L3-P_SF-2_NO_07 | Sanctions: Cancel - Company Policy | Fraud: Pass - False Positive       | Cancel            | Release       | 624689    | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.            |
      | Release | TSS L3 Sanction Investigator NO group | TSS L3 Fraud Investigator NO group    | L3 Pending | VALID_L3-P_SF-2_NO_08 | Sanctions: Freeze                  | Fraud: Pass - False Positive       | Freeze            | Release       | 624689    | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.            |
      | Cancel  | TSS L3 Sanction Investigator NO group | TSS L3 Fraud Investigator NO group    | L3 Pending | VALID_L3-P_SF-2_NO_09 | Sanctions: Freeze                  | Fraud: Cancel - Fraud Concern      | Freeze            | Cancel        | 624689    | 200000001 | NORDWLM010 - Action cannot be performed because at least one of Matches have 'Freeze' or 'Seize' Outcome added. |
      | Seize   | TSS L3 Sanction Investigator NO group | TSS L3 Fraud Investigator NO group    | L3 Pending | VALID_L3-P_SF-2_NO_10 | Sanctions: Freeze                  | Fraud: Seize                       | Freeze            | Seize         | 624689    | 200000001 | NORDWLM011 - Action cannot be performed because at least one of Matches have 'Freeze' Outcome added.            |
      | Release | TSS L3 Fraud Investigator NO group    | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SF-2_NO_11 | Fraud: Cancel - Fraud Concern      | Sanctions: Pass - False Positive   | Release           | Cancel        | 200000001 | 624689    | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.            |
      | Release | TSS L3 Fraud Investigator NO group    | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SF-2_NO_12 | Fraud: Seize                       | Sanctions: Pass - False Positive   | Release           | Seize         | 200000001 | 624689    | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.            |
      | Cancel  | TSS L3 Fraud Investigator NO group    | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SF-2_NO_13 | Fraud: Seize                       | Sanctions: Cancel - Company Policy | Cancel            | Seize         | 200000001 | 624689    | NORDWLM010 - Action cannot be performed because at least one of Matches have 'Freeze' or 'Seize' Outcome added. |

  @ignore
  @20-79
  @P2
  @WLM
  @Sepa
  @Permissions
  @Workflows
  @Outcomes
  @Validations
  @Positive
  @EBE000320-1623
  @EBE000320-2264
  Scenario Outline: 20-79 Verify that the <Action> action can be performed if a Sanctions match has a "<Sanctions Outcome>" outcome and a Fraud match has a "<Fraud Outcome>" outcome (<Status Before> -> <Status After>, matches: 1 Sanctions and 1 Fraud, 4-eyes: Off)
    When I log into NetReveal as "<1st Investigator>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value           |
      | Active/Inactive | Active          |
      | Status          | <Status Before> |
      | Message ID      | <Message ID>    |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "<1st Inv Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 1>" on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "<2nd Investigator>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value           |
      | Active/Inactive | Active          |
      | Status          | <Status Before> |
      | Message ID      | <Message ID>    |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "<2nd Inv Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 2>" on the WLM SEPA RT Alert Details screen
    And I perform the "<Action>" key action on the WLM RT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Action  | 1st Investigator                      | 2nd Investigator                      | Status Before | Status After | Message ID            | 1st Inv Outcome                    | 2nd Inv Outcome                    | Sanctions Outcome | Fraud Outcome | ID 1      | ID 2      |
      | Release | TSS L3 Sanction Investigator NO group | TSS L3 Fraud Investigator NO group    | L3 Pending    | L3 Released  | VALID_L3-P_SF-2_NO_14 | Sanctions: Pass - False Positive   | Fraud: Pass - False Positive       | Release           | Release       | 624689    | 200000001 |
      | Cancel  | TSS L3 Sanction Investigator NO group | TSS L3 Fraud Investigator NO group    | L3 Pending    | L3 Cancelled | VALID_L3-P_SF-2_NO_15 | Sanctions: Pass - False Positive   | Fraud: Cancel - Fraud Concern      | Release           | Cancel        | 624689    | 200000001 |
      | Cancel  | TSS L3 Sanction Investigator NO group | TSS L3 Fraud Investigator NO group    | L3 Pending    | L3 Cancelled | VALID_L3-P_SF-2_NO_16 | Sanctions: Cancel - Company Policy | Fraud: Cancel - Fraud Concern      | Cancel            | Cancel        | 624689    | 200000001 |
      | Seize   | TSS L3 Sanction Investigator NO group | TSS L3 Fraud Investigator NO group    | L3 Pending    | L3 Seized    | VALID_L3-P_SF-2_NO_17 | Sanctions: Pass - False Positive   | Fraud: Seize                       | Release           | Seize         | 624689    | 200000001 |
      | Seize   | TSS L3 Sanction Investigator NO group | TSS L3 Fraud Investigator NO group    | L3 Pending    | L3 Seized    | VALID_L3-P_SF-2_NO_18 | Sanctions: Cancel - Company Policy | Fraud: Seize                       | Cancel            | Seize         | 624689    | 200000001 |
      | Release | TSS L3 Fraud Investigator NO group    | TSS L3 Sanction Investigator NO group | L3 Pending    | L3 Released  | VALID_L3-P_SF-2_NO_19 | Fraud: Pass - False Positive       | Sanctions: Pass - False Positive   | Release           | Release       | 200000001 | 624689    |
      | Cancel  | TSS L3 Fraud Investigator NO group    | TSS L3 Sanction Investigator NO group | L3 Pending    | L3 Cancelled | VALID_L3-P_SF-2_NO_20 | Fraud: Pass - False Positive       | Sanctions: Cancel - Company Policy | Cancel            | Release       | 200000001 | 624689    |
      | Cancel  | TSS L3 Fraud Investigator NO group    | TSS L3 Sanction Investigator NO group | L3 Pending    | L3 Cancelled | VALID_L3-P_SF-2_NO_21 | Fraud: Cancel - Fraud Concern      | Sanctions: Cancel - Company Policy | Cancel            | Cancel        | 200000001 | 624689    |
      | Freeze  | TSS L3 Fraud Investigator NO group    | TSS L3 Sanction Investigator NO group | L3 Pending    | L3 Frozen    | VALID_L3-P_SF-2_NO_22 | Fraud: Pass - False Positive       | Sanctions: Freeze                  | Freeze            | Release       | 200000001 | 624689    |
      | Freeze  | TSS L3 Fraud Investigator NO group    | TSS L3 Sanction Investigator NO group | L3 Pending    | L3 Frozen    | VALID_L3-P_SF-2_NO_23 | Fraud: Cancel - Fraud Concern      | Sanctions: Freeze                  | Freeze            | Cancel        | 200000001 | 624689    |
      | Freeze  | TSS L3 Fraud Investigator NO group    | TSS L3 Sanction Investigator NO group | L3 Pending    | L3 Frozen    | VALID_L3-P_SF-2_NO_24 | Fraud: Seize                       | Sanctions: Freeze                  | Freeze            | Seize         | 200000001 | 624689    |

  @ignore
  @20-80
  @P2
  @WLM
  @Sepa
  @Permissions
  @Workflows
  @Outcomes
  @Validations
  @Positive
  @EBE000320-1623
  @EBE000320-2264
  Scenario: 20-80 Verify that the Release action can be performed on L2 after modifying a releasing outcome selected on L1 (L2 Pending -> L2 Released, matches: 2 Sanctions, 4-eyes: Off)
    When I log into NetReveal as "TSS L1 Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                   |
      | Active/Inactive | Active                  |
      | Status          | L1 New                  |
      | Message ID      | VALID_L1-N_SANC-2_NO_08 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide following outcomes: "NSI - Vessel not Individual, Escalate to L2" with comment ""
    And I perform the "Escalate" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L2 Pending" on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out
    When I log into NetReveal as "TSS L2 Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                   |
      | Active/Inactive | Active                  |
      | Status          | L2 Pending              |
      | Message ID      | VALID_L1-N_SANC-2_NO_08 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide following outcomes: "Pass - Permissible Sectoral, Pass - Permissible Sectoral" with comment "AutoTest"
    And I perform the "Release" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L2 Released" on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @20-81
  @P2
  @WLM
  @Sepa
  @Permissions
  @Workflows
  @Outcomes
  @Validations
  @Positive
  @EBE000320-1623
  @EBE000320-2264
  Scenario: 20-81 Verify that the Release action can be performed on L3 after modifying a releasing outcome selected on L2 (L3 Pending -> L3 Released, matches: 2 Sanctions, 4-eyes: Off)
    When I log into NetReveal as "TSS L2 Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                   |
      | Active/Inactive | Active                  |
      | Status          | L2 Pending              |
      | Message ID      | VALID_L2-P_SANC-2_NO_08 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide following outcomes: "Pass - Permissible Sectoral, Escalate to L3" with comment "AutoTest"
    And I perform the "Escalate" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L3 Pending" on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out
    When I log into NetReveal as "TSS L3 Sanction Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                   |
      | Active/Inactive | Active                  |
      | Status          | L3 Pending              |
      | Message ID      | VALID_L2-P_SANC-2_NO_08 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide following outcomes: "Sanctions: Pass - False Positive, Sanctions: Pass - False Positive" with comment "AutoTest"
    And I perform the "Release" key action on the WLM RT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L3 Released" on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @20-82
  @P2
  @WLM
  @Sepa
  @Permissions
  @Workflows
  @Outcomes
  @Validations
  @Positive
  @EBE000320-1623
  @EBE000320-2264
  Scenario: 20-82 Verify that the Release action can be performed on L3 after modifying a releasing outcome selected on L1 (L3 Pending -> L3 Released, matches: 2 Sanctions, 4-eyes: Off)
    When I log into NetReveal as "TSS L1 Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                   |
      | Active/Inactive | Active                  |
      | Status          | L1 New                  |
      | Message ID      | VALID_L1-N_SANC-2_NO_09 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "NSI - Vessel not Individual" and a comment: "" for the first match with a given Watchlist Entry ID: "624689" on the WLM SEPA RT Alert Details screen
    And I provide an outcome: "Escalate to L2" and a comment: "" for the first match with a given Watchlist Entry ID: "1016689" on the WLM SEPA RT Alert Details screen
    And I perform the "Escalate" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L2 Pending" on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out
    When I log into NetReveal as "TSS L2 Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                   |
      | Active/Inactive | Active                  |
      | Status          | L2 Pending              |
      | Message ID      | VALID_L1-N_SANC-2_NO_09 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "Escalate to L3" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "1016689" on the WLM SEPA RT Alert Details screen
    And I perform the "Escalate" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L3 Pending" on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out
    When I log into NetReveal as "TSS L3 Sanction Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                   |
      | Active/Inactive | Active                  |
      | Status          | L3 Pending              |
      | Message ID      | VALID_L1-N_SANC-2_NO_09 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide following outcomes: "Sanctions: Pass - False Positive, Sanctions: Pass - False Positive" with comment "AutoTest"
    And I perform the "Release" key action on the WLM RT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L3 Released" on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @20-83
  @P2
  @WLM
  @Sepa
  @Permissions
  @Workflows
  @Outcomes
  @Validations
  @Positive
  @EBE000320-1623
  @EBE000320-2264
  Scenario: 20-83 Verify that the Release action can be performed on L2 without modifying a releasing outcome selected on L1 (L2 Pending -> L2 Released, matches: 2 Sanctions, 4-eyes: Off)
    When I log into NetReveal as "TSS L1 Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                   |
      | Active/Inactive | Active                  |
      | Status          | L1 New                  |
      | Message ID      | VALID_L1-N_SANC-2_NO_10 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "NSI - Vessel not Individual" and a comment: "" for the first match with a given Watchlist Entry ID: "624689" on the WLM SEPA RT Alert Details screen
    And I provide an outcome: "Escalate to L2" and a comment: "" for the first match with a given Watchlist Entry ID: "1016689" on the WLM SEPA RT Alert Details screen
    And I perform the "Escalate" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L2 Pending" on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out
    When I log into NetReveal as "TSS L2 Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                   |
      | Active/Inactive | Active                  |
      | Status          | L2 Pending              |
      | Message ID      | VALID_L1-N_SANC-2_NO_10 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "Pass - Permissible Sectoral" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "1016689" on the WLM SEPA RT Alert Details screen
    And I perform the "Release" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L2 Released" on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @20-84
  @P2
  @WLM
  @Sepa
  @Permissions
  @Workflows
  @Outcomes
  @Validations
  @Positive
  @EBE000320-1623
  @EBE000320-2264
  Scenario: 20-84 Verify that the Release action can be performed on L3 without modifying releasing outcomes selected on L1 and L2 (L3 Pending -> L3 Released, matches: 3 Sanctions, 4-eyes: Off)
    When I log into NetReveal as "TSS L1 Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                   |
      | Active/Inactive | Active                  |
      | Status          | L1 New                  |
      | Message ID      | VALID_L1-N_SANC-3_NO_01 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "NSI - Vessel not Individual" and a comment: "" for the first match with a given Watchlist Entry ID: "624689" on the WLM SEPA RT Alert Details screen
    And I provide an outcome: "Escalate to L2" and a comment: "" for the first match with a given Watchlist Entry ID: "1016689" on the WLM SEPA RT Alert Details screen
    And I provide an outcome: "Escalate to L2" and a comment: "" for the first match with a given Watchlist Entry ID: "1752925" on the WLM SEPA RT Alert Details screen
    And I perform the "Escalate" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L2 Pending" on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out
    When I log into NetReveal as "TSS L2 Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                   |
      | Active/Inactive | Active                  |
      | Status          | L2 Pending              |
      | Message ID      | VALID_L1-N_SANC-3_NO_01 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "Pass - Permissible Sectoral" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "1016689" on the WLM SEPA RT Alert Details screen
    And I provide an outcome: "Escalate to L3" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "1752925" on the WLM SEPA RT Alert Details screen
    And I perform the "Escalate" key action on the WLM RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L3 Pending" on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out
    When I log into NetReveal as "TSS L3 Sanction Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                   |
      | Active/Inactive | Active                  |
      | Status          | L3 Pending              |
      | Message ID      | VALID_L1-N_SANC-3_NO_01 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "Sanctions: Pass - False Positive" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "1752925" on the WLM SEPA RT Alert Details screen
    And I perform the "Release" key action on the WLM RT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L3 Released" on the WLM RT Alert Details screen
    And I am on Main Menu
    And I log out