#mvn clean verify -Dtags="@20" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

# You can use AlertStatusUpdater.feature to generate alerts in required status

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
    @Sanity
    @Sanity20-6
    Examples:
      | User Role        | Active/Inactive | Status Before | Action              | Status After      |
      | AML Investigator | Active          | New           | Close as Suspicious | Closed Suspicious |

    @EBE000320-1036
    Examples:
      | User Role        | Active/Inactive | Status Before         | Action                  | Status After          |
      | AML Investigator | Active          | Linked                | Unlink                  | Triage                |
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
      | User Role | Active/Inactive | Status Before | Action           | Status After |
      | Group CRO | Active          | Triage        | Escalate         | Escalated    |
      | Group CRO | Active          | Escalated     | Revert to Triage | Triage       |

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
      | User Role | Status    | Field       | NewValue |
      | Group CRO | Triage    | Description | Test01   |
      | Group CRO | Escalated | Description | Test01   |
      | Group CRO | Linked    | Description | Test01   |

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

    @EBE000320-3737
    Examples:
      | User Role                       | Active/Inactive | Status                | Type/Sub-Type |
      | AML Read-Only Nordea Bank group | Active          | New                   | AML           |
      | AML Read-Only Nordea Bank group | Active          | Triage                | AML           |
      | AML Read-Only Nordea Bank group | Active          | Escalated             | AML           |
      | AML Read-Only Nordea Bank group | Active          | Linked                | AML           |
      | AML Read-Only Nordea Bank group | Inactive        | Closed Suspicious     | AML           |
      | AML Read-Only Nordea Bank group | Inactive        | Closed Non Suspicious | AML           |
      | AML Read-Only Nordea Bank group | Inactive        | Linked Closed         | AML           |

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
  Scenario Outline: 20-12 Verify that logged user with <User 1 Role> role can assign an alert to another user (<Status Before> -> <Status After>, Assigned)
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
    Then I assert that I see "Assign" button in Key Actions section on Alert Details screen
    When I go to EIM: screen by clicking on "Assign" button on Alert Details screen
    And I add comment in Action Comment Section and click Save button
    And I search for "<User 2 Name>" Name in Find User section on EIM Search User screen
    And I select "<User 2 Name>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that I see that "<User 2 Name>" is displayed in Assigned To field on Alert Details screen
    And I assert that I see alert in status "<Status After>" on Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-623
    Examples:
      | User 1 Role                 | User 2 Name    | Status Before    | Type                   | Alert Source | Status After |
      | WLM Real-Time L1 Supervisor | admin lastname | New              | Filtering Transactions | Real Time    | New          |
      | WLM Real-Time L1 Supervisor | admin lastname | Review Requested | Filtering Transactions | Real Time    | New          |
    @EBE000320-1217
    @EBE000320-1036
    Examples:
      | User 1 Role      | User 2 Name    | Status Before | Type | Alert Source | Status After |
      | AML Investigator | admin lastname | New           | AML  | SM           | Triage       |
      | AML Investigator | admin lastname | Triage        | AML  | SM           | Triage       |
      | AML Investigator | admin lastname | Escalated     | AML  | SM           | Escalated    |

      | AML Supervisor   | admin lastname | New           | AML  | SM           | Triage       |
      | AML Supervisor   | admin lastname | Triage        | AML  | SM           | Triage       |
      | AML Supervisor   | admin lastname | Escalated     | AML  | SM           | Escalated    |
    @EBE000320-1036
    @EBE000320-1922
    Examples:
      | User 1 Role | User 2 Name    | Status Before | Type | Alert Source | Status After |
      | Group CRO   | admin lastname | New           | AML  |              | Triage       |
      | Group CRO   | admin lastname | Triage        | AML  |              | Triage       |
      | Group CRO   | admin lastname | Escalated     | AML  |              | Escalated    |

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
      | User Role | Active/Inactive | Type/Sub-Type | Source | Status                | Button                  |
      | Group CRO | Active          | AML           |        | New                   | Close as Suspicious     |
      | Group CRO | Active          | AML           |        | New                   | Close as Non Suspicious |
      | Group CRO | Active          | AML           |        | New                   | Link to Existing Case   |
      | Group CRO | Active          | AML           |        | New                   | Link to Current Case    |
      | Group CRO | Active          | AML           |        | New                   | Link to New Case        |
      | Group CRO | Active          | AML           |        | Triage                | Close as Suspicious     |
      | Group CRO | Active          | AML           |        | Triage                | Close as Non Suspicious |
      | Group CRO | Active          | AML           |        | Triage                | Link to Existing Case   |
      | Group CRO | Active          | AML           |        | Triage                | Link to Current Case    |
      | Group CRO | Active          | AML           |        | Triage                | Link to New Case        |
      | Group CRO | Active          | AML           |        | Escalated             | Close as Suspicious     |
      | Group CRO | Active          | AML           |        | Escalated             | Close as Non Suspicious |
      | Group CRO | Active          | AML           |        | Escalated             | Link to Existing Case   |
      | Group CRO | Active          | AML           |        | Escalated             | Link to Current Case    |
      | Group CRO | Active          | AML           |        | Escalated             | Link to New Case        |
      | Group CRO | Active          | AML           |        | Linked                | Unlink                  |
      | Group CRO | Inactive        | AML           |        | Closed Suspicious     | Re-open                 |
      | Group CRO | Inactive        | AML           |        | Closed Non Suspicious | Re-open                 |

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
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | <Alert Source>         |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Data Source            | <Data Source>          |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to Notes tab on Alert Details screen
    Then I assert that I can see the Add Note icon on Alert Details screen
    When I click on Add a note to alert icon, populate text field with "Test" value on Add Note pop-up and save changes on Alert Details screen
    Then I assert that a record "Test" is added in the Notes tab on Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-623
    Examples:
      | User Role                                     | Alert Source | Status |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Real Time    | New    |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Real Time    | New    |
      | WLM Real-Time L1 Investigator 4-eyes Required | Real Time    | New    |

    @CPL
    @EBE000320-4680
    @Sanity
    @Sanity20-15
    Examples:
      | User Role     | Alert Source  | Status | Data Source |
      | Cpl Requestor | Real Time     |        | SWIFT       |

    @CPL
    @EBE000320-4680
    Examples:
      | User Role     | Alert Source  | Status | Data Source |
      | Cpl Requestor | Real Time     |        | SWIFT_MX    |
      | Cpl Requestor | Batch         |        | SWIFT       |
      | Cpl Requestor | Batch         |        | SWIFT_MX    |
      | Cpl Requestor | Single Lookup |        | SWIFT       |
      | Cpl Requestor | Single Lookup |        | SWIFT_MX    |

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
    @P3
    @Visibility
    @Negative
    @Functional
  Scenario Outline: 20-20 Verify that logged user with <User> role cannot edit details of <Active/Inactive> Manual AML alert in <Status> status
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

      | Group CRO             | Inactive        | Linked Closed               |
      | Group CRO             | Inactive        | Closed Suspicious           |
      | Group CRO             | Inactive        | Closed Non Suspicious       |
      | Group CRO             | Inactive        | Closed by Risk Event Triage |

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

    @EBE000320-3737
    Examples:
      | User                            | Active/Inactive | Status |
      | AML Read-Only Nordea Bank group | Active          | Triage |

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
  @BasePlat
  @Screens
  @OrganizationUnit
  @Positive
  @Functional
  @P3
  @EBE000320-1520
  @EBE000320-3899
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
    And I open first alert from search results list on All Alerts screen
    Then I assert that the following values are present in the Organization Unit dropdown on the Manual Alert Details screen:
      | Nordea Bank Denmark                |
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank FCIIA                  |
      | Nordea Bank FCIIA - Employee       |
      | Nordea Bank Finland                |
      | Nordea Bank Finland - Employee     |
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
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - Employee      |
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
      | Group CRO        | qa_group_cro        |
      | AML Read-Only    | qa_aml_read_only    |
    @EBE000320-1036
    @EBE000320-1934
    Examples:
      | User Role             | User Name                |
      | AML Quality Assurance | QA_aml_quality_assurance |

  @ignore
    @20-26
    @P3
    @AML
    @WLM
    @BasePlat
    @Permissions
    @Functional
    @Positive
  Scenario Outline: 20-26 Verify that the "<User>" user can access the <Type/Sub-Type> <Alert Source> Alert Details screen from the All Alerts screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Alert Source           | <Alert Source>  |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "<Screen ID>"
    And I am on Main Menu
    And I log out

    @EBE000320-1036
    Examples:
      | User             | Type/Sub-Type             | Alert Source | Screen ID                     |
      | AML Investigator | AML - Suspicious Activity | SM           | AMLNORD__iAlertDetails_SM_v45 |
      | AML Supervisor   | AML - Suspicious Activity | SM           | AMLNORD__iAlertDetails_SM_v45 |
      | Group CRO        | AML - Suspicious Activity | SM           | AMLNORD__iAlertDetails_SM_v45 |

    @EBE000320-1036
    @EBE000320-1933
    Examples:
      | User          | Type/Sub-Type             | Alert Source | Screen ID                     |
      | AML Read-Only | AML - Suspicious Activity | SM           | AMLNORD__iAlertDetails_SM_v45 |

    @EBE000320-1036
    @EBE000320-1934
    Examples:
      | User                  | Type/Sub-Type             | Alert Source | Screen ID                     |
      | AML Quality Assurance | AML - Suspicious Activity | SM           | AMLNORD__iAlertDetails_SM_v45 |

    @EBE000320-3430
    Examples:
      | User                         | Type/Sub-Type          | Alert Source | Screen ID               |
      | FACP Admin and Support group | Filtering Transactions | Real Time    | NORDWLM__RTAlertDetails |

    @EBE000320-3737
    Examples:
      | User                            | Type/Sub-Type | Alert Source | Screen ID                     |
      | AML Read-Only Nordea Bank group | AML           | SM           | AMLNORD__iAlertDetails_SM_v45 |
      | AML Read-Only Nordea Bank group | AML           | MANUAL       | AML__iAlertDetails_Manual_v32 |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
    And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action   | From Status     | To Status      | Reason   |
      | Escalate | <Status Before> | <Status After> | Escalate |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Status Before       | Status After | Org Unit           | Outcome        | Check Reason        | Match Type | 4-eyes |
#      | TSS L1 Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L1 Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_fraud_iban    | Fraud      | On     |
#      | TSS L1 Investigator NO group | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6 | Sanctions  | On     |

    @Sanity
    @Sanity20-27
    Examples:
      | User Role                    | Status Before | Status After | Org Unit           | Outcome        | Check Reason        | Match Type | 4-eyes |
      | TSS L1 Investigator NO group | L1 New        | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L1 Investigator NO group | L1 New        | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L1 Investigator NO group | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

    @EBE000320-2521Regression
    Examples:
      | ID | User Role                    | Status Before | Status After | Org Unit            | Outcome        | Check Reason           |
#      | 07 | TSS L1 Investigator DK group | L1 New        | L2 Pending   | Nordea Bank Denmark | Escalate to L2 | tss_g_sanc_ind_name_fl |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                    | Status Before       | Status After | Org Unit           | Outcome        | Check Reason        | Match Type | 4-eyes |
      | TSS L1 Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L1 Investigator NO group | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
    And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action   | From Status     | To Status      | Reason   |
      | Escalate | <Status Before> | <Status After> | Escalate |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Status Before           | Org Unit           | Status After | Outcome        | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator NO group | L2 Pending              | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Pending              | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L2 Investigator NO group | L2 Review Requested     | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Awaiting Information | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Information Received | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

#      | TSS L2 Investigator NO group | L2 Pending              | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L2 Investigator NO group | L2 Pending              | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_fraud_iban    | Fraud      | On     |
#      | TSS L2 Investigator NO group | L2 Review Requested     | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L2 Investigator NO group | L2 Awaiting Information | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L2 Investigator NO group | L2 Information Received | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | On     |

    @EBE000320-2521Regression
    Examples:
      | User Role                    | Status Before | Status After | Org Unit           | Outcome        | Check Reason         |
#      | TSS L2 Investigator NO group | L2 Pending    | L3 Pending   | Nordea Bank Norway | Escalate to L3 | tss_g_sanc_ship_name |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                    | Status Before           | Org Unit           | Status After | Outcome        | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator NO group | L2 Pending              | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Review Requested     | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Awaiting Information | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Information Received | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action         | From Status     | To Status      | Reason         |
      | Request Review | <Status Before> | <Status After> | Request Review |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                       | Status Before | Status After        | Org Unit           | Outcome                     | Check Reason        | Match Type | 4-eyes |
      | TSS L1 Investigator NO group RR | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L1 Trainee NO group RR      | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L1 Investigator NO group RR | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L1 Trainee NO group RR      | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | On     |

    @EBE000320-2521Regression
    Examples:
      | User Role               | Status Before | Status After        | Org Unit            | Outcome  | Check Reason           |
      | TSS L1 Trainee DK Group | L1 New        | L1 Review Requested | Nordea Bank Denmark | Escalate | tss_g_sanc_ind_name_fl |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                       | Status Before | Status After        | Org Unit           | Outcome                     | Check Reason        | Match Type | 4-eyes |
      | TSS L1 Investigator NO group RR | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L1 Trainee NO group RR      | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

    @temp_SEPA_EBE000320-5239_ON
    Examples:
      | User Role                       | Status Before | Status After        | Org Unit           | Outcome                     | Check Reason        | Match Type | 4-eyes |
      | TSS L1 Investigator NO group RR | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L1 Trainee NO group RR      | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | On     |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action         | From Status     | To Status      | Reason         |
      | Request Review | <Status Before> | <Status After> | Request Review |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                       | Status Before           | Status After        | Org Unit           | Outcome                     | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator NO group RR | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group RR | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group RR | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group RR      | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group RR      | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group RR      | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L2 Investigator NO group RR | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator NO group RR | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator NO group RR | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee NO group RR      | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee NO group RR      | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee NO group RR      | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |

    @EBE000320-2521Regression
    Examples:
      | User Role                  | Status Before | Status After        | Org Unit           | Outcome | Check Reason         |
      | TSS L2 Trainee NO group RR | L2 Pending    | L2 Review Requested | Nordea Bank Norway | Pass    | tss_g_sanc_ship_name |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                       | Status Before           | Status After        | Org Unit           | Outcome                     | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator NO group RR | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group RR | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group RR | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group RR      | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group RR      | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group RR      | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

    @temp_SEPA_EBE000320-5239_ON
    Examples:
      | User Role                       | Status Before           | Status After        | Org Unit           | Outcome                     | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator NO group RR | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator NO group RR | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator NO group RR | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee NO group RR      | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee NO group RR      | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee NO group RR      | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are not displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action         | From Status     | To Status      | Reason         |
      | Request Review | <Status Before> | <Status After> | Request Review |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                                | Status Before           | Status After        | Org Unit           | Outcome                          | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group RR | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group RR | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group RR | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group RR | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group RR    | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group RR    | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group RR    | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group RR    | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Trainee NO group RR      | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group RR      | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group RR      | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group RR      | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee NO group RR         | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group RR         | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group RR         | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group RR         | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator NO group RR | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group RR | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group RR | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group RR | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group RR    | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group RR    | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group RR    | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group RR    | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Trainee NO group RR      | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee NO group RR      | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee NO group RR      | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Trainee NO group RR      | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Trainee NO group RR         | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee NO group RR         | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee NO group RR         | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Trainee NO group RR         | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |

    @EBE000320-2521
    Examples:
      | User Role                                 | Status Before | Status After        | Org Unit           | Outcome | Check Reason           |
      | international units investigator gb group | L3 Pending    | L3 Review Requested | Nordea Bank London | Pass    | tss_g_sanc_ind_name_fl |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                                | Status Before           | Status After        | Org Unit           | Outcome                          | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group RR | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group RR | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group RR | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group RR | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group RR    | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group RR    | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group RR    | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group RR    | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Trainee NO group RR      | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group RR      | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group RR      | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group RR      | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee NO group RR         | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group RR         | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group RR         | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group RR         | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action  | From Status     | To Status      | Reason  |
      | Release | <Status Before> | <Status After> | Release |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Status Before       | Status After | Org Unit           | Outcome                     | Check Reason        | Match Type | 4-eyes |
      | TSS L1 Investigator NO group | L1 New              | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L1 Investigator NO group | L1 Review Requested | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

#      | TSS L1 Investigator NO group | L1 Review Requested | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | On     |

    @EBE000320-2521Regression
    Examples:
      | User Role                    | Status Before | Status After | Org Unit            | Outcome                     | Check Reason           |
#      | TSS L1 Investigator DK group | L1 New        | L1 Released  | Nordea Bank Denmark | NSI - Vessel not Individual | tss_g_sanc_ind_name_fl |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                    | Status Before       | Status After | Org Unit           | Outcome                     | Check Reason        | Match Type | 4-eyes |
      | TSS L1 Investigator NO group | L1 New              | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L1 Investigator NO group | L1 Review Requested | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action  | From Status     | To Status      | Reason  |
      | Release | <Status Before> | <Status After> | Release |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Status Before           | Status After | Org Unit           | Outcome                     | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator NO group | L2 Pending              | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Review Requested     | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Awaiting Information | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Information Received | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

#      | TSS L2 Investigator NO group | L2 Review Requested     | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | On     |

    @EBE000320-2521Regression
    Examples:
      | User Role                    | Status Before | Status After | Org Unit           | Outcome | Check Reason         |
#      | TSS L2 Investigator NO group | L2 Pending    | L2 Released  | Nordea Bank Norway | Pass    | tss_g_sanc_ship_name |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                    | Status Before           | Status After | Org Unit           | Outcome                     | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator NO group | L2 Pending              | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Review Requested     | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Awaiting Information | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Information Received | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are not displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action  | From Status     | To Status      | Reason  |
      | Release | <Status Before> | <Status After> | Release |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status Before           | Status After | Org Unit           | Outcome                          | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |

#      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | On     |

    @EBE000320-2521
    Examples:
      | User Role                                 | Status Before | Status After | Org Unit             | Outcome | Check Reason        |
#      | international units investigator cn group | L3 Pending    | L3 Released  | Nordea Bank Shanghai | Pass    | tss_g_sanc_ent_bic6 |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                             | Status Before           | Status After | Org Unit           | Outcome                          | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud      | Off    |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and select the Stay on this alert and Don't Send Email options on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action                          | From Status     | To Status      | Reason                           |
      | Request Transaction Information | <Status Before> | <Status After> | Transaction Information Required |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Status Before           | Status After            | Outcome             | Org Unit           | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator NO group | L2 Pending              | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Review Requested     | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Information Received | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
#      | TSS L2 Trainee NO group      | L2 Pending              | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
#      | TSS L2 Trainee NO group      | L2 Review Requested     | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
#      | TSS L2 Trainee NO group      | L2 Information Received | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

#      | TSS L2 Investigator NO group | L2 Pending              | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L2 Investigator NO group | L2 Review Requested     | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L2 Investigator NO group | L2 Information Received | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L2 Trainee NO group      | L2 Pending              | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L2 Trainee NO group      | L2 Review Requested     | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L2 Trainee NO group      | L2 Information Received | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | On     |

    @EBE000320-2521Regression
    Examples:
      | User Role               | Status Before | Status After            | Org Unit           | Outcome             | Check Reason         |
#      | TSS L2 Trainee NO group | L2 Pending    | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ship_name |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                    | Status Before           | Status After            | Outcome             | Org Unit           | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator NO group | L2 Pending              | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Review Requested     | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group | L2 Information Received | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group      | L2 Pending              | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group      | L2 Review Requested     | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group      | L2 Information Received | L2 Awaiting Information | Request Information | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |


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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are not displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    And I assert that following options are displayed on the EIM Action Comment screen
      | Send Email       |
      | Don't Send Email |
    When I add a comment and select the Don't Send Email option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action                          | From Status     | To Status      | Reason                           |
      | Request Transaction Information | <Status Before> | <Status After> | Transaction Information Required |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status Before           | Status After            | Org Unit           | Outcome             | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |

#      | TSS L3 Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
#      | TSS L3 Sanction Trainee NO group      | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
#      | TSS L3 Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
#      | TSS L3 Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
#      | TSS L3 Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
#      | TSS L3 Fraud Trainee NO group         | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
#      | TSS L3 Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
#      | TSS L3 Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |

#      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | On     |
#      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | On     |
#      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | On     |
#      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | On     |
#      | TSS L3 Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L3 Sanction Trainee NO group      | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L3 Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L3 Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#      | TSS L3 Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | On     |
#      | TSS L3 Fraud Trainee NO group         | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | On     |
#      | TSS L3 Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | On     |
#      | TSS L3 Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | On     |

    @EBE000320-2521
    @EBE000320-2521Regression
    Examples:
      | User Role                             | Status Before | Status After            | Org Unit            | Outcome             | Check Reason           |
#      | TSS L3 Sanction Investigator DK group | L3 Pending    | L3 Awaiting Information | Nordea Bank Denmark | Request Information | tss_g_sanc_ind_name_fl |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                             | Status Before           | Status After            | Org Unit           | Outcome             | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | Fraud      | Off    |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I perform the "Info Received" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action        | From Status     | To Status      | Reason        |
      | Info Received | <Status Before> | <Status After> | Info Received |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                    | Status Before           | Status After            | Org Unit           | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator NO group | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group      | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

      | TSS L2 Investigator NO group | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Trainee NO group      | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | On     |

    @EBE000320-2521Regression
    Examples:
      | User Role               | Status Before           | Status After            | Check Reason         | Org Unit           |
      | TSS L2 Trainee NO group | L2 Awaiting Information | L2 Information Received | tss_g_sanc_ship_name | Nordea Bank Norway |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                    | Status Before           | Status After            | Org Unit           | Check Reason        | Match Type | 4-eyes |
      | TSS L2 Investigator NO group | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Trainee NO group      | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I perform the "Info Received" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are not displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action        | From Status     | To Status      | Reason        |
      | Info Received | <Status Before> | <Status After> | Info Received |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status Before           | Status After            | Org Unit           | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | Fraud      | On     |
      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | Fraud      | On     |

    @EBE000320-2521
    @EBE000320-2521Regression
    Examples:
      | User Role                                 | Status Before           | Status After            | Check Reason           | Org Unit           |
      | international units investigator gb group | L3 Awaiting Information | L3 Information Received | tss_g_sanc_ind_name_fl | Nordea Bank London |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                             | Status Before           | Status After            | Org Unit           | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | Fraud      | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | Fraud      | Off    |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are not displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and select the Don't Send Email option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action         | From Status     | To Status      | Reason          |
      | Request Advice | <Status Before> | <Status After> | Advice Required |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status Before           | Status After       | Outcome        | Check Reason        | Org Unit           | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |

      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

#      | TSS L3 Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
#      | TSS L3 Sanction Trainee NO group      | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
#      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
#      | TSS L3 Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
#      | TSS L3 Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
#      | TSS L3 Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
#      | TSS L3 Fraud Trainee NO group         | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
#      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
#      | TSS L3 Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
#      | TSS L3 Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
#
#      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#      | TSS L3 Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#      | TSS L3 Sanction Trainee NO group      | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#      | TSS L3 Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#      | TSS L3 Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#      | TSS L3 Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#      | TSS L3 Fraud Trainee NO group         | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#      | TSS L3 Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#      | TSS L3 Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |

    @EBE000320-2521
    Examples:
      | User Role                                 | Status Before | Status After       | Outcome        | Check Reason        | Org Unit             |
#      | international units investigator cn group | L3 Pending    | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Shanghai |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                             | Status Before           | Status After       | Outcome        | Check Reason        | Org Unit           | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |

      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

      | TSS L3 Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Review Requested     | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Advice | Request Advice | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I perform the "Advice Received" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are not displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action          | From Status     | To Status      | Reason          |
      | Advice Received | <Status Before> | <Status After> | Advice Received |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status Before      | Status After       | Check Reason        | Org Unit           | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

      | TSS L3 Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |

    @EBE000320-2521
    Examples:
      | User Role                                 | Status Before      | Status After       | Check Reason           | Org Unit           |
      | international units investigator gb group | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ind_name_fl | Nordea Bank London |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                             | Status Before      | Status After       | Check Reason        | Org Unit           | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Sanction Trainee NO group      | L3 Awaiting Advice | L3 Advice Received | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Fraud Trainee NO group         | L3 Awaiting Advice | L3 Advice Received | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are not displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action | From Status     | To Status      | Reason |
      | Cancel | <Status Before> | <Status After> | Cancel |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status Before           | Status After | Outcome                            | Check Reason        | Org Unit           | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

#      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |

    @EBE000320-2521
    Examples:
      | User Role                                 | Status Before | Status After | Outcome | Check Reason     | Org Unit             |
#      | international units investigator cn group | L3 Pending    | L3 Cancelled | Cancel  | tss_g_fraud_iban | Nordea Bank Shanghai |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                             | Status Before           | Status After | Outcome                            | Check Reason        | Org Unit           | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Cancelled | Sanctions: Cancel - Company Policy | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested     | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Cancelled | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
    And I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are not displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action | From Status     | To Status      | Reason |
      | Freeze | <Status Before> | <Status After> | Freeze |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                             | Status Before           | Status After | Outcome           | Check Reason        | Org Unit           | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |

#      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |

    @EBE000320-2521
    Examples:
      | User Role                                 | Status Before | Status After | Outcome           | Check Reason           | Org Unit           |
#      | international units investigator gb group | L3 Pending    | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ind_name_fl | Nordea Bank London |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                             | Status Before           | Status After | Outcome           | Check Reason        | Org Unit           | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested     | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Frozen    | Sanctions: Freeze | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |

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
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
    And I perform the "Seize" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are not displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action | From Status     | To Status      | Reason |
      | Seize  | <Status Before> | <Status After> | Seize  |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                          | Status Before           | Status After | Org Unit           | Outcome      | Check Reason     | Match Type | 4-eyes |
      | TSS L3 Fraud Investigator NO group | L3 Pending              | L3 Seized    | Nordea Bank Norway | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group | L3 Review Requested     | L3 Seized    | Nordea Bank Norway | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group | L3 Awaiting Information | L3 Seized    | Nordea Bank Norway | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group | L3 Advice Received      | L3 Seized    | Nordea Bank Norway | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group | L3 Information Received | L3 Seized    | Nordea Bank Norway | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |

#      | TSS L3 Fraud Investigator NO group | L3 Review Requested     | L3 Seized    | Nordea Bank Norway | Fraud: Seize | tss_g_fraud_iban | Fraud      | On     |

    @EBE000320-2521
    Examples:
      | User Role                                 | Status Before | Status After | Outcome      | Org Unit             | Check Reason     |
#      | international units investigator cn group | L3 Pending    | L3 Seized    | Fraud: Seize | Nordea Bank Shanghai | tss_g_fraud_iban |

    @temp_SEPA_EBE000320-5239
    Examples:
      | User Role                          | Status Before           | Status After | Org Unit           | Outcome      | Check Reason     | Match Type | 4-eyes |
      | TSS L3 Fraud Investigator NO group | L3 Pending              | L3 Seized    | Nordea Bank Norway | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group | L3 Review Requested     | L3 Seized    | Nordea Bank Norway | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group | L3 Awaiting Information | L3 Seized    | Nordea Bank Norway | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group | L3 Advice Received      | L3 Seized    | Nordea Bank Norway | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |
      | TSS L3 Fraud Investigator NO group | L3 Information Received | L3 Seized    | Nordea Bank Norway | Fraud: Seize | tss_g_fraud_iban | Fraud      | Off    |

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
    Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM SEPA RT Alert Details screen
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
    Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM SEPA RT Alert Details screen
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
    Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-1823
    @EBE000320-1619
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
    @20-47
  Scenario Outline: Verify that match is highlighted in parsed fields section on Alert Details SEPA RT screen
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
      | Message ID             | %<Message ID>          |
    And I sort results by "Age in Days" "ascending" on All Alerts screen
    And I open the first alert from the search results list on All Alerts screen
    Then I assert that I see following highlighted matches in parsed fields section on Alert Details SEPA screen:
      | <Highlighted Matches> |
    And I am on Main Menu
    And I log out

    @EBE000320-4032
    @EBE000320-4032_RT
    Examples:
      | Data Source | Message ID          | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2548#01#1 | charges_information_party_bic_iso2=KP,remittance_invoicee_bicorbei_iso2=KP,header_instructing_agent_bic_iso2=KP,ultimate_debtor_bicorbei_iso2=KP,header_instructed_agent_bic_iso2=KP,debtor_bicorbei_iso2=KP,creditor_bicorbei_iso2=KP,ultimate_creditor_bicorbei_iso2=KP,remittance_invoicer_bicorbei_iso2=KP,instructing_agent_bic_iso2=KP,instructed_agent_bic_iso2=KP |

    @EBE000320-2246
    @EBE000320-2577
    @EBE000320-3530Regression
    @EBE000320-3061Regression
    @EBE000320-3009Regression
    @EBE000320-2995Regression
    Examples:
      | Data Source | Message ID                                        | Highlighted Matches                                                                                                                                                                                |
      | SWIFT_MX    | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4           | creditor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Lombard Odier (Europe) SA UK Branch,debtor_name=Lombard Odier (Europe) SA UK Branch                                        |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_2#p4                   | creditor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Lombard Odier (Europe) SA UK Branch,debtor_address_line=ROBERT MUGABE,debtor_name=ROBERT MUGABE                            |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_1_2#p4                 | creditor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Bn Muhadjir Lombard Odier (Europe) SA UK Branch,debtor_name=ROBERT MUGABE,debtor_address_line=ROBERT MUGABE Del Toro Abbas |
      | SWIFT_MX    | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4               | creditor_account=AE991111000307846,debtor_account=AE991111000307846                                                                                                                                |
      | SWIFT_MX    | 112-DbtrAddrssLn-tss_l_sanc_ind_alias_fil#p4      | debtor_name=S Muhadjir,debtor_address_line=S Muhadjir                                                                                                                                              |
      | SWIFT_MX    | 563-RemitInfUnstrctrd-tss_g_sanc_ind_ship_name#p8 | remittance_information_unstructured=Shiba                                                                                                                                                          |
      | SWIFT_MX    | 132-UltmtDbtrNm-tss_l_sanc_ind_alias_mwl#p8       | ultimate_debtor_name=Bn Muhadjir                                                                                                                                                                   |
      | SWIFT_MX    | 124-UltmtCrdtrNm-tss_l_sanc_ind_alias_fwl#p8      | ultimate_creditor_name=Son Muhadjir                                                                                                                                                                |
      | SWIFT_MX    | SEPA_Highlight_009#p4                             | creditor_name=Republic of Iraq Al Iraq,debtor_name=Republic of Iraq Al Iraq,ultimate_debtor_name=Republic of Iraq Al Iraq,ultimate_creditor_name=Republic of Iraq Al Iraq                          |
      | SWIFT_MX    | SEPA_Highlight_010#p4                             | creditor_name=Al Watan Al Masraf Al Zirae,debtor_name=Al Watan Al Masraf Al Zirae,ultimate_debtor_name=Al Watan Al Masraf Al Zirae,ultimate_creditor_name=Al Watan Al Masraf Al Zirae              |
      | SWIFT_MX    | SEPA_Highlight_011#p4                             | remittance_information_unstructured=620005000                                                                                                                                                      |

    @EBE000320-2801
    @EBE000320-3530Regression
    @EBE000320-3061Regression
    @EBE000320-3009Regression
    @EBE000320-2995Regression
    Examples:
      | Data Source | Message ID                        | Highlighted Matches                                                                                                                                                                                |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_2#p4   | creditor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Lombard Odier (Europe) SA UK Branch,debtor_address_line=ROBERT MUGABE,debtor_name=ROBERT MUGABE                            |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_1_2#p4 | creditor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Bn Muhadjir Lombard Odier (Europe) SA UK Branch,debtor_name=ROBERT MUGABE,debtor_address_line=ROBERT MUGABE Del Toro Abbas |

    @EBE000320-3061
    @EBE000320-2246
    @EBE000320-2577
    Examples:
      | Data Source | Message ID            | Highlighted Matches                                                                                                                                                                                                                                                                                                   |
      | SWIFT_MX    | SEPA_Highlight_007#p4 | creditor_name=Bank Insinger de Beaufort NV (UK Branch),debtor_name=Bank Insinger de Beaufort NV (UK Branch),ultimate_debtor_name=Bank Insinger de Beaufort NV (UK Branch),ultimate_creditor_name=Bank Insinger de Beaufort NV (UK Branch)                                                                             |
      | SWIFT_MX    | SEPA_Highlight_008#p4 | creditor_name=International Union of Public Associations 'Great Don Army',debtor_name=International Union of Public Associations 'Great Don Army',ultimate_debtor_name=International Union of Public Associations 'Great Don Army',ultimate_creditor_name=International Union of Public Associations 'Great Don Army' |


    @EBE000320-3061
    @EBE000320-2246
    @EBE000320-2577
    @EBE000320-4032
    @EBE000320-4032_RT
    Examples:
      | Data Source | Message ID                               | Highlighted Matches                                         |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_local#005 | remittance_information_unstructured=91917739900001          |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_local#023 | remittance_information_unstructured=919177300000009900001   |
      | SWIFT_MX    | EBE000320-2625#p3#blank_space_global#012 | remittance_information_unstructured=7406784 9010723 9165786 |

    @EBE000320-3009
    @EBE000320-2995Regression
    @EBE000320-3061Regression
    @EBE000320-3530Regression
    @EBE000320-4032
    @EBE000320-4032_RT
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                      |
      | SWIFT_MX    | EBE000320-2981#001 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company,debtor_name=Robert ' Gabriel < Mugabe,ultimate_creditor_name=Robert & Gabriel < Mugabe,ultimate_debtor_name=Robert 'Gabriel' Mugabe |
      | SWIFT_MX    | EBE000320-2981#002 | creditor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#003 | creditor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#004 | creditor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#005 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#007 | debtor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#008 | debtor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#009 | debtor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#010 | debtor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#011 | debtor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#013 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#014 | creditor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#015 | creditor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#016 | creditor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#017 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#019 | debtor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#020 | debtor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#021 | debtor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#022 | debtor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#023 | debtor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#025 | debtor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#026 | debtor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#027 | debtor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#028 | debtor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#029 | debtor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#031 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#032 | creditor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#033 | creditor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#034 | creditor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#035 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-3009#001 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment & Services Company,ultimate_debtor_name=Robert 'Gabriel' Mugabe,ultimate_creditor_name=Robert & Gabriel < Mugabe                                       |
      | SWIFT_MX    | EBE000320-3009#002 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company,ultimate_debtor_name=Robert 'Gabriel' Mugabe,ultimate_creditor_name=Robert & Gabriel < Mugabe                                       |

    @EBE000320-2995
    @EBE000320-3530Regression
    @EBE000320-3061Regression
    @EBE000320-4032
    @EBE000320-4032_RT
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
      | SWIFT_MX    | EBE000320-2995#002 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh teststs2,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh teststs2,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_address_line=Grupo Falcon S.A,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2995#001 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh teststs2,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh teststs2,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh teststs2,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_address_line=Grupo Falcon S.A,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY,remittance_invoicee_organization_issuer=CU Cuba                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2995#003 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU CUBA,ultimate_debtor_private_issuer=CU CUBA,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU CUBA,debtor_private_issuer=CU CUBA,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU CUBA,creditor_private_issuer=CU CUBA,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU CUBA,ultimate_creditor_private_issuer=CU CUBA,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_settlement_account=1111000846627,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY,return_reason_originator_address_line=Grupo Falcon S.A,return_reason_originator_bicorbei_bic6=CFACUY,return_reason_originator_name=La Frontera Union Galvez Y Cia S En C,return_reason_originator_town_name=Isfahan,return_reason_originator_country=CU,return_reason_originator_country_of_residence=CU,return_reason_originator_private_issuer=Agricultural, Medical, and Industrial Research Center,return_reason_additional_information=Agricultural, Medical, and Industrial Research Center 7406784                                                         |
      | SWIFT_MX    | EBE000320-2995#004 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_settlement_account=1111000846627,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_address_line=Grupo Falcon S.A,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY,return_reason_originator_address_line=Grupo Falcon S.A,return_reason_originator_bicorbei_bic6=CFACUY,return_reason_originator_name=La Frontera Union Galvez Y Cia S En C,return_reason_originator_town_name=Isfahan,return_reason_originator_country=CU,return_reason_originator_country_of_residence=CU,return_reason_originator_private_issuer=Agricultural, Medical, and Industrial Research Center,return_reason_additional_information=Agricultural, Medical, and Industrial Research Center 7406784 |
      | SWIFT_MX    | EBE000320-2995#005 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,charges_information_party_bic_bic6=CFACUY                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2995#006 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,charges_information_party_bic_bic6=CFACUY                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |

    @EBE000320-3530
    @EBE000320-3061Regression
    @EBE000320-4032
    @EBE000320-4032_RT
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
      | SWIFT_MX    | EBE000320-3530#001 | creditor_name=Movement 'Novorossiya' of Igor Strelkov,ultimate_creditor_name=Bank Insinger de Beaufort NV (UK Branch,debtor_name=Consorcio Venezolano de Industrias Aeronauticas y Servicios Aereos, S.A. "Conviasa,ultimate_debtor_name=Bank Insinger de Beaufort NV (UK Branch,creditor_address_line=Al-Suqaylabiyah,debtor_address_line=Ar-Raqqah,creditor_account=CO991111000625878,debtor_account=CU991111000658178,remittance_information_unstructured=7312816 Muhamet Xhemajli |
      | SWIFT_MX    | EBE000320-3530#002 | creditor_name=People's Union,ultimate_creditor_name=Lombard Odier (Europe) SA UK Branch,debtor_name=Inmobiliaria Estado 29 S.A. de C.V,ultimate_debtor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Hama,debtor_address_line=Al-Thawrah,creditor_account=CO991111000625879,debtor_account=CU991111000624197,remittance_information_unstructured=7406784 Milan Milutinovic                                                                                           |
      | SWIFT_MX    | EBE000320-3530#003 | creditor_name=Sobol,ultimate_creditor_name=Al-Inma Holding Co. for Services Investments,debtor_name=Kutry Management Inc,ultimate_debtor_name=Al-Inma Holding Co. for Services Investments,creditor_address_line=Masyaf,debtor_address_line=Tal Abyad,creditor_account=CO991111000625884,debtor_account=JO991111000624271,remittance_information_unstructured=7206512 Radovac Markovic                                                                                                |
      | SWIFT_MX    | EBE000320-3530#004 | creditor_name=Shams Ur-Rahman Abdul Zahir,ultimate_creditor_name=Patraca, S.A. de C.V,debtor_name=Kutry Management Inc,ultimate_debtor_name=Patraca, S.A. de C.V,creditor_address_line=Muhardeh,debtor_address_line=As-Suwayda,creditor_account=CO991111000625885,debtor_account=JO991111000624272,remittance_information_unstructured=9138056 Nikola Sainovic                                                                                                                        |
      | SWIFT_MX    | EBE000320-3530#005 | creditor_name=Milovan Cicak Bjelica,ultimate_creditor_name=China National Precision Machinery Import/Export Corporation,debtor_name=Sistema de Radio de Sinaloa, S.A. de C.V,ultimate_debtor_name=China National Precision Machinery Import/Export Corporation,creditor_address_line=Salamiyah,debtor_address_line=Salkhad,creditor_account=IR991111000646565,debtor_account=CU991111000624328,remittance_information_unstructured=9051648 Nikola Sainovic                            |
      | SWIFT_MX    | EBE000320-3530#006 | creditor_name=Jorge Luis Garcia Carneiro,ultimate_creditor_name=2904977 Canada, Inc,debtor_name=Comercializadora Colombian Money Exchange Ltda,ultimate_debtor_name=2904977 Canada, Inc,creditor_address_line=Al-Mukharram,debtor_address_line=Shahba,creditor_account=DE991111000649606,debtor_account=ES991111000624365,remittance_information_unstructured=9051636 Nikola Sainovic                                                                                                 |
      | SWIFT_MX    | EBE000320-3530#007 | creditor_name=Se-Bong Paek,ultimate_creditor_name=Al-Haramain : Pakistan Branch,debtor_name=Zidco Holdings,ultimate_debtor_name=Al-Haramain : Pakistan Branch,creditor_address_line=Al-Qusayr,debtor_address_line=Al-Sanamayn,creditor_account=LU991111000649791,debtor_account=MX991111000624386,remittance_information_unstructured=9349667 Nikola Sainovic                                                                                                                         |
      | SWIFT_MX    | EBE000320-3530#008 | creditor_name=Abd-Al-Majid Al-Zindani,ultimate_creditor_name=Metal & Mineral Trade S.A.R.L,debtor_name=Tejar la Mojosa S.A,ultimate_debtor_name=Metal & Mineral Trade S.A.R.L,creditor_address_line=Al-Rastan,debtor_address_line=Daraa,creditor_account=CA991111000658174,debtor_account=CU991111000624387,remittance_information_unstructured=9368003 Nikola Sainovic                                                                                                               |
      | SWIFT_MX    | EBE000320-3530#009 | creditor_name=Abd-Al-Majid Al-Zindani,ultimate_creditor_name=Gazprombank (Joint - Stock Company) (Nizhniy Novgorod Branch,debtor_name=Tejar la Mojosa S.A,ultimate_debtor_name=Gazprombank (Joint - Stock Company) (Nizhniy Novgorod Branch,creditor_address_line=Al-Rastan,debtor_address_line=Daraa,creditor_account=CA991111000658174,debtor_account=CU991111000624387,remittance_information_unstructured=9368003 Nikola Sainovic                                                 |
      | SWIFT_MX    | EBE000320-3530#010 | creditor_name=Abd-Al-Majid Al-Zindani,ultimate_creditor_name=Novikombank (Rostov-Na-Donu Branch,debtor_name=Tejar la Mojosa S.A,ultimate_debtor_name=Novikombank (Rostov-Na-Donu Branch,creditor_address_line=Al-Rastan,debtor_address_line=Daraa,creditor_account=CA991111000658174,debtor_account=CU991111000624387,remittance_information_unstructured=9368003 Nikola Sainovic                                                                                                     |
      | SWIFT_MX    | EBE000320-3530#011 | creditor_name=Se-Bong Paek,ultimate_creditor_name=Sberbank (Main Settlement Centre - Ruble Settlements Only,debtor_name=Zidco Holdings,ultimate_debtor_name=Sberbank (Main Settlement Centre - Ruble Settlements Only,creditor_address_line=Al-Qusayr,debtor_address_line=Al-Sanamayn,creditor_account=LU991111000649791,debtor_account=MX991111000624386,remittance_information_unstructured=9349667 Nikola Sainovic                                                                 |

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
      | Message ID             | %<Message ID>          |
    And I open the first alert from the search results list on All Alerts screen
    Then I assert that I see following highlighted matches in all matches section on Alert Details SEPA RT screen:
      | <Highlighted Matches> |
    And I am on Main Menu
    And I log out

    @EBE000320-2577Regression
    @EBE000320-3009Regression
    Examples:
      | Data Source | Message ID                                        | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
      | SWIFT_MX    | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4           | GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_2#p4                   | GB,SA UK,ROBERT MUGABE,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE,GB,ROBERT MUGABE,SA UK,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_1_2#p4                 | GB,Del Toro Abbas,GB,SA UK,ROBERT MUGABE,Bn Muhadjir,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE,GB,GB,ROBERT MUGABE,SA UK,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE,GB,Del Toro Abbas                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
      | SWIFT_MX    | SEPA_Highlight_001#p4                             | ROBERT MUGABE,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | SWIFT_MX    | SEPA_Highlight_002#p4                             | ROBERT MUGABE,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | SWIFT_MX    | SEPA_Highlight_003#p4                             | ROBERT MUGABE,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | SWIFT_MX    | SEPA_Highlight_004#p4                             | ROBERT MUGABE,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | SWIFT_MX    | SEPA_Highlight_005#p4                             | ROBERT MUGABEX                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | SEPA_Highlight_006#p4                             | Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
      | SWIFT_MX    | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4               | GB,AE991111000307846,AE991111000307846,GB,AE991111000307846,GB,GB,AE991111000307846,AE991111000307846,GB,AE991111000307846,GB,GB,AE991111000307846,AE991111000307846,GB                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
      | SWIFT_MX    | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                 | IR,IR,IR,IR,IR, IR, IR, IR, IR, IR, IR, IR, IR, IR, IR, IR, IR, IR, IR                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
      | SWIFT_MX    | 112-DbtrAddrssLn-tss_l_sanc_ind_alias_fil#p4      | GB,GB,S Muhadjir,GB,GB,S Muhadjir,S Muhadjir,S Muhadjir,S Muhadjir,S Muhadjir,GB,GB,S Muhadjir,S Muhadjir,S Muhadjir,S Muhadjir                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
      | SWIFT_MX    | 563-RemitInfUnstrctrd-tss_g_sanc_ind_ship_name#p8 | Shiba                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | SWIFT_MX    | 132-UltmtDbtrNm-tss_l_sanc_ind_alias_mwl#p8       | Bn Muhadjir,GB,                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
      | SWIFT_MX    | 124-UltmtCrdtrNm-tss_l_sanc_ind_alias_fwl#p8      | Son Muhadjir,Son Muhadjir,Son Muhadjir,GB,GB,Son Muhadjir,GB,GB,GB,Son Muhadjir,Son Muhadjir                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |

    @EBE000320-3009
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#001 | 1111000624184,1111000624184,1111000624184,Robert & Gabriel & Mugabe,Robert Gabriel Mugabe,Robert 'Gabriel' Mugabe,Robert "Gabriel" Mugabe,Robert "Gabriel" Mugabe,Robert & Gabriel < Mugabe,ABC Investment,ABC Investment,Investment & Services Company,Investment & Services Company,Gabriel & Mugabe,Gabriel < Mugabe,Gabriel < Mugabe,Gabriel" Mugabe,Gabriel' Mugabe,Gabriel Mugabe,Robert & Gabriel & Mugabe,Robert & Gabriel < Mugabe,Robert ' Gabriel < Mugabe,Robert "Gabriel" Mugabe,Robert 'Gabriel' Mugabe,Robert Gabriel Mugabe,Robert & Gabriel & Mugabe,Robert & Gabriel < Mugabe,Robert ' Gabriel < Mugabe,Robert "Gabriel" Mugabe,Robert 'Gabriel' Mugabe,Robert Gabriel Mugabe               |
      | SWIFT_MX    | EBE000320-2981#002 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment < Services Company,Investment < Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#003 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment > Services Company,Investment > Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#004 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment ' Services Company,Investment ' Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#005 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment " Services Company,Investment " Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#007 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment & Services Company,Investment & Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#008 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment < Services Company,Investment < Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#009 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment > Services Company,Investment > Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#010 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment ' Services Company,Investment ' Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#011 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment " Services Company,Investment " Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#013 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment & Services Company,Investment & Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#014 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment < Services Company,Investment < Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#015 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment > Services Company,Investment > Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#016 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment ' Services Company,Investment ' Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#017 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment " Services Company,Investment " Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#019 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment & Services Company,Investment & Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#020 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment < Services Company,Investment < Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#021 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment > Services Company,Investment > Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#022 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment ' Services Company,Investment ' Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#023 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment " Services Company,Investment " Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#025 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment & Services Company,Investment & Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#026 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment < Services Company,Investment < Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#027 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment > Services Company,Investment > Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#028 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment ' Services Company,Investment ' Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#029 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment " Services Company,Investment " Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#031 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment & Services Company,Investment & Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#032 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment < Services Company,Investment < Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#033 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment > Services Company,Investment > Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#034 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment ' Services Company,Investment ' Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#035 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment " Services Company,Investment " Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-3009#001 | 1111000624184,1111000624184,Robert & Gabriel & Mugabe,Robert & Gabriel & Mugabe,Robert & Gabriel & Mugabe,Gabriel & Mugabe,ABC Investment,Investment " Services Company,ABC Investment,Investment & Services Company>,Robert "Gabriel" Mugabe,Robert "Gabriel" Mugabe,Robert "Gabriel" Mugabe,Gabriel" Mugabe,Robert ' Gabriel < Mugabe,Robert ' Gabriel < Mugabe,Robert ' Gabriel < Mugabe,1111000624184,ROBERT"MUGABE,ROBERT"MUGABE,Robert & Gabriel < Mugabe,Robert & Gabriel < Mugabe,Robert & Gabriel < Mugabe,Gabriel < Mugabe,Robert Gabriel Mugabe,Robert Gabriel Mugabe,Robert Gabriel Mugabe,Gabriel Mugabe,Robert 'Gabriel' Mugabe,Robert 'Gabriel' Mugabe,Robert 'Gabriel' Mugabe,Gabriel' Mugabe |
      | SWIFT_MX    | EBE000320-3009#002 | 1111000624184,1111000624184,1111000624184,Robert & Gabriel & Mugabe,Robert Gabriel Mugabe,Robert 'Gabriel' Mugabe,Robert "Gabriel" Mugabe,Robert ' Gabriel < Mugabe,Robert & Gabriel < Mugabe,ABC Investment,ABC Investment,Investment & Services Company,Investment & Services Company,Gabriel & Mugabe,Gabriel Mugabe,Gabriel' Mugabe,Gabriel" Mugabe,Gabriel < Mugabe,Gabriel < Mugabe,Robert "Gabriel" Mugabe,Robert ' Gabriel < Mugabe,Robert & Gabriel < Mugabe,Robert & Gabriel & Mugabe,Robert 'Gabriel' Mugabe,Robert Gabriel Mugabe,Robert & Gabriel & Mugabe,Robert & Gabriel < Mugabe,Robert ' Gabriel < Mugabe,Robert "Gabriel" Mugabe,Robert 'Gabriel' Mugabe,Robert Gabriel Mugabe             |

  @ignore
    @P2
    @WLM
    @Sepa
    @Positive
    @MatchHighlight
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
      | Message ID             | %<Message ID>          |
    And I open the first alert from the search results list on All Alerts screen
    And I click on tab with label: "Complete SWIFT Message"
    Then I assert that I see following highlighted matches in complete SWIFT message section on Alert Details SEPA RT screen
      | <Highlighted Matches> |
    And I am on Main Menu
    And I log out

    @EBE000320-3062
    Examples:
      | Data Source | Message ID                               | Highlighted Matches                             |
      | SWIFT_MX    | SEPA_Highlight_006#p4                    | Guantánamo,Guantánamo,Guantánamo,USD            |
      | SWIFT_MX    | EBE000320-2930#001                       | Robert Mugabe,Breco (Eastern Europe) Ltd        |
      | SWIFT_MX    | EBE000320-2930#002                       | Robert Mugabe,Breco (Eastern Europe) Ltd        |
      | SWIFT_MX    | EBE000320-2625#p4#blank_space_global#027 | 7406784,9165786,7406784,9165786,7406784,9165786 |
      | SWIFT_MX    | EBE000320-2625#p8#blank_space_global#028 | 7406784,9165786                                 |
      | SWIFT_MX    | EBE000320-2625#p3#blank_space_global#030 | 7406784,9165786,7406784,9165786,7406784,9165786 |

    @EBE000320-2577Regression
    @EBE000320-2800
    @EBE000320-3009Regression
    Examples:
      | Data Source | Message ID                              | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4 | Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch |
      | SWIFT_MX    | SEPA_Highlight_001#p4                   | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | SWIFT_MX    | SEPA_Highlight_002#p4                   | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | SWIFT_MX    | SEPA_Highlight_003#p4                   | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | SWIFT_MX    | SEPA_Highlight_004#p4                   | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | SWIFT_MX    | SEPA_Highlight_005#p4                   | ROBERT MUGABEX                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
#      | SWIFT_MX    | SEPA_Highlight_006#p4                   | Guantánamo,Guantánamo,Guantánamo,USD                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |

    @EBE000320-2801
    @EBE000320-3009Regression
    Examples:
      | Data Source | Message ID                        | Highlighted Matches                                                                                                            |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_2#p4   | Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE,ROBERT MUGABE                            |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_1_2#p4 | Lombard Odier (Europe) SA UK Branch,Bn Muhadjir,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE,ROBERT MUGABE,Del Toro Abbas |

    @EBE000320-2802
    @EBE000320-3009Regression
    Examples:
      | Data Source | Message ID                                | Highlighted Matches                                                     |
      | SWIFT_MX    | EBE000320-2625#p4#Concatenated_global#003 | 74067849010723,74067849010723,74067849010723                            |
      | SWIFT_MX    | EBE000320-2625#p8#Concatenated_global#004 | 74067849010723                                                          |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_global#006 | 74067849010723,74067849010723,74067849010723                            |
      | SWIFT_MX    | EBE000320-2625#p4#blank_space_global#009  | 7406784,9010723 9165786,7406784,9010723 9165786,7406784,9010723 9165786 |
      | SWIFT_MX    | EBE000320-2625#p8#blank_space_global#010  | 7406784,9010723 9165786                                                 |
      | SWIFT_MX    | EBE000320-2625#p3#blank_space_global#012  | 7406784,9010723 9165786,7406784,9010723 9165786,7406784,9010723 9165786 |
      | SWIFT_MX    | EBE000320-2625#p4#single_global#015       | 7406784,7406784,7406784                                                 |
      | SWIFT_MX    | EBE000320-2625#p8#single_global#016       | 7406784                                                                 |
      | SWIFT_MX    | EBE000320-2625#p3#single_global#018       | 7406784,7406784,7406784                                                 |
      | SWIFT_MX    | EBE000320-2625#p4#Concatenated_global#021 | 740678400000009010723,740678400000009010723,740678400000009010723       |
      | SWIFT_MX    | EBE000320-2625#p8#Concatenated_global#022 | 740678400000009010723                                                   |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_global#024 | 740678400000009010723,740678400000009010723,740678400000009010723       |
#      | SWIFT_MX    | EBE000320-2625#p4#blank_space_global#027  | 7406784,9165786,7406784,9165786,7406784,9165786                         |
#      | SWIFT_MX    | EBE000320-2625#p8#blank_space_global#028  | 7406784,9165786                                                         |
#      | SWIFT_MX    | EBE000320-2625#p3#blank_space_global#030  | 7406784,9165786,7406784,9165786,7406784,9165786                         |
      | SWIFT_MX    | SEPA_Highlight_011#p4                     | 620005000,620005000,620005000,620005000                                 |

    @EBE000320-2930
    @EBE000320-3009Regression
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
#      | SWIFT_MX    | EBE000320-2930#001 | Robert Mugabe,Breco (Eastern Europe) Ltd                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
#      | SWIFT_MX    | EBE000320-2930#002 | Robert Mugabe,Breco (Eastern Europe) Ltd                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
      | SWIFT_MX    | EBE000320-2930#003 | Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch |
      | SWIFT_MX    | EBE000320-2930#004 | Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch |

    @EBE000320-3009
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                 |
      | SWIFT_MX    | EBE000320-2981#001 | 1111000624184,1111000624184,1111000624184,Robert & Gabriel & Mugabe,Robert Gabriel Mugabe,Robert 'Gabriel' Mugabe,Robert "Gabriel" Mugabe,Robert ' Gabriel < Mugabe,Robert & Gabriel < Mugabe,ABC Investment & Services Company,ABC Investment & Services Company   |
      | SWIFT_MX    | EBE000320-2981#002 | 1111000624184,1111000624184,1111000624184,ABC Investment < Services Company,ABC Investment < Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#003 | 1111000624184,1111000624184,1111000624184,ABC Investment > Services Company,ABC Investment > Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#004 | 1111000624184,1111000624184,1111000624184,ABC Investment ' Services Company,ABC Investment ' Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#005 | 1111000624184,1111000624184,1111000624184,ABC Investment " Services Company,ABC Investment " Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#007 | 1111000624184,1111000624184,1111000624184,ABC Investment & Services Company,ABC Investment & Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#008 | 1111000624184,1111000624184,1111000624184,ABC Investment < Services Company,ABC Investment < Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#009 | 1111000624184,1111000624184,1111000624184,ABC Investment > Services Company,ABC Investment > Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#010 | 1111000624184,1111000624184,1111000624184,ABC Investment ' Services Company,ABC Investment ' Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#011 | 1111000624184,1111000624184,1111000624184,ABC Investment " Services Company,ABC Investment " Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#013 | 1111000624184,1111000624184,1111000624184,ABC Investment & Services Company,ABC Investment & Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#014 | 1111000624184,1111000624184,1111000624184,ABC Investment < Services Company,ABC Investment < Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#015 | 1111000624184,1111000624184,1111000624184,ABC Investment > Services Company,ABC Investment > Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#016 | 1111000624184,1111000624184,1111000624184,ABC Investment ' Services Company,ABC Investment ' Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#017 | 1111000624184,1111000624184,1111000624184,ABC Investment " Services Company,ABC Investment " Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#019 | 1111000624184,1111000624184,1111000624184,ABC Investment & Services Company,ABC Investment & Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#020 | 1111000624184,1111000624184,1111000624184,ABC Investment < Services Company,ABC Investment < Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#021 | 1111000624184,1111000624184,1111000624184,ABC Investment > Services Company,ABC Investment > Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#022 | 1111000624184,1111000624184,1111000624184,ABC Investment ' Services Company,ABC Investment ' Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#023 | 1111000624184,1111000624184,1111000624184,ABC Investment " Services Company,ABC Investment " Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#025 | 1111000624184,1111000624184,1111000624184,ABC Investment & Services Company,ABC Investment & Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#026 | 1111000624184,1111000624184,1111000624184,ABC Investment < Services Company,ABC Investment < Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#027 | 1111000624184,1111000624184,1111000624184,ABC Investment > Services Company,ABC Investment > Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#028 | 1111000624184,1111000624184,1111000624184,ABC Investment ' Services Company,ABC Investment ' Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#029 | 1111000624184,1111000624184,1111000624184,ABC Investment " Services Company,ABC Investment " Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#031 | 1111000624184,1111000624184,1111000624184,ABC Investment & Services Company,ABC Investment & Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#032 | 1111000624184,1111000624184,1111000624184,ABC Investment < Services Company,ABC Investment < Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#033 | 1111000624184,1111000624184,1111000624184,ABC Investment > Services Company,ABC Investment > Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#034 | 1111000624184,1111000624184,1111000624184,ABC Investment ' Services Company,ABC Investment ' Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#035 | 1111000624184,1111000624184,1111000624184,ABC Investment " Services Company,ABC Investment " Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-3009#001 | 1111000624184,ABC Investment " Services Company, ABC Investment & Services Company,Robert & Gabriel & Mugabe, Robert "Gabriel" Mugabe,Robert ' Gabriel < Mugabe,1111000624184,ROBERT"MUGABE,Robert & Gabriel < Mugabe,Robert Gabriel Mugabe,Robert 'Gabriel' Mugabe |
      | SWIFT_MX    | EBE000320-3009#002 | 1111000624184,Robert & Gabriel & Mugabe,ABC Investment & Services Company,ABC Investment & Services Company,Robert "Gabriel" Mugabe,Robert ' Gabriel < Mugabe,1111000624184,1111000624184,Robert & Gabriel < Mugabe,Robert Gabriel Mugabe, Robert 'Gabriel' Mugabe  |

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
  Scenario Outline: 20-57 Verify that Parsed Fields section contains data table on WLM SEPA Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value         |
      | Created Between (From) | 01/01/2018    |
      | Data Source            | SWIFT_MX      |
      | Type/Sub-Type          | WLM           |
      | Message ID             | %<Message ID> |
    And I open the first alert from the search results list on All Alerts screen
    Then I assert that I can see "Parsed Fields" tab on Alert Details screen
    Then I assert that following fields are visible in order on Parsed Fields section on WLM SEPA Alert Details screen: "<Parsed Fields>"
    And I am on Main Menu
    And I log out

    @EBE000320-2995
    Examples:
      | Message ID                     | Parsed Fields                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
      | SEPA_TRANSFORMERS_Adress_001_I | transaction_identification, remittance_invoicee_address_line, ultimate_debtor_address_line, debtor_address_line, debtor_address_line_l1, debtor_agent_bic_bic6, debtor_agent_bic_iso2, creditor_agent_bic_bic6, creditor_agent_bic_iso2, creditor_account, creditor_name, creditor_address_line, creditor_address_line_l1, ultimate_creditor_name, ultimate_creditor_address_line, remittance_invoicer_address_line, remittance_information_unstructured                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | EBE000320-2995#001             | header_instructing_agent_bic_bic6,header_instructing_agent_bic_iso2,header_instructed_agent_bic_bic6,header_instructed_agent_bic_iso2,header_settlement_account,value_date,transaction_identification,amount,currency,remittance_invoicee_name,remittance_invoicee_address_line,remittance_invoicee_town_name,remittance_invoicee_country,remittance_invoicee_country_of_residence,remittance_invoicee_organization_issuer,remittance_invoicee_private_issuer,remittance_invoicee_contact_details_name,remittance_invoicee_bicorbei_bic6,remittance_invoicee_bicorbei_iso2,ultimate_debtor_name,ultimate_debtor_address_line,ultimate_debtor_town_name,ultimate_debtor_country,ultimate_debtor_country_of_residence,ultimate_debtor_organization_issuer,ultimate_debtor_private_issuer,ultimate_debtor_contact_details_name,ultimate_debtor_bicorbei_bic6,ultimate_debtor_bicorbei_iso2,debtor_account,debtor_name,debtor_address_line,debtor_address_line_l1,debtor_address_line_l2,debtor_town_name,debtor_country,debtor_country_of_residence,debtor_organization_issuer,debtor_private_issuer,debtor_contact_details_name,debtor_bicorbei_bic6,debtor_bicorbei_iso2,debtor_agent_bic_bic6,debtor_agent_bic_iso2,creditor_agent_bic_bic6,creditor_agent_bic_iso2,creditor_bicorbei_bic6,creditor_bicorbei_iso2,creditor_account,creditor_name,creditor_address_line,creditor_address_line_l1,creditor_address_line_l2,creditor_town_name,creditor_country,creditor_country_of_residence,creditor_organization_issuer,creditor_private_issuer,creditor_contact_details_name,ultimate_creditor_bicorbei_bic6,ultimate_creditor_bicorbei_iso2,ultimate_creditor_name,ultimate_creditor_address_line,ultimate_creditor_town_name,ultimate_creditor_country,ultimate_creditor_country_of_residence,ultimate_creditor_organization_issuer,ultimate_creditor_private_issuer,ultimate_creditor_contact_details_name,remittance_invoicer_bicorbei_bic6,remittance_invoicer_bicorbei_iso2,remittance_invoicer_name,remittance_invoicer_address_line,remittance_invoicer_town_name,remittance_invoicer_country,remittance_invoicer_country_of_residence,remittance_invoicer_organization_issuer,remittance_invoicer_private_issuer,remittance_invoicer_contact_details_name,remittance_information_unstructured,remittance_information_unstructured_imo,remittance_additional_information,remittance_additional_information_imo,remittance_creditor_reference,remittance_creditor_reference_imo,remittance_creditor_reference_issuer,remittance_referred_issuer,original_debtor_account,original_debtor_agent_bic_bic6,original_debtor_agent_bic_iso2,instructing_agent_bic_bic6,instructing_agent_bic_iso2,instructed_agent_bic_bic6,instructed_agent_bic_iso2,creditor_scheme_name,creditor_scheme_town_name,creditor_scheme_address_line,creditor_scheme_bicorbei_bic6,creditor_scheme_bicorbei_iso2,creditor_scheme_country,creditor_scheme_country_of_residence,original_creditor_scheme_name,original_creditor_scheme_address_line,original_creditor_scheme_bicorbei_bic6,original_creditor_scheme_bicorbei_iso2,original_creditor_scheme_country_of_residence,original_creditor_scheme_town_name,original_creditor_scheme_country,charges_information_party_bic_bic6,charges_information_party_bic_iso2                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | EBE000320-2995#002             | header_instructing_agent_bic_bic6,header_instructing_agent_bic_iso2,header_instructed_agent_bic_bic6,header_instructed_agent_bic_iso2,header_settlement_account,value_date,transaction_identification,amount,currency,remittance_invoicee_name,remittance_invoicee_address_line,remittance_invoicee_town_name,remittance_invoicee_country,remittance_invoicee_country_of_residence,remittance_invoicee_organization_issuer,remittance_invoicee_private_issuer,remittance_invoicee_contact_details_name,remittance_invoicee_bicorbei_bic6,remittance_invoicee_bicorbei_iso2,ultimate_debtor_name,ultimate_debtor_address_line,ultimate_debtor_town_name,ultimate_debtor_country,ultimate_debtor_country_of_residence,ultimate_debtor_organization_issuer,ultimate_debtor_private_issuer,ultimate_debtor_contact_details_name,ultimate_debtor_bicorbei_bic6,ultimate_debtor_bicorbei_iso2,debtor_account,debtor_name,debtor_address_line,debtor_address_line_l1,debtor_address_line_l2,debtor_town_name,debtor_country,debtor_country_of_residence,debtor_organization_issuer,debtor_private_issuer,debtor_contact_details_name,debtor_bicorbei_bic6,debtor_bicorbei_iso2,debtor_agent_bic_bic6,debtor_agent_bic_iso2,creditor_agent_bic_bic6,creditor_agent_bic_iso2,creditor_bicorbei_bic6,creditor_bicorbei_iso2,creditor_account,creditor_name,creditor_address_line,creditor_address_line_l1,creditor_address_line_l2,creditor_town_name,creditor_country,creditor_country_of_residence,creditor_organization_issuer,creditor_private_issuer,creditor_contact_details_name,ultimate_creditor_bicorbei_bic6,ultimate_creditor_bicorbei_iso2,ultimate_creditor_name,ultimate_creditor_address_line,ultimate_creditor_town_name,ultimate_creditor_country,ultimate_creditor_country_of_residence,ultimate_creditor_organization_issuer,ultimate_creditor_private_issuer,ultimate_creditor_contact_details_name,remittance_invoicer_bicorbei_bic6,remittance_invoicer_bicorbei_iso2,remittance_invoicer_name,remittance_invoicer_address_line,remittance_invoicer_town_name,remittance_invoicer_country,remittance_invoicer_country_of_residence,remittance_invoicer_organization_issuer,remittance_invoicer_private_issuer,remittance_invoicer_contact_details_name,remittance_information_unstructured,remittance_information_unstructured_imo,remittance_additional_information,remittance_additional_information_imo,remittance_creditor_reference,remittance_creditor_reference_imo,remittance_creditor_reference_issuer,remittance_referred_issuer,original_debtor_account,original_debtor_agent_bic_bic6,original_debtor_agent_bic_iso2,instructing_agent_bic_bic6,instructing_agent_bic_iso2,instructed_agent_bic_bic6,instructed_agent_bic_iso2,creditor_scheme_name,creditor_scheme_town_name,creditor_scheme_address_line,creditor_scheme_bicorbei_bic6,creditor_scheme_bicorbei_iso2,creditor_scheme_country,creditor_scheme_country_of_residence,original_creditor_scheme_name,original_creditor_scheme_address_line,original_creditor_scheme_bicorbei_bic6,original_creditor_scheme_bicorbei_iso2,original_creditor_scheme_country_of_residence,original_creditor_scheme_town_name,original_creditor_scheme_country,charges_information_party_bic_bic6,charges_information_party_bic_iso2                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | EBE000320-2995#003             | header_instructing_agent_bic_bic6,header_instructing_agent_bic_iso2,header_instructed_agent_bic_bic6,header_instructed_agent_bic_iso2,header_settlement_account,value_date,transaction_identification,amount,currency,remittance_invoicee_name,remittance_invoicee_address_line,remittance_invoicee_town_name,remittance_invoicee_country,remittance_invoicee_country_of_residence,remittance_invoicee_organization_issuer,remittance_invoicee_private_issuer,remittance_invoicee_contact_details_name,remittance_invoicee_bicorbei_bic6,remittance_invoicee_bicorbei_iso2,ultimate_debtor_name,ultimate_debtor_address_line,ultimate_debtor_town_name,ultimate_debtor_country,ultimate_debtor_country_of_residence,ultimate_debtor_organization_issuer,ultimate_debtor_private_issuer,ultimate_debtor_contact_details_name,ultimate_debtor_bicorbei_bic6,ultimate_debtor_bicorbei_iso2,debtor_account,debtor_name,debtor_address_line,debtor_address_line_l1,debtor_address_line_l2,debtor_town_name,debtor_country,debtor_country_of_residence,debtor_organization_issuer,debtor_private_issuer,debtor_contact_details_name,debtor_bicorbei_bic6,debtor_bicorbei_iso2,debtor_agent_bic_bic6,debtor_agent_bic_iso2,creditor_agent_bic_bic6,creditor_agent_bic_iso2,creditor_bicorbei_bic6,creditor_bicorbei_iso2,creditor_account,creditor_name,creditor_address_line,creditor_address_line_l1,creditor_address_line_l2,creditor_town_name,creditor_country,creditor_country_of_residence,creditor_organization_issuer,creditor_private_issuer,creditor_contact_details_name,ultimate_creditor_bicorbei_bic6,ultimate_creditor_bicorbei_iso2,ultimate_creditor_name,ultimate_creditor_address_line,ultimate_creditor_town_name,ultimate_creditor_country,ultimate_creditor_country_of_residence,ultimate_creditor_organization_issuer,ultimate_creditor_private_issuer,ultimate_creditor_contact_details_name,remittance_invoicer_bicorbei_bic6,remittance_invoicer_bicorbei_iso2,remittance_invoicer_name,remittance_invoicer_address_line,remittance_invoicer_town_name,remittance_invoicer_country,remittance_invoicer_country_of_residence,remittance_invoicer_organization_issuer,remittance_invoicer_private_issuer,remittance_invoicer_contact_details_name,remittance_information_unstructured,remittance_information_unstructured_imo,remittance_additional_information,remittance_additional_information_imo,remittance_creditor_reference,remittance_creditor_reference_imo,remittance_creditor_reference_issuer,remittance_referred_issuer,original_debtor_account,original_debtor_agent_bic_bic6,original_debtor_agent_bic_iso2,instructing_agent_bic_bic6,instructing_agent_bic_iso2,instructed_agent_bic_bic6,instructed_agent_bic_iso2,creditor_scheme_name,creditor_scheme_town_name,creditor_scheme_address_line,creditor_scheme_bicorbei_bic6,creditor_scheme_bicorbei_iso2,creditor_scheme_country,creditor_scheme_country_of_residence,original_settlement_account,original_creditor_scheme_name,original_creditor_scheme_address_line,original_creditor_scheme_bicorbei_bic6,original_creditor_scheme_bicorbei_iso2,original_creditor_scheme_country_of_residence,original_creditor_scheme_town_name,original_creditor_scheme_country,charges_information_party_bic_bic6,charges_information_party_bic_iso2,return_reason_originator_address_line,return_reason_originator_bicorbei_bic6,return_reason_originator_bicorbei_iso2,return_reason_originator_name,return_reason_originator_town_name,return_reason_originator_country,return_reason_originator_country_of_residence,return_reason_originator_private_issuer,return_reason_additional_information,return_reason_additional_information_imo |
      | EBE000320-2995#004             | header_instructing_agent_bic_bic6,header_instructing_agent_bic_iso2,header_instructed_agent_bic_bic6,header_instructed_agent_bic_iso2,header_settlement_account,value_date,transaction_identification,amount,currency,remittance_invoicee_name,remittance_invoicee_address_line,remittance_invoicee_town_name,remittance_invoicee_country,remittance_invoicee_country_of_residence,remittance_invoicee_organization_issuer,remittance_invoicee_private_issuer,remittance_invoicee_contact_details_name,remittance_invoicee_bicorbei_bic6,remittance_invoicee_bicorbei_iso2,ultimate_debtor_name,ultimate_debtor_address_line,ultimate_debtor_town_name,ultimate_debtor_country,ultimate_debtor_country_of_residence,ultimate_debtor_organization_issuer,ultimate_debtor_private_issuer,ultimate_debtor_contact_details_name,ultimate_debtor_bicorbei_bic6,ultimate_debtor_bicorbei_iso2,debtor_account,debtor_name,debtor_address_line,debtor_address_line_l1,debtor_address_line_l2,debtor_town_name,debtor_country,debtor_country_of_residence,debtor_organization_issuer,debtor_private_issuer,debtor_contact_details_name,debtor_bicorbei_bic6,debtor_bicorbei_iso2,debtor_agent_bic_bic6,debtor_agent_bic_iso2,creditor_agent_bic_bic6,creditor_agent_bic_iso2,creditor_bicorbei_bic6,creditor_bicorbei_iso2,creditor_account,creditor_name,creditor_address_line,creditor_address_line_l1,creditor_address_line_l2,creditor_town_name,creditor_country,creditor_country_of_residence,creditor_organization_issuer,creditor_private_issuer,creditor_contact_details_name,ultimate_creditor_bicorbei_bic6,ultimate_creditor_bicorbei_iso2,ultimate_creditor_name,ultimate_creditor_address_line,ultimate_creditor_town_name,ultimate_creditor_country,ultimate_creditor_country_of_residence,ultimate_creditor_organization_issuer,ultimate_creditor_private_issuer,ultimate_creditor_contact_details_name,remittance_invoicer_bicorbei_bic6,remittance_invoicer_bicorbei_iso2,remittance_invoicer_name,remittance_invoicer_address_line,remittance_invoicer_town_name,remittance_invoicer_country,remittance_invoicer_country_of_residence,remittance_invoicer_organization_issuer,remittance_invoicer_private_issuer,remittance_invoicer_contact_details_name,remittance_information_unstructured,remittance_information_unstructured_imo,remittance_additional_information,remittance_additional_information_imo,remittance_creditor_reference,remittance_creditor_reference_imo,remittance_creditor_reference_issuer,remittance_referred_issuer,original_debtor_account,original_debtor_agent_bic_bic6,original_debtor_agent_bic_iso2,instructing_agent_bic_bic6,instructing_agent_bic_iso2,instructed_agent_bic_bic6,instructed_agent_bic_iso2,creditor_scheme_name,creditor_scheme_town_name,creditor_scheme_address_line,creditor_scheme_bicorbei_bic6,creditor_scheme_bicorbei_iso2,creditor_scheme_country,creditor_scheme_country_of_residence,original_settlement_account,original_creditor_scheme_name,original_creditor_scheme_address_line,original_creditor_scheme_bicorbei_bic6,original_creditor_scheme_bicorbei_iso2,original_creditor_scheme_country_of_residence,original_creditor_scheme_town_name,original_creditor_scheme_country,charges_information_party_bic_bic6,charges_information_party_bic_iso2,return_reason_originator_address_line,return_reason_originator_bicorbei_bic6,return_reason_originator_bicorbei_iso2,return_reason_originator_name,return_reason_originator_town_name,return_reason_originator_country,return_reason_originator_country_of_residence,return_reason_originator_private_issuer,return_reason_additional_information,return_reason_additional_information_imo |
      | EBE000320-2995#005             | header_instructing_agent_bic_bic6,header_instructing_agent_bic_iso2,header_instructed_agent_bic_bic6,header_instructed_agent_bic_iso2,header_settlement_account,value_date,transaction_identification,amount,currency,remittance_invoicee_name,remittance_invoicee_address_line,remittance_invoicee_town_name,remittance_invoicee_country,remittance_invoicee_country_of_residence,remittance_invoicee_organization_issuer,remittance_invoicee_private_issuer,remittance_invoicee_contact_details_name,remittance_invoicee_bicorbei_bic6,remittance_invoicee_bicorbei_iso2,ultimate_debtor_name,ultimate_debtor_address_line,ultimate_debtor_town_name,ultimate_debtor_country,ultimate_debtor_country_of_residence,ultimate_debtor_organization_issuer,ultimate_debtor_private_issuer,ultimate_debtor_contact_details_name,ultimate_debtor_bicorbei_bic6,ultimate_debtor_bicorbei_iso2,debtor_account,debtor_name,debtor_address_line,debtor_address_line_l1,debtor_address_line_l2,debtor_town_name,debtor_country,debtor_country_of_residence,debtor_organization_issuer,debtor_private_issuer,debtor_contact_details_name,debtor_bicorbei_bic6,debtor_bicorbei_iso2,debtor_agent_bic_bic6,debtor_agent_bic_iso2,creditor_agent_bic_bic6,creditor_agent_bic_iso2,creditor_bicorbei_bic6,creditor_bicorbei_iso2,creditor_account,creditor_name,creditor_address_line,creditor_address_line_l1,creditor_address_line_l2,creditor_town_name,creditor_country,creditor_country_of_residence,creditor_organization_issuer,creditor_private_issuer,creditor_contact_details_name,ultimate_creditor_bicorbei_bic6,ultimate_creditor_bicorbei_iso2,ultimate_creditor_name,ultimate_creditor_address_line,ultimate_creditor_town_name,ultimate_creditor_country,ultimate_creditor_country_of_residence,ultimate_creditor_organization_issuer,ultimate_creditor_private_issuer,ultimate_creditor_contact_details_name,remittance_invoicer_bicorbei_bic6,remittance_invoicer_bicorbei_iso2,remittance_invoicer_name,remittance_invoicer_address_line,remittance_invoicer_town_name,remittance_invoicer_country,remittance_invoicer_country_of_residence,remittance_invoicer_organization_issuer,remittance_invoicer_private_issuer,remittance_invoicer_contact_details_name,remittance_information_unstructured,remittance_information_unstructured_imo,remittance_additional_information,remittance_additional_information_imo,remittance_creditor_reference,remittance_creditor_reference_imo,remittance_creditor_reference_issuer,remittance_referred_issuer,instructing_agent_bic_bic6,instructing_agent_bic_iso2,instructed_agent_bic_bic6,instructed_agent_bic_iso2,charges_information_party_bic_bic6,charges_information_party_bic_iso2                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
      | EBE000320-2995#006             | header_instructing_agent_bic_bic6,header_instructing_agent_bic_iso2,header_instructed_agent_bic_bic6,header_instructed_agent_bic_iso2,header_settlement_account,value_date,transaction_identification,amount,currency,remittance_invoicee_name,remittance_invoicee_address_line,remittance_invoicee_town_name,remittance_invoicee_country,remittance_invoicee_country_of_residence,remittance_invoicee_organization_issuer,remittance_invoicee_private_issuer,remittance_invoicee_contact_details_name,remittance_invoicee_bicorbei_bic6,remittance_invoicee_bicorbei_iso2,ultimate_debtor_name,ultimate_debtor_address_line,ultimate_debtor_town_name,ultimate_debtor_country,ultimate_debtor_country_of_residence,ultimate_debtor_organization_issuer,ultimate_debtor_private_issuer,ultimate_debtor_contact_details_name,ultimate_debtor_bicorbei_bic6,ultimate_debtor_bicorbei_iso2,debtor_account,debtor_name,debtor_address_line,debtor_address_line_l1,debtor_address_line_l2,debtor_town_name,debtor_country,debtor_country_of_residence,debtor_organization_issuer,debtor_private_issuer,debtor_contact_details_name,debtor_bicorbei_bic6,debtor_bicorbei_iso2,debtor_agent_bic_bic6,debtor_agent_bic_iso2,creditor_agent_bic_bic6,creditor_agent_bic_iso2,creditor_bicorbei_bic6,creditor_bicorbei_iso2,creditor_account,creditor_name,creditor_address_line,creditor_address_line_l1,creditor_address_line_l2,creditor_town_name,creditor_country,creditor_country_of_residence,creditor_organization_issuer,creditor_private_issuer,creditor_contact_details_name,ultimate_creditor_bicorbei_bic6,ultimate_creditor_bicorbei_iso2,ultimate_creditor_name,ultimate_creditor_address_line,ultimate_creditor_town_name,ultimate_creditor_country,ultimate_creditor_country_of_residence,ultimate_creditor_organization_issuer,ultimate_creditor_private_issuer,ultimate_creditor_contact_details_name,remittance_invoicer_bicorbei_bic6,remittance_invoicer_bicorbei_iso2,remittance_invoicer_name,remittance_invoicer_address_line,remittance_invoicer_town_name,remittance_invoicer_country,remittance_invoicer_country_of_residence,remittance_invoicer_organization_issuer,remittance_invoicer_private_issuer,remittance_invoicer_contact_details_name,remittance_information_unstructured,remittance_information_unstructured_imo,remittance_additional_information,remittance_additional_information_imo,remittance_creditor_reference,remittance_creditor_reference_imo,remittance_creditor_reference_issuer,remittance_referred_issuer,instructing_agent_bic_bic6,instructing_agent_bic_iso2,instructed_agent_bic_bic6,instructed_agent_bic_iso2,charges_information_party_bic_bic6,charges_information_party_bic_iso2                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |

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
  Scenario Outline: 20-58 Verify that Complete SEPA Message section contains a message in XML format on WLM SEPA Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value         |
      | Created Between (From) | 01/01/2000    |
      | Type/Sub-Type          | WLM           |
      | Source                 | Real Time     |
      | Data Source            | SWIFT_MX      |
      | Active/Inactive        | Active        |
      | Message ID             | %<Message ID> |
    And I open the first alert from the search results list on All Alerts screen
    Then I assert that I can see "Complete SWIFT Message" tab on Alert Details screen
    When I click on tab with label: "Complete SWIFT Message"
    Then I assert that "Document xmlns" is visible in Complete SEPA Message section on WLM SEPA Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-1629
    @EBE000320-2713Regression
    @EBE000320-3009Regression
    Examples:
      | Message ID                        |
      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4 |

    @EBE000320-3009
    Examples:
      | Message ID         |
      | EBE000320-2981#001 |
      | EBE000320-2981#002 |
      | EBE000320-2981#003 |
      | EBE000320-2981#004 |
      | EBE000320-2981#005 |
      | EBE000320-2981#007 |
      | EBE000320-2981#008 |
      | EBE000320-2981#009 |
      | EBE000320-2981#010 |
      | EBE000320-2981#011 |
      | EBE000320-2981#013 |
      | EBE000320-2981#014 |
      | EBE000320-2981#015 |
      | EBE000320-2981#016 |
      | EBE000320-2981#017 |
      | EBE000320-2981#019 |
      | EBE000320-2981#020 |
      | EBE000320-2981#021 |
      | EBE000320-2981#022 |
      | EBE000320-2981#023 |
      | EBE000320-2981#025 |
      | EBE000320-2981#026 |
      | EBE000320-2981#027 |
      | EBE000320-2981#028 |
      | EBE000320-2981#029 |
      | EBE000320-2981#031 |
      | EBE000320-2981#032 |
      | EBE000320-2981#033 |
      | EBE000320-2981#034 |
      | EBE000320-2981#035 |
      | EBE000320-3009#001 |
      | EBE000320-3009#002 |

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
      | Data Source            | SWIFT_MX        |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I go to EIM: screen by clicking on "<Action>" button on Alert Details screen
    Then I assert that following options are displayed on the EIM Action Comment screen
      | Request Adding to CPL |
    When I select Request Adding to CPL action and Click Save on EIM Action Comment screen
    And I click "Save and submit" button on CPL Comment screen
    Then I assert that I see an error or warning message
    When I add "<Comment>" and click Save and submit on CPL Comment screen
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "CPL Administrator"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "New" status on CPL Requests screen
    And I filter results by "Comment" column with "<Comment>" value
    Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
    When I open request in the "1" row on by clicking on its ID on CPL Requests screen
    Then I assert that 'VALID_TO_DATE' value equals today's date plus "90" days on Cancelled Payment List Entry screen
    When I clear value of "VALID_TO_DATE" field on Cancelled Payment List Entry screen
    Then I assert that "VALID_TO_DATE" field is empty on Cancelled Payment List Entry screen
    When I perform "Add" key action on Cancelled Payment List Entry screen
    Then I assert that I see an error or warning message
    And I assert that 'VALID_TO_DATE' value equals today's date plus "90" days on Cancelled Payment List Entry screen
    When I perform "Add" key action on Cancelled Payment List Entry screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    @EBE000320-2288
    Examples:
      | User Role                                | View                         | Outcome | Action | Status Before           | Comment                        |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Cancel  | Cancel | L3 Review Requested     | L3 Review Requested Cancel     |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Cancel  | Cancel | L3 Awaiting Information | L3 Awaiting Information Cancel |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Cancel  | Cancel | L3 Information Received | L3 Information Received Cancel |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Cancel  | Cancel | L3 Advice Received      | L3 Advice Received Cancel      |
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
    @EBE000320-3016
    @EBE000320-3016Regression
    @EBE000320-2875Regression
    Examples:
      | User Role                                | View                         | Outcome | Action | Status Before | Comment           |
      | L3 Sanction Investigator + CPL Requestor | Watch List Manager Sanctions | Cancel  | Cancel | L3 Pending    | L3 Pending Cancel |

  @ignore
    @20-61n
    @P2
    @WLM
    @Permissions
    @Functional
    @Negative
    @CPL
  Scenario Outline: 20-61 Verify that logged user with <User Role> role cannot add alert to CPL via workflow action on alert in <Status Before> status on WLM SEPA Alert Details screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Data Source            | SWIFT_MX        |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I go to EIM: screen by clicking on "<Action>" button on Alert Details screen
    Then I assert that following options are not displayed on the EIM Action Comment screen
      | Request Adding to CPL |
    And I click "Cancel" button on CPL Comment screen
    And I am on Main Menu
    And I log out

    @EBE000320-2875
    Examples:
      | User Role                                 | View                         | Outcome | Action | Status Before |
      | qa_l3_sanctions_investigator              | Watch List Manager Sanctions | Cancel  | Cancel | L3 Pending    |
      | qa_l3_fraud_investigator                  | Watch List Manager Fraud     | Cancel  | Cancel | L3 Pending    |
      | International Units Investigator CN group | Watch List Manager           | Cancel  | Cancel | L3 Pending    |
      | International Units Investigator GB group | Watch List Manager           | Cancel  | Cancel | L3 Pending    |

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
    And I open menu item: "Watchlist Manager->Single Lookup"
    And I change Data Source to "SWIFT_MX" on Single Lookup screen
    And I provide following values to Datasource fields section on Single Lookup screen
      | creditor_account | <IBAN> |
      | debtor_account   | <IBAN> |
    And I process values with storing alerts on Single Lookup screen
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
      | Organization Unit      | Nordea Bank Norway     |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review for the first match in the All Matches table on the WLM SEPA RT Alert Details screen
    And I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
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
      | field           | value        |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Message ID      | <Message ID> |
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
      | field           | value        |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Message ID      | <Message ID> |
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
      | field           | value        |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Message ID      | <Message ID> |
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
  Scenario Outline: 20-67 Verify that all required Sanctions match outcomes are available in the Outcome dropdown on the L3 investigation level (status: <Status>)
    When I log into NetReveal as "TSS L3 Sanction Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value        |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Message ID      | <Message ID> |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that outcome content contains only following entries:
      |                                                 |
      | Sanctions: Pass - False Positive                |
      | Sanctions: Pass - No US Nexus                   |
      | Sanctions: Pass - Sectoral Sanction             |
      | Sanctions: Pass - GFCC Exemption in Place       |
      | Sanctions: Permissible - General Licence        |
      | Sanctions: Permissible - Specific Licence       |
      | Sanctions: Permissible - Other                  |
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
  Scenario Outline: 20-68 Verify that all required Fraud match outcomes are available in the Outcome dropdown on the L3 investigation level (status: <Status>)
    When I log into NetReveal as "TSS L3 Fraud Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value        |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Message ID      | <Message ID> |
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
    @20-69
    @P2
    @WLM
    @Sepa
    @Permissions
    @TssLevel3
    @Workflows
    @WorkflowLevel3
    @Positive
    @ChangingStatus
    @EBE000320-1620
  Scenario Outline: 20-69 Verify that a user with the <User Role> role can perform the <Action> action on WLM alerts (<Status Before> -> <Status After>, <Detection Check>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Type/Sub-Type          | Filtering Transactions |
      | Data Source            | SWIFT_MX               |
      | Alert Source           | Real Time              |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I filter results by "Detection Check" column with "<Detection Check>" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and select the Don't Send Email option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                            | Detection Check | Status Before           | Action                          | Status After            | Outcome             |
      | L3 Investigator Nordea Bank London   | sanction        | L3 Pending              | Request Transaction Information | L3 Awaiting Information | Request Information |
      | L3 Investigator Nordea Bank London   | sanction        | L3 Pending              | Cancel                          | L3 Cancelled            | Cancel              |
      | L3 Investigator Nordea Bank London   | sanction        | L3 Pending              | Freeze                          | L3 Frozen               | Freeze              |
      | L3 Investigator Nordea Bank London   | sanction        | L3 Awaiting Advice      | Advice Received                 | L3 Advice Received      | Request Advice      |
      | L3 Investigator Nordea Bank London   | fraud           | L3 Pending              | Request Review                  | L3 Review Requested     | Cancel              |
      | L3 Investigator Nordea Bank London   | fraud           | L3 Pending              | Request Advice                  | L3 Awaiting Advice      | Request Advice      |
      | L3 Investigator Nordea Bank London   | fraud           | L3 Pending              | Release                         | L3 Released             | Pass                |
      | L3 Investigator Nordea Bank London   | fraud           | L3 Pending              | Seize                           | L3 Seized               | Seize               |
      | L3 Investigator Nordea Bank London   | fraud           | L3 Awaiting Information | Info Received                   | L3 Information Received | Request Information |

      | L3 Investigator Nordea Bank Shanghai | sanction        | L3 Pending              | Freeze                          | L3 Frozen               | Freeze              |
      | L3 Investigator Nordea Bank Shanghai | sanction        | L3 Pending              | Request Review                  | L3 Review Requested     | Cancel              |
      | L3 Investigator Nordea Bank Shanghai | sanction        | L3 Pending              | Request Advice                  | L3 Awaiting Advice      | Request Advice      |
      | L3 Investigator Nordea Bank Shanghai | sanction        | L3 Pending              | Release                         | L3 Released             | Pass                |
      | L3 Investigator Nordea Bank Shanghai | sanction        | L3 Awaiting Information | Info Received                   | L3 Information Received | Request Information |
      | L3 Investigator Nordea Bank Shanghai | fraud           | L3 Awaiting Advice      | Advice Received                 | L3 Advice Received      | Request Advice      |
      | L3 Investigator Nordea Bank Shanghai | fraud           | L3 Pending              | Seize                           | L3 Seized               | Seize               |
      | L3 Investigator Nordea Bank Shanghai | fraud           | L3 Pending              | Request Transaction Information | L3 Awaiting Information | Request Information |
      | L3 Investigator Nordea Bank Shanghai | fraud           | L3 Pending              | Cancel                          | L3 Cancelled            | Cancel              |

  @ignore
    @20-70
    @P2
    @WLM
    @Sepa
    @Permissions
    @TssLevel3
    @Workflows
    @WorkflowLevel3
    @Positive
    @ChangingStatus
    @EBE000320-1620
  Scenario Outline: 20-70 Verify that a user with the <User Role> role can perform the Confirm Review action on level 3 alert
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Type/Sub-Type          | Filtering Transactions |
      | Data Source            | SWIFT_MX               |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Review Requested    |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
    Then I assert that the alert workflow status is "L3 Review Requested" on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                            |
      | L3 Investigator Nordea Bank London   |
      | L3 Investigator Nordea Bank Shanghai |

  @ignore
    @20-71
    @P2
    @WLM
    @Sepa
    @Permissions
    @TssLevel3
    @Workflows
    @WorkflowLevel3
    @Positive
    @ChangingStatus
    @InternationalOrgUnits
    @EBE000320-1620
  Scenario Outline: 20-71 Verify that new alerts from International Units are always set to status L3 Pending
    When I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Single Lookup"
    And I change Data Source to "SWIFT_MX" on Single Lookup screen
    And I provide following values to Datasource fields section on Single Lookup screen
      | organisation | <Organization Unit> |
      | <DS Field>   | <DS Value>          |
    And I process values with storing alerts on Single Lookup screen
    Then I assert that I do not see any error or warning message
    And I assert that at least one alert was created on Single Lookup screen
    When I store ID of the "1" st/nd/rd/th created alert on Single Lookup screen
    Then I assert that alert with already stored ID is in status "L3 Pending" in the database
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value               |
      | Created Between (From) | 01/01/2018          |
      | Data Source            | SWIFT_MX            |
      | Active/Inactive        | Active              |
      | Organization Unit      | <Organization Unit> |
    And I filter the search results by stored alert ID on All Alerts screen
    And I open alert in the "1" row on by clicking on its ID on All Alerts screen
    Then I assert that match outcomes are empty on WLM SEPA Alert Details screen
    And I assert that audit log contains entry with following data on WLM SEPA Alert Details Screen
      | Comment                              | Performed By   | From Status | To Status  | Reason   |
      | 'Automatic escalation to L3 Pending' | admin lastname | L1 New      | L3 Pending | Escalate |
    And I assert that alerts from following Units are available only in 'L3' statuses in the database
      | <Organization Unit> |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                            | Organization Unit    | DS Field         | DS Value          |
      | L3 Investigator Nordea Bank London   | Nordea Bank London   | debtor_name      | Robert Mugabe     |
      | L3 Trainee Nordea Bank London        | Nordea Bank London   | creditor_account | US991111200000001 |
      | L3 Investigator Nordea Bank Shanghai | Nordea Bank Shanghai | debtor_name      | Robert Mugabe     |
      | L3 Trainee Nordea Bank Shanghai      | Nordea Bank Shanghai | creditor_account | US991111200000001 |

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
      | field           | value        |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Message ID      | <Message ID> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide following outcomes: "<Selected Outcomes>" with comment "AutoTest"
    And I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
    Then I assert that the "<Warning>" warning is displayed on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Action                          | User Role                             | Status     | Message ID               | Selected Outcomes                                               | Required Outcome    | Warning                                                                                                       | Matches     |
      | Escalate                        | TSS L1 Investigator NO group          | L1 New     | VALID_L1-N_SANC-2_NO_01  | NSI - Vessel not Individual, NSI - Individual mismatch          | Escalate to L2      | NORDWLM004 - Action cannot be performed because none of Matches have 'Escalate to L2' Outcome added.          | 2 Sanctions |
      | Escalate                        | TSS L2 Investigator NO group          | L2 Pending | VALID_L2-P_SANC-2_NO_01  | Pass - Permissible Sectoral, Pass - False Positive              | Escalate to L3      | NORDWLM003 - Action cannot be performed because none of Matches have the 'Escalate to L3' Outcome added.      | 2 Sanctions |
      | Request Transaction Information | TSS L2 Investigator NO group          | L2 Pending | VALID_L2-P_SANC-2_NO_02  | Pass - Permissible Sectoral, Pass - False Positive              | Request Information | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. | 2 Sanctions |
      | Request Transaction Information | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-2_NO_01  | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Request Information | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. | 2 Sanctions |
      | Request Advice                  | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-2_NO_02  | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Request Advice      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added.      | 2 Sanctions |
      | Cancel                          | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-2_NO_03  | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Sanctions: Cancel   | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added.              | 2 Sanctions |
      | Freeze                          | TSS L3 Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-2_NO_04  | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Sanctions: Freeze   | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added.              | 2 Sanctions |
      | Seize                           | TSS L3 Fraud Investigator NO group    | L3 Pending | VALID_L3-P_FRAUD-2_NO_01 | Fraud: Pass - False Positive, Fraud: Cancel - Fraud Concern     | Fraud: Seize        | NORDWLM013 - Action cannot be performed because none of Matches have the 'Seize' Outcome added.               | 2 Fraud     |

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
      | field           | value        |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Message ID      | <Message ID> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "<Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "624689" on the WLM SEPA RT Alert Details screen
    And I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
    Then I assert that the "NORDWLM001 - Action cannot be performed because not all Matches have Outcomes added." warning is displayed on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Action         | User Role                                 | Status     | Message ID              | Outcome                          |
      | Escalate       | TSS L1 Investigator NO group              | L1 New     | VALID_L1-N_SANC-2_NO_02 | Escalate to L2                   |
      | Request Review | TSS L1 Investigator NO group              | L1 New     | VALID_L1-N_SANC-2_NO_03 | NSI - Vessel not Individual      |
      | Release        | TSS L1 Investigator NO group              | L1 New     | VALID_L1-N_SANC-2_NO_04 | NSI - Vessel not Individual      |
      | Release        | International Units Investigator CN group | L3 Pending | VALID_L3-P_SANC-2_CN_01 | Sanctions: Pass - False Positive |
      | Release        | International Units Investigator GB group | L3 Pending | VALID_L3-P_SANC-2_GB_01 | Sanctions: Pass - False Positive |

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
      | field           | value        |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Message ID      | <Message ID> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "<Correct Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 1>" on the WLM SEPA RT Alert Details screen
    And I provide an outcome: "<Blocking Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 2>" on the WLM SEPA RT Alert Details screen
    And I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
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
      | field           | value        |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Message ID      | <Message ID> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "<Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID>" on the WLM SEPA RT Alert Details screen
    And I confirm the review for the first match in the All Matches table on the WLM SEPA RT Alert Details screen
    And I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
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
      | field           | value            |
      | Active/Inactive | Active           |
      | Status          | <Initial Status> |
      | Message ID      | <Message ID>     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide following outcomes: "<1st Inv Outcomes>" with comment "AutoTest"
    And I perform the "<1st Inv Action>" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Final Status>" on the WLM SEPA RT Alert Details screen
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "<2nd Investigator>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value          |
      | Active/Inactive | Active         |
      | Status          | <Final Status> |
      | Message ID      | <Message ID>   |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "<2nd Inv Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "624689" on the WLM SEPA RT Alert Details screen
    And I perform the "<2nd Inv Action>" key action on the WLM SEPA RT Alert Details screen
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
      | field           | value        |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Message ID      | <Message ID> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide an outcome: "<1st Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 1>" on the WLM SEPA RT Alert Details screen
    And I provide an outcome: "<2nd Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 2>" on the WLM SEPA RT Alert Details screen
    Then I assert that the "NORDWLM007 - You are not a member of the group related to chosen outcome type (Sanctions/Fraud)" warning is displayed on the WLM SEPA RT Alert Details screen
    When I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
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
  Scenario Outline: 20-78 Verify that the <Action> action cannot be performed if a Sanctions match has a <Sanctions Outcome> outcome and a Fraud match has a <Fraud Outcome> outcome (status: <Status>, matches: 1 Sanctions and 1 Fraud, 4-eyes: Off)
    When I log into NetReveal as "<1st Investigator>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value         |
      | Active/Inactive | Active        |
      | Status          | <Status>      |
      | Message ID      | `<Message ID> |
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
    And I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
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
  Scenario Outline: 20-79 Verify that the <Action> action can be performed if a Sanctions match has a <Sanctions Outcome> outcome and a Fraud match has a <Fraud Outcome> outcome (<Status Before> -> <Status After>, matches: 1 Sanctions and 1 Fraud, 4-eyes: Off)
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
    And I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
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
    And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L2 Pending" on the WLM SEPA RT Alert Details screen
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "TSS L2 Investigator NO group"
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
    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L2 Released" on the WLM SEPA RT Alert Details screen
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
    And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L3 Pending" on the WLM SEPA RT Alert Details screen
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "TSS L3 Sanction Investigator NO group"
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
    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L3 Released" on the WLM SEPA RT Alert Details screen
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
    And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L2 Pending" on the WLM SEPA RT Alert Details screen
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "TSS L2 Investigator NO group"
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
    And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L3 Pending" on the WLM SEPA RT Alert Details screen
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "TSS L3 Sanction Investigator NO group"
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
    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L3 Released" on the WLM SEPA RT Alert Details screen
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
    And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L2 Pending" on the WLM SEPA RT Alert Details screen
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "TSS L2 Investigator NO group"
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
    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L2 Released" on the WLM SEPA RT Alert Details screen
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
    And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L2 Pending" on the WLM SEPA RT Alert Details screen
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "TSS L2 Investigator NO group"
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
    And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L3 Pending" on the WLM SEPA RT Alert Details screen
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "TSS L3 Sanction Investigator NO group"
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
    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L3 Released" on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out
      | TSS L1 Investigator EE group          | L1 Review Requested | NSI - Vessel not Individual      | tss_g_sanc_ent_bic6 | Sanctions |
      | TSS L2 Investigator EE group          | L2 Review Requested | Pass - Permissible Sectoral      | tss_g_sanc_ent_bic6 | Sanctions |
      | TSS L3 Sanction Investigator EE group | L3 Review Requested | Sanctions: Pass - False Positive | tss_g_sanc_ent_bic6 | Sanctions |
      | TSS L3 Fraud Investigator EE group    | L3 Review Requested | Fraud: Pass - False Positive     | tss_g_fraud_iban    | Fraud     |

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
      | Message ID    | %<Msg Id>              |
      | Msg ID Filter | <Msg ID filter>        |
    And I open the first alert from the search results list on All Alerts screen
    Then I assert that following data is in All Matches section on Alert Details screen "<All Matches Data>"
    And I am on Main Menu
    And I log out

    @EBE000320-2926Regression
    Examples:
      | Msg Id                | All Matches Data                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
      | EBE000320-2511#001#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | EBE000320-2511#001#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | EBE000320-2511#001#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | EBE000320-2511#003#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | EBE000320-2511#003#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | EBE000320-2511#003#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | EBE000320-2511#004#p4 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match &g…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Halkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Alexander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galk…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Oleksandr Galkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}] |
      | EBE000320-2511#004#p3 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match &g…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Halkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Alexander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galk…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Oleksandr Galkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}] |
      | EBE000320-2511#004#p8 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match &g…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Halkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Alexander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galk…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Oleksandr Galkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}] |
      | EBE000320-2511#005#p4 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Alexandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Te…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr V Halkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin F…', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
      | EBE000320-2511#005#p3 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Alexandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Te…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr V Halkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin F…', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
      | EBE000320-2511#005#p8 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Alexandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Te…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr V Halkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin F…', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
      | EBE000320-2511#006#p4 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafá Tlas creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tlass Tala…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa T Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                     |
      | EBE000320-2511#006#p3 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafá Tlas creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tlass Tala…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa T Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                     |
      | EBE000320-2511#006#p8 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafá Tlas creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tlass Tala…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa T Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                     |
      | EBE000320-2511#008#p4 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | EBE000320-2511#008#p3 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | EBE000320-2511#008#p8 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | EBE000320-2511#009#p4 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | EBE000320-2511#009#p3 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | EBE000320-2511#009#p8 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | EBE000320-2511#010#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Ports', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal-300', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
      | EBE000320-2511#010#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Ports', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal-300', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
      | EBE000320-2511#010#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Ports', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal-300', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
      | EBE000320-2511#011#p4 | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA-C', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Novorossiya', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | EBE000320-2511#011#p3 | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA-C', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Novorossiya', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | EBE000320-2511#011#p8 | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA-C', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Novorossiya', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | EBE000320-2511#012#p4 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA-02791', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | EBE000320-2511#012#p3 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA-02791', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | EBE000320-2511#012#p8 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA-02791', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | EBE000320-2511#013#p4 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% VQ-BTG', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | EBE000320-2511#013#p3 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% VQ-BTG', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | EBE000320-2511#013#p8 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% VQ-BTG', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | EBE000320-2511#014#p4 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot-02', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
      | EBE000320-2511#014#p3 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot-02', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
      | EBE000320-2511#014#p8 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot-02', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
      | EBE000320-2511#015#p4 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Jebel Amilah', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
      | EBE000320-2511#015#p3 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Jebel Amilah', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
      | EBE000320-2511#015#p8 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Jebel Amilah', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |

    @EBE000320-3059
    Examples:
      | Msg Id | Msg ID filter              | All Matches Data                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      |        | EBE000320-3059_pacs003#001 | [{'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'},  {'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}] |
      |        | EBE000320-3059_pacs004#001 | [{'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'},  {'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}] |
      |        | EBE000320-3059_pacs008#001 | [{'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'},  {'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}] |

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
      | Message ID    | %<Msg Id>              |
      | Msg ID Filter | <Msg ID filter>        |
    And I open the first alert from the search results list on All Alerts screen
    Then I assert that following data is in All Matches section on Alert Details screen "<All Matches Data>"
    And I am on Main Menu
    And I log out

    @EBE000320-2926Regression
    Examples:
      | Msg Id                | All Matches Data                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
      | EBE000320-2511#001#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | EBE000320-2511#001#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | EBE000320-2511#001#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | EBE000320-2511#002#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
      | EBE000320-2511#002#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
      | EBE000320-2511#002#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
      | EBE000320-2511#003#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | EBE000320-2511#003#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | EBE000320-2511#003#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | EBE000320-2511#005#p4 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr Halkin…', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | EBE000320-2511#005#p3 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr Halkin…', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | EBE000320-2511#005#p8 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr Halkin…', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | EBE000320-2511#006#p4 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlas creditor_name = Mustafa …', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlas Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass Tala creditor_…', 'Outcome Comment': ''}]                                                        |
      | EBE000320-2511#006#p3 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlas creditor_name = Mustafa …', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlas Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass Tala creditor_…', 'Outcome Comment': ''}]                                                        |
      | EBE000320-2511#006#p8 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlas creditor_name = Mustafa …', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlas Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass Tala creditor_…', 'Outcome Comment': ''}]                                                        |
      | EBE000320-2511#007#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}] |
      | EBE000320-2511#007#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}] |
      | EBE000320-2511#007#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}] |
      | EBE000320-2511#008#p4 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | EBE000320-2511#008#p3 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | EBE000320-2511#008#p8 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | EBE000320-2511#009#p4 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | EBE000320-2511#009#p3 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | EBE000320-2511#009#p8 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | EBE000320-2511#010#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Sea Ports', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal 300', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | EBE000320-2511#010#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Sea Ports', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal 300', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | EBE000320-2511#010#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Sea Ports', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal 300', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | EBE000320-2511#011#p4 | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA C', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Hromadskyy rukh Novorosiya', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                        |
      | EBE000320-2511#011#p3 | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA C', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Hromadskyy rukh Novorosiya', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                        |
      | EBE000320-2511#011#p8 | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA C', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Hromadskyy rukh Novorosiya', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                        |
      | EBE000320-2511#012#p4 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA 02791', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | EBE000320-2511#012#p3 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA 02791', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | EBE000320-2511#012#p8 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA 02791', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | EBE000320-2511#013#p4 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTG', 'Outcome Comment': ''}, {'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTS', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                            |
      | EBE000320-2511#013#p3 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTG', 'Outcome Comment': ''}, {'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTS', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                            |
      | EBE000320-2511#013#p8 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTG', 'Outcome Comment': ''}, {'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTS', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                            |
      | EBE000320-2511#014#p4 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot 02', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | EBE000320-2511#014#p3 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot 02', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | EBE000320-2511#014#p8 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot 02', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | EBE000320-2511#015#p4 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Djebel Amilah', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | EBE000320-2511#015#p3 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Djebel Amilah', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | EBE000320-2511#015#p8 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Djebel Amilah', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |

    @EBE000320-3059
    Examples:
      | Msg Id | Msg ID filter              | All Matches Data                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      |        | EBE000320-3059_pacs003#001 | [{'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}] |
      |        | EBE000320-3059_pacs004#001 | [{'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}] |
      |        | EBE000320-3059_pacs008#001 | [{'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}] |

  @ignore
    @20-87
    @P2
    @WLM
    @Sepa
    @EBE000320-2511
    @EBE000320-3252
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
      | Message ID    | %<Msg Id>              |
    And I open the first alert from the search results list on All Alerts screen
    And I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that there are following audit log comments: "<Comments>"
    And I am on Main Menu
    And I log out

    Examples:
      | Msg Id                | Comments                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | EBE000320-2511#001#p8 | Not presented for review - substring match: creditor_name = "Robert Mugabe Gabriel Mugabe" matched FACTIVA PFA UID 207763: Robert Mugabe (100.0 %),Not presented for review - substring match: creditor_name = "Robert Mugabe Gabriel Mugabe" matched FACTIVA PFA UID 207763: Gabriel Mugabe (100.0 %),Not presented for review - substring match: creditor_name = "Robert Mugabe Gabriel Mugabe" matched FACTIVA PFA UID 207763: Robert G Mugabe (92.3 %)                                                                |
      | EBE000320-2511#007#p4 | Not presented for review - duplicate match: creditor_name = "Sahib Hottak" matched FACTIVA PFA UID 40691: Sahib Hottak (100.0 %),Not presented for review - duplicate match: ultimate_creditor_name = "Sahib Hottak" matched FACTIVA PFA UID 40691: Sahib Hottak (100.0 %)                                                                                                                                                                                                                                                |
      | EBE000320-2511#004#p3 | Not presented for review - lower percentage match: creditor_name = "Aleksandr Viktorovich Galkin" matched FACTIVA PFA UID 949637: Oleksander Viktorovych Galkin (88.9 %),Not presented for review - lower percentage match: creditor_name = "Aleksandr Viktorovich Galkin" matched FACTIVA PFA UID 949637: Oleksander Viktorovych Halkin (85.2 %),Not presented for review - lower percentage match: creditor_name = "Aleksandr Viktorovich Galkin" matched FACTIVA PFA UID 949637: Oleksandr Viktorovych Galkin (92.3 %) |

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
      | Msg Id                | Receiver BIC | Sender BIC  | MT                | Value Date | Amount  | Currency | I/O |
      | EBE000320-2431#001#p3 | RECEGBXXXXX  | AAAAGBXXXXX | FIToFICstmrCdtTrf | 10/09/2020 | 100,000 | EUR      | O   |
      | EBE000320-2431#002#p4 | RECEGBXXXXX  | AAAAGBXXXXX | PmtRtr            | 10/09/2020 | 10,000  | EUR      | O   |
      | EBE000320-2431#003#p8 | RECEGBXXXXX  | AAAAGBXXXXX | FIToFICstmrCdtTrf | 10/09/2020 | 100,000 | EUR      | O   |
      | EBE000320-2431#004#p3 | AAAAGBXXXXX  | SENDGBXXXXX | FIToFICstmrCdtTrf | 10/09/2020 | 100,000 | EUR      | I   |
      | EBE000320-2431#005#p4 | AAAAGBXXXXX  | SENDGBXXXXX | PmtRtr            | 10/09/2020 | 10,000  | EUR      | I   |
      | EBE000320-2431#006#p8 | AAAAGBXXXXX  | SENDGBXXXXX | FIToFICstmrCdtTrf | 10/09/2020 | 100,000 | EUR      | I   |

  @ignore
    @20-89
    @P2
    @WLM
    @Sepa
    @Screens
    @Positive
    @EBE000320-2547
  Scenario Outline: 20-89 Verify that Pacs.008 Cross Border Outbound Message containing sanctioned data generate separate matches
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
    And I open the "All Matches" tab on the WLM SEPA RT Alert Details screen
    Then I assert that in "Check Name" column I can see "<Check name>" values in All Matches tab on the WLM SEPA RT Alert Details screen
    And I assert that in "Match Data" column I can see "<Match data>" values in All Matches tab on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Msg Id     | Check name                                                                                                                                                                                                                | Match data                                                                                                                                                                                                                                                                                                                                 |
      | TEST2547#1 | Remittance Information Unstructured against Global Sanctions Ship MMSI, Remittance Information Unstructured against Global Sanctions Ship MMSI, Remittance Information Unstructured against Global Sanctions Aircraft MSN | remittance_information_unstructured = 209511000abcd 215000818abcd Concatenated Free Text Match >= 95% 215000818, remittance_information_unstructured = 209511000abcd 215000818abcd Concatenated Free Text Match >= 95% 209511000, remittance_information_unstructured = 209511000abcd 215000818abcd Concatenated Free Text Match >= 95% 20 |
      | TEST2547#2 | Remittance Information Unstructured against Global Sanctions Aircraft MSN, Remittance Information Unstructured against Global Sanctions Aircraft MSN                                                                      | remittance_information_unstructured = 031abcd 22670abcd Concatenated Free Text Match >= 95% 031, remittance_information_unstructured = 031abcd 22670abcd Concatenated Free Text Match >= 95% 22670                                                                                                                                         |

  @ignore
    @20-90
    @P2
    @WLM
    @Sepa
    @Screens
    @Positive
  Scenario Outline: 20-90 Verify that user with <User Role> role is able to confirm review for all matches
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                  |
      | Alert Source    | Real Time              |
      | Type/Sub-Type   | Filtering Transactions |
      | Active/Inactive | Active                 |
      | Status          | <Alert Status>         |
      | Message ID      | <Msg Id>               |
    Then I assert that I see at least one alert in Matching Alerts section on All Alerts screen
    When I open the first not locked alert from the search results list on All Alerts screen
    Then I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-3014
    Examples:
      | User Role                    | View                         | Alert Status        | Msg Id                   |
      | qa_l3_sanctions_investigator | Watch List Manager Sanctions | L3 Review Requested | 3014_3015_loc_matches_dk |
    @EBE000320-3014Regression
    Examples:
      | User Role                    | View                         | Alert Status        | Msg Id                 |
      | qa_l3_sanctions_investigator | Watch List Manager Sanctions | L3 Review Requested | 3014_no_loc_matches_dk |
      | qa_l3_fraud_investigator     | Watch List Manager Fraud     | L3 Review Requested | 3014_fraud_matches_dk  |


  @ignore
    @20-91
    @P2
    @WLM
    @SingleLookup
    @EBE000320-2926
  Scenario Outline: 20-91 Verify that matches present in alert details but they are suppressed (Single Lookup):
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Single Lookup"
    And I change Data Source to "SWIFT_MX" on Single Lookup screen
    And I enter following values to datasource fields on Single Lookup screen: "<Fields:Values>"
    And I process values with storing alerts on Single Lookup screen
    And I open generated alert on Single Lookup screen
    Then I assert that following data is in All Matches section on Alert Details screen "<All Matches Data>"
    And I am on Main Menu
    And I log out

    Examples:
      | Fields:Values                                                                                         | All Matches Data                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | organisation:Nordea Bank Denmark,creditor_name:Robert Mugabe Gabriel Mugabe                           | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | organisation:Nordea Bank Denmark,creditor_name:Robert Mugabe Gabriel                                  | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | organisation:Nordea Bank London,creditor_name:Aleksandr Viktorovich Galkin                            | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorov…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Halkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Alexander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Mat…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Oleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}] |
      | organisation:Nordea Bank London,creditor_name:Aleksandr Galkin Oleksandr Halkin                       | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Alexandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 8…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr V Halkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match &…', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | organisation:Nordea Bank London,creditor_name:Mustafa Tlass Tala                                      | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafá Tlas creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tlass Tala', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa T Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                    |
      | organisation:Nordea Bank Denmark,creditor_address_line:Robert Mugabe Gabriel                          | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | organisation:Nordea Bank Denmark,creditor_address_line:Robert Mugabe                                  | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
      | organisation:Nordea Bank Denmark,creditor_name:Crimean Sea Ports,creditor_address_line:Yamal 300      | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Ports', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal-300', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | organisation:Nordea Bank London,creditor_name:IBDA C,creditor_address_line:Hromadskyy rukh Novorosiya | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA-C', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Novorossiya', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | organisation:Nordea Bank Denmark,remittance_additional_information:RA 02791                           | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA-02791', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
      | organisation:Nordea Bank London,remittance_additional_information:Orenair VQ-BTG                      | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% VQ-BTG', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
      | organisation:Nordea Bank Denmark,remittance_additional_information:Transflot 02                       | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot-02', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | organisation:Nordea Bank London,remittance_additional_information:Djebel Amilah                       | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Jebel Amilah', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |

  @ignore
    @20-92
    @P2
    @WLM
    @Sepa
    @EBE000320-2926
  Scenario Outline: 20-92 Verify that matches present in alert details and are not suppressed (Single Lookup):
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Single Lookup"
    And I change Data Source to "SWIFT_MX" on Single Lookup screen
    And I enter following values to datasource fields on Single Lookup screen: "<Fields:Values>"
    And I process values with storing alerts on Single Lookup screen
    And I open generated alert on Single Lookup screen
    Then I assert that following data is in All Matches section on Alert Details screen "<All Matches Data>"
    And I am on Main Menu
    And I log out

    Examples:
      | Fields:Values                                                                                         | All Matches Data                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
      | organisation:Nordea Bank Denmark,creditor_name:Robert Mugabe Gabriel Mugabe                           | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | organisation:Nordea Bank Denmark,creditor_name:Sahib Hottak                                           | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
      | organisation:Nordea Bank Denmark,creditor_name:Robert Mugabe Gabriel                                  | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | organisation:Nordea Bank London,creditor_name:Aleksandr Galkin Oleksandr Halkin                       | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr Halkin', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | organisation:Nordea Bank London,creditor_name:Mustafa Tlass Tala                                      | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlas Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass Tala creditor_name = Mustafa T…', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlas creditor_name = Mustafa Tlass Tala Free …', 'Outcome Comment': ''}]                        |
      | organisation:Nordea Bank Denmark,creditor_name:Sahib Hottak,ultimate_creditor_name:Sahib Hottak       | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}] |
      | organisation:Nordea Bank Denmark,creditor_address_line:Robert Mugabe Gabriel                          | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | organisation:Nordea Bank Denmark,creditor_address_line:Robert Mugabe                                  | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | organisation:Nordea Bank Denmark,creditor_name:Crimean Sea Ports,creditor_address_line:Yamal 300      | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Sea Ports', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal 300', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | organisation:Nordea Bank London,creditor_name:IBDA C,creditor_address_line:Hromadskyy rukh Novorosiya | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA C', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Hromadskyy rukh Novorosiya', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                        |
      | organisation:Nordea Bank Denmark,remittance_additional_information:RA 02791                           | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA 02791', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | organisation:Nordea Bank London,remittance_additional_information:Orenair VQ-BTG                      | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTG', 'Outcome Comment': ''}, {'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTS', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                            |
      | organisation:Nordea Bank Denmark,remittance_additional_information:Transflot 02                       | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot 02', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | organisation:Nordea Bank London,remittance_additional_information:Djebel Amilah                       | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Djebel Amilah', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |

  @20-93
    @ignore
    @P3
    @Functional
    @Positive
    @AML
    @Screens
    @Visibility
  Scenario Outline: 20-93 Verify that the "<Section>" section is present on the <Alert Source> AML Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2018     |
      | Type/Sub-Type          | AML            |
      | Alert Source           | <Alert Source> |
      | Active/Inactive        | Active         |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "<Screen ID>"
    And I assert that "<Section>" section is present on Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-3010
    Examples:
      | Section               | Alert Source | Screen ID                     |
      | Historical AML Alerts | SM           | AMLNORD__iAlertDetails_SM_v45 |
      | Historical AML Alerts | MANUAL       | AML__iAlertDetails_Manual_v32 |

  @20-94
    @ignore
    @P3
    @Functional
    @Positive
    @AML
    @Screens
    @Visibility
    @EBE000320-3010
  Scenario Outline: 20-94 Verify that only required columns are present in the Historical AML Alerts section on the <Alert Source> AML Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2018     |
      | Type/Sub-Type          | AML            |
      | Alert Source           | <Alert Source> |
      | Active/Inactive        | Active         |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "<Screen ID>"
    And I assert that only the following columns are present in the Historical AML Alerts table on the AML Alert Details screen:
      | Alert Identifier |
      | Description      |
      | Age in days      |
      | Priority         |
      | Status           |
      | Case ID          |
      | Case Name        |
      | Comment          |
    And I am on Main Menu
    And I log out

    Examples:
      | Alert Source | Screen ID                     |
      | SM           | AMLNORD__iAlertDetails_SM_v45 |
      | MANUAL       | AML__iAlertDetails_Manual_v32 |

  @ignore
    @20-95
    @P2
    @WLM
    @Sepa
    @EBE000320-3252
  Scenario Outline: 20-95 Verify that audit log doesn't contains <cm> tags
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I provide and submit a search criteria on All Alerts screen:
      | field         | value                  |
      | Alert Source  | Real Time              |
      | Type/Sub-Type | Filtering Transactions |
      | Message ID    | %<Message ID>          |
    And I open the first alert from the search results list on All Alerts screen
    And I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that none of the comments contain "<cm>" on WLM SEPA RT Alert Details screen
    And I assert that none of the comments contain "</cm>" on WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Message ID            |
      | EBE000320-2511#001#p3 |
      | EBE000320-2511#002#p3 |
      | EBE000320-2511#003#p4 |
      | EBE000320-2511#004#p4 |
      | EBE000320-2511#005#p4 |
      | EBE000320-2511#006#p8 |
      | EBE000320-2511#007#p8 |
      | EBE000320-2511#008#p8 |
      | EBE000320-2511#009#p4 |
      | EBE000320-2511#010#p4 |
      | EBE000320-2511#011#p4 |
      | EBE000320-2511#012#p4 |
      | EBE000320-2511#013#p8 |
      | EBE000320-2511#014#p4 |
      | EBE000320-2511#015#p3 |

  @20-96
    @ignore
    @P3
    @Functional
    @Positive
    @AML
    @Screens
    @Visibility
  Scenario Outline: 20-96 Verify that correct alert values are present in the Historical AML Alerts section on the <Alert Source> AML Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field    | value      |
      | Alert ID | <Alert ID> |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "<Screen ID>"
    And I assert that correct alert values are present in the Historical AML Alerts table on the AML Alert Details screen:
      | Alert Identifier   | Description   | Age in days   | Priority   | Status   | Case ID   | Case Name   | Comment   |
      | <Alert Identifier> | <Description> | <Age In Days> | <Priority> | <Status> | <Case ID> | <Case Name> | <Comment> |
    And I am on Main Menu
    And I log out

    @EBE000320-3010
    Examples:
      | Alert ID       | Alert Source | Screen ID                     | Alert Identifier | Description      | Age In Days | Priority | Status | Case ID    | Case Name           | Comment                                |
      | A2021021922340 | SM           | AMLNORD__iAlertDetails_SM_v45 | A2102139944      | Historical alert | 0           | Medium   | Linked | C210201456 | Historical case 123 | Copying Entity Link from Alert to Case |
      | A2102022363    | MANUAL       | AML__iAlertDetails_Manual_v32 | A2102139944      | Historical alert | 0           | Medium   | Linked | C210201456 | Historical case 123 | Copying Entity Link from Alert to Case |

  @20-97
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 20-97 Verify that the "<User>" user cannot see the "<Action>" action button under the "<Tab>" tab on the <Alert Source> AML Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2018     |
      | Type/Sub-Type          | AML            |
      | Alert Source           | <Alert Source> |
      | Active/Inactive        | Active         |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click on tab with label: "<Tab>"
    Then I assert that I cannot see the "<Action>" action button on the AML Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Alert Source | Tab                       | Action                                               |
      | AML Read-Only Nordea Bank group | MANUAL       | Notes                     | Add Note to Alert                                    |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Send notification                                    |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Send Email                                           |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Create new task and associate with selected alert(s) |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Link alert(s) to a new case                          |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Link selected alert(s) to the current case           |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Link alert(s) to an existing case                    |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Assign                                               |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Key Actions                                          |
      | AML Read-Only Nordea Bank group | SM           | Subject Details           | Add Note                                             |
      | AML Read-Only Nordea Bank group | SM           | Customer Accounts         | Link selected account(s) to the current case         |
      | AML Read-Only Nordea Bank group | SM           | Customer Accounts         | Link selected account(s) to the current alert        |
      | AML Read-Only Nordea Bank group | SM           | Contributing Transactions | Create a new case on selected Transaction(s)         |
      | AML Read-Only Nordea Bank group | SM           | Contributing Transactions | Link selected Transaction(s) to the current case     |
      | AML Read-Only Nordea Bank group | SM           | Contributing Transactions | Link selected Transaction(s) to an existing case     |
      | AML Read-Only Nordea Bank group | SM           | Contributing Transactions | Create a new alert on selected Transaction(s)        |
      | AML Read-Only Nordea Bank group | SM           | Contributing Transactions | Link transaction(s) to current alert                 |
      | AML Read-Only Nordea Bank group | SM           | Notes                     | Add Note to Alert                                    |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Send notification                                    |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Send Email                                           |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Create new task and associate with selected alert(s) |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Link alert(s) to a new case                          |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Link selected alert(s) to the current case           |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Link alert(s) to an existing case                    |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Assign                                               |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Key Actions                                          |
      | AML Read-Only Nordea Bank group | SM           | Cross Filter View         | Create a new case on selected Transaction(s)         |
      | AML Read-Only Nordea Bank group | SM           | Cross Filter View         | Link selected Transaction(s) to the current case     |
      | AML Read-Only Nordea Bank group | SM           | Cross Filter View         | Link selected Transaction(s) to an existing case     |
      | AML Read-Only Nordea Bank group | SM           | Cross Filter View         | Create a new alert on selected Transaction(s)        |
      | AML Read-Only Nordea Bank group | SM           | Cross Filter View         | Link transaction(s) to current alert                 |
      | AML Read-Only Nordea Bank group | SM           | List View                 | Create a new case on selected Transaction(s)         |
      | AML Read-Only Nordea Bank group | SM           | List View                 | Link selected Transaction(s) to the current case     |
      | AML Read-Only Nordea Bank group | SM           | List View                 | Link selected Transaction(s) to an existing case     |
      | AML Read-Only Nordea Bank group | SM           | List View                 | Create a new alert on selected Transaction(s)        |

  @20-98
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @AddNoteAction
    @ActionUnavailable
  Scenario Outline: 20-98 Verify that the "<User>" user cannot perform the "Add Note" action under the "AML Alerts" tab on the <Alert Source> AML Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field    | value      |
      | Alert ID | <Alert ID> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click on tab with label: "AML Alerts"
    And I select the first alert under the AML Alerts tab on the AML Alert Details screen
    And I click button with description: "Add note"
    Then I assert that I cannot see the Save button in the Add Note pop-up window on the AML Alert Details screen
    And I click on the Cancel button in the Add Note pop-up window on the AML Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Alert ID       | Alert Source |
      | AML Read-Only Nordea Bank group | A2021042726923 | SM           |
      | AML Read-Only Nordea Bank group | A2104026930    | MANUAL       |

  @20-99
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @SaveAction
    @ActionUnavailable
  Scenario Outline: 20-99 Verify that the "<User>" user cannot save alert's details under the "Alert Management" tab on the SM AML Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Alert Source           | SM         |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click on tab with label: "Alert Management"
    Then I assert that I cannot save the alert's details on the SM AML Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @20-100
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @FalsePositiveAction
    @ActionUnavailable
  Scenario Outline: 20-100 Verify that the "<User>" user cannot perform the "False Positive" action on the SM AML Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Alert Source           | SM         |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I select the first match in the Alert Detection table on the SM AML Alert Details screen
    And I click button with label: "False Positive"
    Then I assert that I cannot see the Save button in the False Positive pop-up window on the SM AML Alert Details screen
    And I click on the Cancel button in the False Positive pop-up window on the SM AML Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @20-101
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @SaveAction
    @ActionUnavailable
  Scenario Outline: 20-101 Verify that the "<User>" user cannot save a comment in the "Invest. Comment" section on the SM AML Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Alert Source           | SM         |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I cannot see the Save button in the Invest Comment section on the SM AML Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @20-102
    @ignore
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @Permissions
    @Workflows
    @ChangingStatus
  Scenario Outline: 20-102 Verify that the "<User>" user can perform the "Disprove" action on the WLM SEPA Batch Alert Details screen (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: Off)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
      | Message ID no prefix   | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "Disprove" key action on the WLM SEPA Batch Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA Batch Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4044
    Examples:
      | User                                  | Status Before           | Status After | Outcome                          | Message ID | Check Reason        | Match Type |
      | TSS L1 Investigator NO group          | L1 New                  | L1 Disproved | NSI - Vessel not Individual      | %L1-N%     | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L2 Investigator NO group          | L2 Pending              | L2 Disproved | Pass - Permissible Sectoral      | %L2-P%     | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L2 Investigator NO group          | L2 Awaiting Information | L2 Disproved | Pass - Permissible Sectoral      | %L2-AI%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L2 Investigator NO group          | L2 Information Received | L2 Disproved | Pass - Permissible Sectoral      | %L2-IR%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Disproved | Sanctions: Pass - False Positive | %L3-P%     | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Disproved | Sanctions: Pass - False Positive | %L3-AI%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Disproved | Sanctions: Pass - False Positive | %L3-IR%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Disproved | Sanctions: Pass - False Positive | %L3-AR%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Disproved | Fraud: Pass - False Positive     | %L3-P%     | tss_g_fraud_iban    | Fraud      |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Disproved | Fraud: Pass - False Positive     | %L3-AI%    | tss_g_fraud_iban    | Fraud      |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Disproved | Fraud: Pass - False Positive     | %L3-IR%    | tss_g_fraud_iban    | Fraud      |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Disproved | Fraud: Pass - False Positive     | %L3-AR%    | tss_g_fraud_iban    | Fraud      |

  @20-103
    @ignore
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @Permissions
    @Workflows
    @ChangingStatus
  Scenario Outline: 20-103 Verify that the "<User>" user can perform the "Disprove" action on the WLM SEPA Batch Alert Details screen (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
      | Message ID no prefix   | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review for all matches on the WLM SEPA Batch Alert Details screen
    And I perform the "Disprove" key action on the WLM SEPA Batch Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA Batch Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4044
    Examples:
      | User                                  | Status Before       | Status After | Outcome                          | Message ID | Check Reason        | Match Type | 4-eyes |
      | TSS L1 Investigator NO group          | L1 Review Requested | L1 Disproved | NSI - Vessel not Individual      | %L1-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L2 Investigator NO group          | L2 Review Requested | L2 Disproved | Pass - Permissible Sectoral      | %L2-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested | L3 Disproved | Sanctions: Pass - False Positive | %L3-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested | L3 Disproved | Fraud: Pass - False Positive     | %L3-RR%    | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L1 Investigator NO group          | L1 Review Requested | L1 Disproved | NSI - Vessel not Individual      | %L1-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L2 Investigator NO group          | L2 Review Requested | L2 Disproved | Pass - Permissible Sectoral      | %L2-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested | L3 Disproved | Sanctions: Pass - False Positive | %L3-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested | L3 Disproved | Fraud: Pass - False Positive     | %L3-RR%    | tss_g_fraud_iban    | Fraud      | On     |

  @20-104
    @ignore
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @Permissions
    @Workflows
    @ChangingStatus
  Scenario Outline: 20-104 Verify that the "<User>" user can perform the "Concern" action on the WLM SEPA Batch Alert Details screen (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: Off)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
      | Message ID no prefix   | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "Concern" key action on the WLM SEPA Batch Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA Batch Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4044
    Examples:
      | User                                  | Status Before           | Status After | Outcome                             | Message ID | Check Reason        | Match Type |
      | TSS L3 Sanction Investigator NO group | L3 Pending              | L3 Concern   | Sanctions: Concern - Company Policy | %L3-P%     | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L3 Sanction Investigator NO group | L3 Awaiting Information | L3 Concern   | Sanctions: Concern - Company Policy | %L3-AI%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L3 Sanction Investigator NO group | L3 Information Received | L3 Concern   | Sanctions: Concern - Company Policy | %L3-IR%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L3 Sanction Investigator NO group | L3 Advice Received      | L3 Concern   | Sanctions: Concern - Company Policy | %L3-AR%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | TSS L3 Fraud Investigator NO group    | L3 Pending              | L3 Concern   | Fraud: Concern – Fraud              | %L3-P%     | tss_g_fraud_iban    | Fraud      |
      | TSS L3 Fraud Investigator NO group    | L3 Awaiting Information | L3 Concern   | Fraud: Concern – Fraud              | %L3-AI%    | tss_g_fraud_iban    | Fraud      |
      | TSS L3 Fraud Investigator NO group    | L3 Information Received | L3 Concern   | Fraud: Concern – Fraud              | %L3-IR%    | tss_g_fraud_iban    | Fraud      |
      | TSS L3 Fraud Investigator NO group    | L3 Advice Received      | L3 Concern   | Fraud: Concern – Fraud              | %L3-AR%    | tss_g_fraud_iban    | Fraud      |

  @20-105
    @ignore
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @Permissions
    @Workflows
    @ChangingStatus
  Scenario Outline: 20-105 Verify that the "<User>" user can perform the "Concern" action on the WLM SEPA Batch Alert Details screen (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
      | Message ID no prefix   | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review for all matches on the WLM SEPA Batch Alert Details screen
    And I perform the "Concern" key action on the WLM SEPA Batch Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA Batch Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4044
    Examples:
      | User                                  | Status Before       | Status After | Outcome                             | Message ID | Check Reason        | Match Type | 4-eyes |
      | TSS L3 Sanction Investigator NO group | L3 Review Requested | L3 Concern   | Sanctions: Concern - Company Policy | %L3-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested | L3 Concern   | Fraud: Concern – Fraud              | %L3-RR%    | tss_g_fraud_iban    | Fraud      | Off    |

      | TSS L3 Sanction Investigator NO group | L3 Review Requested | L3 Concern   | Sanctions: Concern - Company Policy | %L3-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | TSS L3 Fraud Investigator NO group    | L3 Review Requested | L3 Concern   | Fraud: Concern – Fraud              | %L3-RR%    | tss_g_fraud_iban    | Fraud      | On     |

  @20-106
    @ignore
    @Functional
    @Negative
    @WLM
    @Sepa
    @Batch
    @Permissions
    @Workflows
    @ActionBlock
    @NotChangingStatus
  Scenario Outline: 20-106 Verify that the "<User>" user cannot perform the "<Action>" action on the WLM SEPA Batch Alert Details screen (From status: <Status Before>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I cannot see the "<Action>" key action button on the WLM SEPA Batch Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4044
    Examples:
      | User                                  | Action   | Status Before           | Check Reason        | 4-eyes |
      | TSS L1 Investigator NO group          | Release  | L1 New                  | tss_g_sanc_ent_bic6 | Off    |
      | TSS L1 Investigator NO group          | Release  | L1 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Investigator NO group          | Release  | L2 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Investigator NO group          | Release  | L2 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Investigator NO group          | Release  | L2 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | TSS L2 Investigator NO group          | Release  | L2 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Release  | L3 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Release  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Release  | L3 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Release  | L3 Advice Received      | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Release  | L3 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Cancel   | L3 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Cancel   | L3 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Cancel   | L3 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Cancel   | L3 Advice Received      | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Cancel   | L3 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Freeze   | L3 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Freeze   | L3 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Freeze   | L3 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Freeze   | L3 Advice Received      | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Sanction Investigator NO group | Freeze   | L3 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | TSS L3 Fraud Investigator NO group    | Release  | L3 Pending              | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Investigator NO group    | Release  | L3 Awaiting Information | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Investigator NO group    | Release  | L3 Information Received | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Investigator NO group    | Release  | L3 Advice Received      | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Investigator NO group    | Release  | L3 Review Requested     | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Investigator NO group    | Cancel   | L3 Pending              | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Investigator NO group    | Cancel   | L3 Awaiting Information | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Investigator NO group    | Cancel   | L3 Information Received | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Investigator NO group    | Cancel   | L3 Advice Received      | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Investigator NO group    | Cancel   | L3 Review Requested     | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Investigator NO group    | Seize    | L3 Pending              | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Investigator NO group    | Seize    | L3 Awaiting Information | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Investigator NO group    | Seize    | L3 Information Received | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Investigator NO group    | Seize    | L3 Advice Received      | tss_g_fraud_iban    | Off    |
      | TSS L3 Fraud Investigator NO group    | Seize    | L3 Review Requested     | tss_g_fraud_iban    | Off    |

      | TSS L1 Investigator NO group          | Disprove | L1 New                  | tss_g_sanc_ent_bic6 | On     |
      | TSS L1 Investigator NO group          | Release  | L1 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Investigator NO group          | Disprove | L2 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Investigator NO group          | Disprove | L2 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Investigator NO group          | Disprove | L2 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L2 Investigator NO group          | Release  | L2 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Disprove | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Disprove | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Disprove | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Disprove | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Concern  | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Concern  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Concern  | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Concern  | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Release  | L3 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Cancel   | L3 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Sanction Investigator NO group | Freeze   | L3 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | TSS L3 Fraud Investigator NO group    | Disprove | L3 Pending              | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Disprove | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Disprove | L3 Information Received | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Disprove | L3 Advice Received      | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Concern  | L3 Pending              | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Concern  | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Concern  | L3 Information Received | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Concern  | L3 Advice Received      | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Release  | L3 Review Requested     | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Cancel   | L3 Review Requested     | tss_g_fraud_iban    | On     |
      | TSS L3 Fraud Investigator NO group    | Seize    | L3 Review Requested     | tss_g_fraud_iban    | On     |

  @20-107
    @ignore
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @Outcomes
    @P3
    @EBE000320-4044
  Scenario Outline: 20-107 Verify that the Concern outcomes are present in the Outcome dropdown on the WLM SEPA Batch Alert Details screen (match: Sanctions, status: <Status>)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | tss_g_sanc_ent_bic6    |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown contains following options on WLM SEPA Alert Details screen:
      | Sanctions: Concern - Company Policy      |
      | Sanctions: Concern - Sanctions           |
      | Sanctions: Concern - Lack of Information |
      | Sanctions: Concern - AML                 |
      | Sanctions: Concern - Other Reason        |
    And I am on Main Menu
    And I log out

    Examples:
      | Status                  |
      | L3 Pending              |
      | L3 Awaiting Information |
      | L3 Information Received |
      | L3 Awaiting Advice      |
      | L3 Advice Received      |
      | L3 Review Requested     |

  @20-108
    @ignore
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @Outcomes
    @P3
    @EBE000320-4044
  Scenario Outline: 20-108 Verify that the Concern outcomes are present in the Outcome dropdown on the WLM SEPA Batch Alert Details screen (match: Fraud, status: <Status>)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | tss_g_fraud_iban       |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown contains following options on WLM SEPA Alert Details screen:
      | Fraud: Concern – Fraud             |
      | Fraud: Concern – AML               |
      | Fraud: Concern – Misuse of Account |
    And I am on Main Menu
    And I log out

    Examples:
      | Status                  |
      | L3 Pending              |
      | L3 Awaiting Information |
      | L3 Information Received |
      | L3 Awaiting Advice      |
      | L3 Advice Received      |
      | L3 Review Requested     |

  @20-109
    @ignore
    @Functional
    @Negative
    @WLM
    @Sepa
    @Batch
    @Outcomes
    @P3
    @EBE000320-4044
  Scenario Outline: 20-109 Verify that the Cancel and Freeze outcomes are not present in the Outcome dropdown on the WLM SEPA Batch Alert Details screen (match: Sanctions, status: <Status>)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | tss_g_sanc_ent_bic6    |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown does not contain following options on WLM SEPA Alert Details screen:
      | Sanctions: Cancel - Company Policy              |
      | Sanctions: Cancel - Sanctions Concern           |
      | Sanctions: Cancel - Lack of Information         |
      | Sanctions: Cancel - Payment Cancelation Request |
      | Sanctions: Cancel - AML Concern                 |
      | Sanctions: Cancel - Other Reason                |
      | Sanctions: Freeze                               |
    And I am on Main Menu
    And I log out

    Examples:
      | Status                  |
      | L3 Pending              |
      | L3 Awaiting Information |
      | L3 Information Received |
      | L3 Awaiting Advice      |
      | L3 Advice Received      |
      | L3 Review Requested     |

  @20-110
    @ignore
    @Functional
    @Negative
    @WLM
    @Sepa
    @Batch
    @Outcomes
    @P3
    @EBE000320-4044
  Scenario Outline: 20-110 Verify that the Cancel and Seize outcomes are not present in the Outcome dropdown on the WLM SEPA Batch Alert Details screen (match: Fraud, status: <Status>)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | tss_g_fraud_iban       |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown does not contain following options on WLM SEPA Alert Details screen:
      | Fraud: Cancel - Fraud Concern     |
      | Fraud: Cancel - AML Concern       |
      | Fraud: Cancel - Misuse of Account |
      | Fraud: Seize                      |
    And I am on Main Menu
    And I log out

    Examples:
      | Status                  |
      | L3 Pending              |
      | L3 Awaiting Information |
      | L3 Information Received |
      | L3 Awaiting Advice      |
      | L3 Advice Received      |
      | L3 Review Requested     |

  @20-111
    @ignore
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @AutomatedEscalation
    @P3
    @EBE000320-4044
  Scenario Outline: 20-111 Verify that Automated Escalation works for WLM SEPA Batch alerts (match: <Match Type>)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | <Organization Unit>    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Pending             |
      | Message ID no prefix   | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that match outcomes are empty on WLM SEPA Alert Details screen
    And I assert that audit log contains entry with following data on WLM SEPA Alert Details Screen
      | Comment                              | Performed By   | From Status | To Status  | Reason   |
      | 'Automatic escalation to L3 Pending' | admin lastname | L1 New      | L3 Pending | Escalate |
    And I am on Main Menu
    And I log out

    Examples:
      | Organization Unit    | Check Reason        | Match Type | Message ID |
      | Nordea Bank London   | tss_g_sanc_ent_bic6 | Sanctions  | %L3-P%     |
      | Nordea Bank London   | tss_g_fraud_iban    | Fraud      | %L3-P%     |
      | Nordea Bank Shanghai | tss_g_sanc_ent_bic6 | Sanctions  | %L3-P%     |
      | Nordea Bank Shanghai | tss_g_fraud_iban    | Fraud      | %L3-P%     |

  @20-112
    @ignore
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @Workflows
    @CPL
  Scenario Outline: 20-112 Verify that the "<User>" user can request adding a batch transaction to CPL through the "<Action>" workflow action on the WLM SEPA Batch Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Pending             |
      | Message ID no prefix   | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "<Action>" key action on the WLM SEPA Batch Alert Details screen
    And I select Request Adding to CPL action and Click Save on EIM Action Comment screen
    And I add "<Comment>" and click Save and submit on CPL Comment screen
    Then I assert that I do not see any error or warning message
    And I assert that the alert workflow status is "<Status After>" on the WLM SEPA Batch Alert Details screen
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "CPL Administrator"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "New" status on CPL Requests screen
    And I filter results by "Comment" column with "<Comment>" value
    Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4044
    Examples:
      | User                                  | Action  | Status After | Outcome                             | Message ID | Check Reason        | Comment                                                                 |
      | TSS L3 Sanction Investigator NO group | Concern | L3 Concern   | Sanctions: Concern - Company Policy | %L3-P%     | tss_g_sanc_ent_bic6 | Request adding to CPL / Concern / TSS L3 Sanction Investigator NO group |

  @20-113
    @ignore
    @Functional
    @Negative
    @WLM
    @Sepa
    @Batch
    @Workflows
    @CPL
  Scenario Outline: 20-113 Verify that the "<User>" user cannot request adding a batch transaction to CPL through the "<Action>" workflow action on the WLM SEPA Batch Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Pending             |
      | Message ID no prefix   | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "<Action>" key action on the WLM SEPA Batch Alert Details screen
    Then I assert that following options are not displayed on the EIM Action Comment screen
      | Request Adding to CPL |
    And I click "Cancel" button on CPL Comment screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4044
    Examples:
      | User                               | Action  | Outcome                | Message ID | Check Reason     |
      | TSS L3 Fraud Investigator NO group | Concern | Fraud: Concern – Fraud | %L3-P%     | tss_g_fraud_iban |

  @ignore
    @P2
    @WLM
    @Sepa
    @Positive
    @MatchHighlight
    @20-114
  Scenario Outline: Verify that match is highlighted in parsed fields section on Alert Details SEPA Batch screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Alert ID               | WSR%                   |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Data Source            | <Data Source>          |
      | Message ID             | %<Message ID>          |
    And I sort results by "Age in Days" "ascending" on All Alerts screen
    And I open the first alert from the search results list on All Alerts screen
    Then I assert that I see following highlighted matches in parsed fields section on Alert Details SEPA screen:
      | <Highlighted Matches> |
    And I am on Main Menu
    And I log out

    # Before executing below test cases, you need to process all batch files from Project Share file:
    # Quality Assurance > Test Data > SEPA > EBE000320-3946 FT_05 TSS SEPA R1 Highlighting issue in Mandatory Parsed fields > messages for highlighting EBE000320-3946.zip

    @EBE000320-4032
    @EBE000320-4032_BB
    Examples:
      | Data Source | Message ID          | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2548#01#1 | charges_information_party_bic_iso2=KP,remittance_invoicee_bicorbei_iso2=KP,header_instructing_agent_bic_iso2=KP,ultimate_debtor_bicorbei_iso2=KP,header_instructed_agent_bic_iso2=KP,debtor_bicorbei_iso2=KP,creditor_bicorbei_iso2=KP,ultimate_creditor_bicorbei_iso2=KP,remittance_invoicer_bicorbei_iso2=KP,instructing_agent_bic_iso2=KP,instructed_agent_bic_iso2=KP |

    @EBE000320-4032
    @EBE000320-4032_BB
    Examples:
      | Data Source | Message ID                               | Highlighted Matches                                         |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_local#005 | remittance_information_unstructured=91917739900001          |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_local#023 | remittance_information_unstructured=919177300000009900001   |
      | SWIFT_MX    | EBE000320-2625#p3#blank_space_global#012 | remittance_information_unstructured=7406784 9010723 9165786 |

    @EBE000320-4032
    @EBE000320-4032_BB
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                      |
      | SWIFT_MX    | EBE000320-2981#001 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company,debtor_name=Robert ' Gabriel < Mugabe,ultimate_creditor_name=Robert & Gabriel < Mugabe,ultimate_debtor_name=Robert 'Gabriel' Mugabe |
      | SWIFT_MX    | EBE000320-2981#002 | creditor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#003 | creditor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#004 | creditor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#005 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#007 | debtor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#008 | debtor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#009 | debtor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#010 | debtor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#011 | debtor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#013 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#014 | creditor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#015 | creditor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#016 | creditor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#017 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#019 | debtor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#020 | debtor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#021 | debtor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#022 | debtor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#023 | debtor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#025 | debtor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#026 | debtor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#027 | debtor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#028 | debtor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#029 | debtor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#031 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#032 | creditor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#033 | creditor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#034 | creditor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#035 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-3009#001 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment & Services Company,ultimate_debtor_name=Robert 'Gabriel' Mugabe,ultimate_creditor_name=Robert & Gabriel < Mugabe                                       |
      | SWIFT_MX    | EBE000320-3009#002 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company,ultimate_debtor_name=Robert 'Gabriel' Mugabe,ultimate_creditor_name=Robert & Gabriel < Mugabe                                       |

    @EBE000320-4032
    @EBE000320-4032_BB
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
      | SWIFT_MX    | EBE000320-2995#002 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh teststs2,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh teststs2,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_address_line=Grupo Falcon S.A,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2995#001 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh teststs2,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh teststs2,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh teststs2,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_address_line=Grupo Falcon S.A,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY,remittance_invoicee_organization_issuer=CU Cuba                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2995#003 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU CUBA,ultimate_debtor_private_issuer=CU CUBA,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU CUBA,debtor_private_issuer=CU CUBA,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU CUBA,creditor_private_issuer=CU CUBA,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU CUBA,ultimate_creditor_private_issuer=CU CUBA,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_settlement_account=1111000846627,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY,return_reason_originator_address_line=Grupo Falcon S.A,return_reason_originator_bicorbei_bic6=CFACUY,return_reason_originator_name=La Frontera Union Galvez Y Cia S En C,return_reason_originator_town_name=Isfahan,return_reason_originator_country=CU,return_reason_originator_country_of_residence=CU,return_reason_originator_private_issuer=Agricultural, Medical, and Industrial Research Center,return_reason_additional_information=Agricultural, Medical, and Industrial Research Center 7406784                                                         |
      | SWIFT_MX    | EBE000320-2995#004 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_settlement_account=1111000846627,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_address_line=Grupo Falcon S.A,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY,return_reason_originator_address_line=Grupo Falcon S.A,return_reason_originator_bicorbei_bic6=CFACUY,return_reason_originator_name=La Frontera Union Galvez Y Cia S En C,return_reason_originator_town_name=Isfahan,return_reason_originator_country=CU,return_reason_originator_country_of_residence=CU,return_reason_originator_private_issuer=Agricultural, Medical, and Industrial Research Center,return_reason_additional_information=Agricultural, Medical, and Industrial Research Center 7406784 |
      | SWIFT_MX    | EBE000320-2995#005 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,charges_information_party_bic_bic6=CFACUY                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2995#006 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,charges_information_party_bic_bic6=CFACUY                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |

    @EBE000320-4032
    @EBE000320-4032_BB
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | SWIFT_MX    | EBE000320-3530#001 | creditor_name=Movement 'Novorossiya' of Igor Strelkov,ultimate_creditor_name=Bank Insinger de Beaufort NV (UK Branch,debtor_name=Consorcio Venezolano de Industrias Aeronauticas y Servicios Aereos, S.A. "Conviasa,ultimate_debtor_name=Bank Insinger de Beaufort NV (UK Branch,creditor_address_line=Al-Suqaylabiyah,debtor_address_line=Ar-Raqqah,creditor_account=CO991111000625878,debtor_account=CU991111000658178,remittance_information_unstructured=7312816 Muhamet Xhemajli |
      | SWIFT_MX    | EBE000320-3530#002 | creditor_name=People's Union,ultimate_creditor_name=Lombard Odier (Europe) SA UK Branch,debtor_name=Inmobiliaria Estado 29 S.A. de C.V,ultimate_debtor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Hama,debtor_address_line=Al-Thawrah,creditor_account=CO991111000625879,debtor_account=CU991111000624197,remittance_information_unstructured=7406784 Milan Milutinovic                                                                                           |
      | SWIFT_MX    | EBE000320-3530#003 | creditor_name=Sobol,ultimate_creditor_name=Al-Inma Holding Co. for Services Investments,debtor_name=Kutry Management Inc,ultimate_debtor_name=Al-Inma Holding Co. for Services Investments,creditor_address_line=Masyaf,debtor_address_line=Tal Abyad,creditor_account=CO991111000625884,debtor_account=JO991111000624271,remittance_information_unstructured=7206512 Radovac Markovic                                                                                                |
      | SWIFT_MX    | EBE000320-3530#004 | creditor_name=Shams Ur-Rahman Abdul Zahir,ultimate_creditor_name=Patraca, S.A. de C.V,debtor_name=Kutry Management Inc,ultimate_debtor_name=Patraca, S.A. de C.V,creditor_address_line=Muhardeh,debtor_address_line=As-Suwayda,creditor_account=CO991111000625885,debtor_account=JO991111000624272,remittance_information_unstructured=9138056 Nikola Sainovic                                                                                                                        |
      | SWIFT_MX    | EBE000320-3530#005 | creditor_name=Milovan Cicak Bjelica,ultimate_creditor_name=China National Precision Machinery Import/Export Corporation,debtor_name=Sistema de Radio de Sinaloa, S.A. de C.V,ultimate_debtor_name=China National Precision Machinery Import/Export Corporation,creditor_address_line=Salamiyah,debtor_address_line=Salkhad,creditor_account=IR991111000646565,debtor_account=CU991111000624328,remittance_information_unstructured=9051648 Nikola Sainovic                            |
      | SWIFT_MX    | EBE000320-3530#006 | creditor_name=Jorge Luis Garcia Carneiro,ultimate_creditor_name=2904977 Canada, Inc,debtor_name=Comercializadora Colombian Money Exchange Ltda,ultimate_debtor_name=2904977 Canada, Inc,creditor_address_line=Al-Mukharram,debtor_address_line=Shahba,creditor_account=DE991111000649606,debtor_account=ES991111000624365,remittance_information_unstructured=9051636 Nikola Sainovic                                                                                                 |
      | SWIFT_MX    | EBE000320-3530#007 | creditor_name=Se-Bong Paek,ultimate_creditor_name=Al-Haramain : Pakistan Branch,debtor_name=Zidco Holdings,ultimate_debtor_name=Al-Haramain : Pakistan Branch,creditor_address_line=Al-Qusayr,debtor_address_line=Al-Sanamayn,creditor_account=LU991111000649791,debtor_account=MX991111000624386,remittance_information_unstructured=9349667 Nikola Sainovic                                                                                                                         |
      | SWIFT_MX    | EBE000320-3530#008 | creditor_name=Abd-Al-Majid Al-Zindani,ultimate_creditor_name=Metal & Mineral Trade S.A.R.L,debtor_name=Tejar la Mojosa S.A,ultimate_debtor_name=Metal & Mineral Trade S.A.R.L,creditor_address_line=Al-Rastan,debtor_address_line=Daraa,creditor_account=CA991111000658174,debtor_account=CU991111000624387,remittance_information_unstructured=9368003 Nikola Sainovic                                                                                                               |
      | SWIFT_MX    | EBE000320-3530#009 | creditor_name=Abd-Al-Majid Al-Zindani,ultimate_creditor_name=Gazprombank (Joint - Stock Company) (Nizhniy Novgorod Branch,debtor_name=Tejar la Mojosa S.A,ultimate_debtor_name=Gazprombank (Joint - Stock Company) (Nizhniy Novgorod Branch,creditor_address_line=Al-Rastan,debtor_address_line=Daraa,creditor_account=CA991111000658174,debtor_account=CU991111000624387,remittance_information_unstructured=9368003 Nikola Sainovic                                                 |
      | SWIFT_MX    | EBE000320-3530#010 | creditor_name=Abd-Al-Majid Al-Zindani,ultimate_creditor_name=Novikombank (Rostov-Na-Donu Branch,debtor_name=Tejar la Mojosa S.A,ultimate_debtor_name=Novikombank (Rostov-Na-Donu Branch,creditor_address_line=Al-Rastan,debtor_address_line=Daraa,creditor_account=CA991111000658174,debtor_account=CU991111000624387,remittance_information_unstructured=9368003 Nikola Sainovic                                                                                                     |
      | SWIFT_MX    | EBE000320-3530#011 | creditor_name=Se-Bong Paek,ultimate_creditor_name=Sberbank (Main Settlement Centre - Ruble Settlements Only,debtor_name=Zidco Holdings,ultimate_debtor_name=Sberbank (Main Settlement Centre - Ruble Settlements Only,creditor_address_line=Al-Qusayr,debtor_address_line=Al-Sanamayn,creditor_account=LU991111000649791,debtor_account=MX991111000624386,remittance_information_unstructured=9349667 Nikola Sainovic                                                                 |

  @20-115
    @ignore
    @Functional
    @Positive
    @Workflows
    @BasePlat
    @Permissions
    @WLM
    @SWIFT
    @ChangingStatus
  Scenario Outline: 20-115 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Alert Source           | <Source>        |
      | Message ID             | <Message ID>    |
      | Organization Unit      | <Org Unit>      |
      | Check Reason           | <Check Reason>  |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
    And I am on Main Menu
    And I log out

    @RRR
    Examples:
      | User                            | Action         | Status Before | Status After        | Org Unit           | Outcome                     | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L1 Investigator NO group    | Escalate       | L1 New        | L2 Pending          | Nordea Bank Norway | Escalate to L2              | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | Off    |


    @P3
    @EBE000320-4315_OFF
    Examples:
      | User                            | Action         | Status Before | Status After        | Org Unit           | Outcome                     | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L1 Investigator NO group    | Escalate       | L1 New        | L2 Pending          | Nordea Bank Norway | Escalate to L2              | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | Off    |
      | TSS L1 Investigator NO group    | Escalate       | L1 New        | L2 Pending          | Nordea Bank Norway | Escalate to L2              | tss_g_fraud_iban    | %L1-N%     | Real Time | Fraud     | Off    |
      | TSS L1 Investigator NO group RR | Request Review | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | Off    |
      | TSS L1 Trainee NO group RR      | Request Review | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | Off    |
      | TSS L1 Investigator NO group    | Release        | L1 New        | L1 Released         | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | Off    |
      | TSS L1 Investigator NO group    | Disprove       | L1 New        | L1 Disproved        | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ind_name | %L1-N%     | Batch     | Sanctions | Off    |

      | TSS L2 Investigator NO group             | Escalate       | L2 Pending              | L3 Pending          | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Escalate       | L2 Pending              | L3 Pending          | Nordea Bank Norway | Escalate to L3                     | tss_g_fraud_iban    | %L2-P%     | Real Time | Fraud     | Off    |
      | TSS L2 Investigator NO group             | Escalate       | L2 Awaiting Information | L3 Pending          | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Escalate       | L2 Information Received | L3 Pending          | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group RR          | Request Review | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group RR          | Request Review | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group RR          | Request Review | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
      | TSS L2 Trainee NO group RR               | Request Review | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
      | TSS L2 Trainee NO group RR               | Request Review | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
      | TSS L2 Trainee NO group RR               | Request Review | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Release        | L2 Pending              | L2 Released         | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Release        | L2 Awaiting Information | L2 Released         | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Release        | L2 Information Received | L2 Released         | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Disprove       | L2 Pending              | L2 Disproved        | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-P%     | Batch     | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Disprove       | L2 Awaiting Information | L2 Disproved        | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-AI%    | Batch     | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Disprove       | L2 Information Received | L2 Disproved        | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-IR%    | Batch     | Sanctions | Off    |

      | TSS L3 Sanction Investigator NO group RR | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group RR | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group RR | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group RR | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group RR    | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group RR    | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group RR    | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group RR    | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Trainee NO group RR      | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group RR      | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group RR      | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group RR      | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Trainee NO group RR         | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group RR         | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group RR         | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group RR         | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group    | Cancel         | L3 Pending              | L3 Cancelled        | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Cancel         | L3 Awaiting Information | L3 Cancelled        | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Cancel         | L3 Advice Received      | L3 Cancelled        | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Cancel         | L3 Information Received | L3 Cancelled        | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group       | Cancel         | L3 Pending              | L3 Cancelled        | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Cancel         | L3 Awaiting Information | L3 Cancelled        | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Cancel         | L3 Advice Received      | L3 Cancelled        | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Cancel         | L3 Information Received | L3 Cancelled        | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group    | Freeze         | L3 Pending              | L3 Frozen           | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Freeze         | L3 Awaiting Information | L3 Frozen           | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Freeze         | L3 Advice Received      | L3 Frozen           | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Freeze         | L3 Information Received | L3 Frozen           | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group       | Seize          | L3 Pending              | L3 Seized           | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Seize          | L3 Awaiting Information | L3 Seized           | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Seize          | L3 Advice Received      | L3 Seized           | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Seize          | L3 Information Received | L3 Seized           | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group    | Disprove       | L3 Pending              | L3 Disproved        | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-P%     | Batch     | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Disprove       | L3 Awaiting Information | L3 Disproved        | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AI%    | Batch     | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Disprove       | L3 Information Received | L3 Disproved        | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-IR%    | Batch     | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Disprove       | L3 Advice Received      | L3 Disproved        | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AR%    | Batch     | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group       | Disprove       | L3 Pending              | L3 Disproved        | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-P%     | Batch     | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Disprove       | L3 Awaiting Information | L3 Disproved        | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AI%    | Batch     | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Disprove       | L3 Information Received | L3 Disproved        | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-IR%    | Batch     | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Disprove       | L3 Advice Received      | L3 Disproved        | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AR%    | Batch     | Fraud     | Off    |

    @P3
    @EBE000320-4315_ON
    Examples:
      | User                                     | Action         | Status Before           | Status After        | Org Unit           | Outcome                          | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L1 Investigator NO group             | Escalate       | L1 New                  | L2 Pending          | Nordea Bank Norway | Escalate to L2                   | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | On     |
      | TSS L1 Investigator NO group             | Escalate       | L1 New                  | L2 Pending          | Nordea Bank Norway | Escalate to L2                   | tss_g_fraud_iban    | %L1-N%     | Real Time | Fraud     | On     |
      | TSS L1 Investigator NO group RR          | Request Review | L1 New                  | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual      | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | On     |
      | TSS L1 Trainee NO group RR               | Request Review | L1 New                  | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual      | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | On     |

      | TSS L2 Investigator NO group             | Escalate       | L2 Pending              | L3 Pending          | Nordea Bank Norway | Escalate to L3                   | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | On     |
      | TSS L2 Investigator NO group             | Escalate       | L2 Pending              | L3 Pending          | Nordea Bank Norway | Escalate to L3                   | tss_g_fraud_iban    | %L2-P%     | Real Time | Fraud     | On     |
      | TSS L2 Investigator NO group             | Escalate       | L2 Awaiting Information | L3 Pending          | Nordea Bank Norway | Escalate to L3                   | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | On     |
      | TSS L2 Investigator NO group             | Escalate       | L2 Information Received | L3 Pending          | Nordea Bank Norway | Escalate to L3                   | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | On     |
      | TSS L2 Investigator NO group RR          | Request Review | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | On     |
      | TSS L2 Investigator NO group RR          | Request Review | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | On     |
      | TSS L2 Investigator NO group RR          | Request Review | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | On     |
      | TSS L2 Trainee NO group RR               | Request Review | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | On     |
      | TSS L2 Trainee NO group RR               | Request Review | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | On     |
      | TSS L2 Trainee NO group RR               | Request Review | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | On     |

      | TSS L3 Sanction Investigator NO group RR | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
      | TSS L3 Sanction Investigator NO group RR | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
      | TSS L3 Sanction Investigator NO group RR | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
      | TSS L3 Sanction Investigator NO group RR | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
      | TSS L3 Fraud Investigator NO group RR    | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
      | TSS L3 Fraud Investigator NO group RR    | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
      | TSS L3 Fraud Investigator NO group RR    | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
      | TSS L3 Fraud Investigator NO group RR    | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |
      | TSS L3 Sanction Trainee NO group RR      | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
      | TSS L3 Sanction Trainee NO group RR      | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
      | TSS L3 Sanction Trainee NO group RR      | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
      | TSS L3 Sanction Trainee NO group RR      | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
      | TSS L3 Fraud Trainee NO group RR         | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
      | TSS L3 Fraud Trainee NO group RR         | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
      | TSS L3 Fraud Trainee NO group RR         | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
      | TSS L3 Fraud Trainee NO group RR         | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |


    @temp_SWIFT_EBE000320-5239
    Examples:
      | User                            | Action         | Status Before | Status After        | Org Unit           | Outcome                     | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L1 Investigator NO group    | Escalate       | L1 New        | L2 Pending          | Nordea Bank Norway | Escalate to L2              | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | Off    |
      | TSS L1 Investigator NO group    | Escalate       | L1 New        | L2 Pending          | Nordea Bank Norway | Escalate to L2              | tss_g_fraud_iban    | %L1-N%     | Real Time | Fraud     | Off    |
      | TSS L1 Investigator NO group RR | Request Review | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | Off    |
      | TSS L1 Trainee NO group RR      | Request Review | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | Off    |
      | TSS L1 Investigator NO group    | Release        | L1 New        | L1 Released         | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | Off    |
      | TSS L1 Investigator NO group    | Disprove       | L1 New        | L1 Disproved        | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ind_name | %L1-N%     | Batch     | Sanctions | Off    |

      | TSS L2 Investigator NO group             | Escalate       | L2 Pending              | L3 Pending          | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Escalate       | L2 Pending              | L3 Pending          | Nordea Bank Norway | Escalate to L3                     | tss_g_fraud_iban    | %L2-P%     | Real Time | Fraud     | Off    |
      | TSS L2 Investigator NO group             | Escalate       | L2 Awaiting Information | L3 Pending          | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Escalate       | L2 Information Received | L3 Pending          | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group RR          | Request Review | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group RR          | Request Review | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group RR          | Request Review | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
      | TSS L2 Trainee NO group RR               | Request Review | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
      | TSS L2 Trainee NO group RR               | Request Review | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
      | TSS L2 Trainee NO group RR               | Request Review | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Release        | L2 Pending              | L2 Released         | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Release        | L2 Awaiting Information | L2 Released         | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Release        | L2 Information Received | L2 Released         | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Disprove       | L2 Pending              | L2 Disproved        | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-P%     | Batch     | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Disprove       | L2 Awaiting Information | L2 Disproved        | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-AI%    | Batch     | Sanctions | Off    |
      | TSS L2 Investigator NO group             | Disprove       | L2 Information Received | L2 Disproved        | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-IR%    | Batch     | Sanctions | Off    |

      | TSS L3 Sanction Investigator NO group RR | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group RR | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group RR | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group RR | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group RR    | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group RR    | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group RR    | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group RR    | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Trainee NO group RR      | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group RR      | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group RR      | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group RR      | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Trainee NO group RR         | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group RR         | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group RR         | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group RR         | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group    | Cancel         | L3 Pending              | L3 Cancelled        | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Cancel         | L3 Awaiting Information | L3 Cancelled        | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Cancel         | L3 Advice Received      | L3 Cancelled        | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Cancel         | L3 Information Received | L3 Cancelled        | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group       | Cancel         | L3 Pending              | L3 Cancelled        | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Cancel         | L3 Awaiting Information | L3 Cancelled        | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Cancel         | L3 Advice Received      | L3 Cancelled        | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Cancel         | L3 Information Received | L3 Cancelled        | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group    | Freeze         | L3 Pending              | L3 Frozen           | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Freeze         | L3 Awaiting Information | L3 Frozen           | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Freeze         | L3 Advice Received      | L3 Frozen           | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Freeze         | L3 Information Received | L3 Frozen           | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group       | Seize          | L3 Pending              | L3 Seized           | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Seize          | L3 Awaiting Information | L3 Seized           | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Seize          | L3 Advice Received      | L3 Seized           | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Seize          | L3 Information Received | L3 Seized           | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group    | Disprove       | L3 Pending              | L3 Disproved        | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-P%     | Batch     | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Disprove       | L3 Awaiting Information | L3 Disproved        | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AI%    | Batch     | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Disprove       | L3 Information Received | L3 Disproved        | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-IR%    | Batch     | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group    | Disprove       | L3 Advice Received      | L3 Disproved        | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AR%    | Batch     | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group       | Disprove       | L3 Pending              | L3 Disproved        | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-P%     | Batch     | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Disprove       | L3 Awaiting Information | L3 Disproved        | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AI%    | Batch     | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Disprove       | L3 Information Received | L3 Disproved        | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-IR%    | Batch     | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group       | Disprove       | L3 Advice Received      | L3 Disproved        | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AR%    | Batch     | Fraud     | Off    |

    @temp_SWIFT_EBE000320-5239_ON
    Examples:
      | User                                     | Action         | Status Before           | Status After        | Org Unit           | Outcome                          | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L1 Investigator NO group RR          | Request Review | L1 New                  | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual      | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | On     |
      | TSS L1 Trainee NO group RR               | Request Review | L1 New                  | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual      | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | On     |
      | TSS L2 Investigator NO group RR          | Request Review | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | On     |
      | TSS L2 Investigator NO group RR          | Request Review | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | On     |
      | TSS L2 Investigator NO group RR          | Request Review | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | On     |
      | TSS L2 Trainee NO group RR               | Request Review | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | On     |
      | TSS L2 Trainee NO group RR               | Request Review | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | On     |
      | TSS L2 Trainee NO group RR               | Request Review | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | On     |

  @20-116
    @ignore
    @Functional
    @Positive
    @Workflows
    @BasePlat
    @Permissions
    @WLM
    @SWIFT
    @ChangingStatus
  Scenario Outline: 20-116 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Alert Source           | <Source>        |
      | Message ID             | <Message ID>    |
      | Organization Unit      | <Org Unit>      |
      | Check Reason           | <Check Reason>  |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review for all matches on the WLM SWIFT Alert Details screen
    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4315_OFF
    Examples:
      | User                                  | Action   | Status Before       | Status After | Org Unit           | Outcome                            | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L1 Investigator NO group          | Escalate | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2                     | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Sanctions | Off    |
      | TSS L1 Investigator NO group          | Release  | L1 Review Requested | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Sanctions | Off    |
      | TSS L1 Investigator NO group          | Disprove | L1 Review Requested | L1 Disproved | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-RR%    | Batch     | Sanctions | Off    |

      | TSS L2 Investigator NO group          | Escalate | L2 Review Requested | L3 Pending   | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group          | Release  | L2 Review Requested | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group          | Disprove | L2 Review Requested | L2 Disproved | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-RR%    | Batch     | Sanctions | Off    |

      | TSS L3 Sanction Investigator NO group | Cancel   | L3 Review Requested | L3 Cancelled | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Cancel   | L3 Review Requested | L3 Cancelled | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group | Freeze   | L3 Review Requested | L3 Frozen    | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Seize    | L3 Review Requested | L3 Seized    | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group | Disprove | L3 Review Requested | L3 Disproved | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Disprove | L3 Review Requested | L3 Disproved | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-RR%    | Batch     | Fraud     | Off    |

    @P3
    @EBE000320-4315_ON
    Examples:
      | User                                  | Action   | Status Before       | Status After | Org Unit           | Outcome                            | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L1 Investigator NO group          | Escalate | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2                     | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Sanctions | On     |
      | TSS L1 Investigator NO group          | Release  | L1 Review Requested | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Sanctions | On     |
      | TSS L1 Investigator NO group          | Disprove | L1 Review Requested | L1 Disproved | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-RR%    | Batch     | Sanctions | On     |

      | TSS L2 Investigator NO group          | Escalate | L2 Review Requested | L3 Pending   | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | On     |
      | TSS L2 Investigator NO group          | Release  | L2 Review Requested | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | On     |
      | TSS L2 Investigator NO group          | Disprove | L2 Review Requested | L2 Disproved | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-RR%    | Batch     | Sanctions | On     |

      | TSS L3 Sanction Investigator NO group | Cancel   | L3 Review Requested | L3 Cancelled | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
      | TSS L3 Fraud Investigator NO group    | Cancel   | L3 Review Requested | L3 Cancelled | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |
      | TSS L3 Sanction Investigator NO group | Freeze   | L3 Review Requested | L3 Frozen    | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
      | TSS L3 Fraud Investigator NO group    | Seize    | L3 Review Requested | L3 Seized    | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |
      | TSS L3 Sanction Investigator NO group | Disprove | L3 Review Requested | L3 Disproved | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Sanctions | On     |
      | TSS L3 Fraud Investigator NO group    | Disprove | L3 Review Requested | L3 Disproved | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-RR%    | Batch     | Fraud     | On     |


    @temp_SWIFT_EBE000320-5239
    Examples:
      | User                                  | Action   | Status Before       | Status After | Org Unit           | Outcome                            | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L1 Investigator NO group          | Escalate | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2                     | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Sanctions | Off    |
      | TSS L1 Investigator NO group          | Release  | L1 Review Requested | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Sanctions | Off    |
      | TSS L1 Investigator NO group          | Disprove | L1 Review Requested | L1 Disproved | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-RR%    | Batch     | Sanctions | Off    |

      | TSS L2 Investigator NO group          | Escalate | L2 Review Requested | L3 Pending   | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group          | Release  | L2 Review Requested | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group          | Disprove | L2 Review Requested | L2 Disproved | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-RR%    | Batch     | Sanctions | Off    |

      | TSS L3 Sanction Investigator NO group | Cancel   | L3 Review Requested | L3 Cancelled | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Cancel   | L3 Review Requested | L3 Cancelled | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group | Freeze   | L3 Review Requested | L3 Frozen    | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Seize    | L3 Review Requested | L3 Seized    | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group | Disprove | L3 Review Requested | L3 Disproved | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Disprove | L3 Review Requested | L3 Disproved | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-RR%    | Batch     | Fraud     | Off    |

  @20-117
    @ignore
    @Functional
    @Positive
    @Workflows
    @BasePlat
    @Permissions
    @WLM
    @SWIFT
    @ChangingStatus
  Scenario Outline: 20-117 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Alert Source           | <Source>        |
      | Message ID             | <Message ID>    |
      | Organization Unit      | <Org Unit>      |
      | Check Reason           | <Check Reason>  |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4315_OFF
    Examples:
      | User                                  | Action  | Status Before           | Status After | Org Unit           | Outcome                             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L3 Sanction Investigator NO group | Release | L3 Pending              | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Release | L3 Awaiting Information | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Release | L3 Advice Received      | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Release | L3 Information Received | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Pending              | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Awaiting Information | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Advice Received      | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Information Received | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group | Concern | L3 Pending              | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-P%     | Batch     | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Concern | L3 Awaiting Information | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-AI%    | Batch     | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Concern | L3 Information Received | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-IR%    | Batch     | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Concern | L3 Advice Received      | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-AR%    | Batch     | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Concern | L3 Pending              | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-P%     | Batch     | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Concern | L3 Awaiting Information | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-AI%    | Batch     | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Concern | L3 Information Received | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-IR%    | Batch     | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Concern | L3 Advice Received      | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-AR%    | Batch     | Fraud     | Off    |


    @temp_SWIFT_EBE000320-5239
    Examples:
      | User                                  | Action  | Status Before           | Status After | Org Unit           | Outcome                             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L3 Sanction Investigator NO group | Release | L3 Pending              | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Release | L3 Awaiting Information | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Release | L3 Advice Received      | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Release | L3 Information Received | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Pending              | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Awaiting Information | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Advice Received      | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Information Received | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group | Concern | L3 Pending              | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-P%     | Batch     | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Concern | L3 Awaiting Information | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-AI%    | Batch     | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Concern | L3 Information Received | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-IR%    | Batch     | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Concern | L3 Advice Received      | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-AR%    | Batch     | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Concern | L3 Pending              | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-P%     | Batch     | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Concern | L3 Awaiting Information | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-AI%    | Batch     | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Concern | L3 Information Received | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-IR%    | Batch     | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Concern | L3 Advice Received      | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-AR%    | Batch     | Fraud     | Off    |

  @20-118
    @ignore
    @Functional
    @Positive
    @Workflows
    @BasePlat
    @Permissions
    @WLM
    @SWIFT
    @ChangingStatus
  Scenario Outline: 20-118 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>,org unit: <Org Unit>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Alert Source           | <Source>        |
      | Message ID             | <Message ID>    |
      | Organization Unit      | <Org Unit>      |
      | Check Reason           | <Check Reason>  |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review for all matches on the WLM SWIFT Alert Details screen
    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4315_OFF
    Examples:
      | User                                  | Action  | Status Before       | Status After | Org Unit           | Outcome                             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L3 Sanction Investigator NO group | Release | L3 Review Requested | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Review Requested | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group | Concern | L3 Review Requested | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Concern | L3 Review Requested | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-RR%    | Batch     | Fraud     | Off    |

    @P3
    @EBE000320-4315_ON
    Examples:
      | User                                  | Action  | Status Before       | Status After | Org Unit           | Outcome                             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L3 Sanction Investigator NO group | Release | L3 Review Requested | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Review Requested | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |
      | TSS L3 Sanction Investigator NO group | Concern | L3 Review Requested | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Sanctions | On     |
      | TSS L3 Fraud Investigator NO group    | Concern | L3 Review Requested | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-RR%    | Batch     | Fraud     | On     |

    @temp_SWIFT_EBE000320-5239
    Examples:
      | User                                  | Action  | Status Before       | Status After | Org Unit           | Outcome                             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L3 Sanction Investigator NO group | Release | L3 Review Requested | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Release | L3 Review Requested | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group | Concern | L3 Review Requested | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Concern | L3 Review Requested | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-RR%    | Batch     | Fraud     | Off    |

  @20-119
    @ignore
    @Functional
    @Positive
    @Workflows
    @BasePlat
    @Permissions
    @WLM
    @SWIFT
    @ChangingStatus
  Scenario Outline: 20-119 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Alert Source           | <Source>        |
      | Message ID             | <Message ID>    |
      | Organization Unit      | <Org Unit>      |
      | Check Reason           | <Check Reason>  |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
    And I add a comment and select the Stay on this alert and Don't Send Email options on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4315_OFF
    Examples:
      | User                         | Action                          | Status Before           | Status After            | Org Unit           | Outcome             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L2 Investigator NO group | Request Transaction Information | L2 Pending              | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group | Request Transaction Information | L2 Information Received | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group | Request Transaction Information | L2 Review Requested     | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | Off    |
      | TSS L2 Trainee NO group      | Request Transaction Information | L2 Pending              | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
      | TSS L2 Trainee NO group      | Request Transaction Information | L2 Information Received | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
      | TSS L2 Trainee NO group      | Request Transaction Information | L2 Review Requested     | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | Off    |

    @P3
    @EBE000320-4315_ON
    Examples:
      | User                         | Action                          | Status Before           | Status After            | Org Unit           | Outcome             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L2 Investigator NO group | Request Transaction Information | L2 Pending              | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | On     |
      | TSS L2 Investigator NO group | Request Transaction Information | L2 Information Received | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | On     |
      | TSS L2 Investigator NO group | Request Transaction Information | L2 Review Requested     | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | On     |
      | TSS L2 Trainee NO group      | Request Transaction Information | L2 Pending              | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | On     |
      | TSS L2 Trainee NO group      | Request Transaction Information | L2 Information Received | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | On     |
      | TSS L2 Trainee NO group      | Request Transaction Information | L2 Review Requested     | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | On     |

    @Etemp_SWIFT_EBE000320-5239
    Examples:
      | User                         | Action                          | Status Before           | Status After            | Org Unit           | Outcome             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L2 Investigator NO group | Request Transaction Information | L2 Pending              | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group | Request Transaction Information | L2 Information Received | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
      | TSS L2 Investigator NO group | Request Transaction Information | L2 Review Requested     | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | Off    |
      | TSS L2 Trainee NO group      | Request Transaction Information | L2 Pending              | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
      | TSS L2 Trainee NO group      | Request Transaction Information | L2 Information Received | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
      | TSS L2 Trainee NO group      | Request Transaction Information | L2 Review Requested     | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | Off    |

  @20-120
    @ignore
    @Functional
    @Positive
    @Workflows
    @BasePlat
    @Permissions
    @WLM
    @SWIFT
    @ChangingStatus
  Scenario Outline: 20-120 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Alert Source           | <Source>        |
      | Message ID             | <Message ID>    |
      | Organization Unit      | <Org Unit>      |
      | Check Reason           | <Check Reason>  |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
    And I add a comment and select the Don't Send Email option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4315_OFF
    Examples:
      | User                                  | Action                          | Status Before           | Status After            | Org Unit           | Outcome             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L3 Sanction Investigator NO group | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |

    @P3
    @EBE000320-4315_ON
    Examples:
      | User                                  | Action                          | Status Before           | Status After            | Org Unit           | Outcome             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L3 Sanction Investigator NO group | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
      | TSS L3 Sanction Investigator NO group | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
      | TSS L3 Sanction Investigator NO group | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
      | TSS L3 Sanction Investigator NO group | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
      | TSS L3 Fraud Investigator NO group    | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
      | TSS L3 Fraud Investigator NO group    | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
      | TSS L3 Fraud Investigator NO group    | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |
      | TSS L3 Fraud Investigator NO group    | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |
      | TSS L3 Sanction Trainee NO group      | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
      | TSS L3 Sanction Trainee NO group      | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
      | TSS L3 Sanction Trainee NO group      | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
      | TSS L3 Sanction Trainee NO group      | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
      | TSS L3 Fraud Trainee NO group         | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
      | TSS L3 Fraud Trainee NO group         | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
      | TSS L3 Fraud Trainee NO group         | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |
      | TSS L3 Fraud Trainee NO group         | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |

    @temp_SWIFT_EBE000320-5239
    Examples:
      | User                                  | Action                          | Status Before           | Status After            | Org Unit           | Outcome             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L3 Sanction Investigator NO group | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Investigator NO group    | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Trainee NO group      | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
      | TSS L3 Fraud Trainee NO group         | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |

  @20-121
    @ignore
    @Functional
    @Positive
    @Workflows
    @BasePlat
    @Permissions
    @WLM
    @SWIFT
    @ChangingStatus
  Scenario Outline: 20-121 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Alert Source           | <Source>        |
      | Message ID             | <Message ID>    |
      | Organization Unit      | <Org Unit>      |
      | Check Reason           | <Check Reason>  |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4315_OFF
    Examples:
      | User                                  | Action          | Status Before           | Status After            | Org Unit           | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L2 Investigator NO group          | Info Received   | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
      | TSS L2 Trainee NO group               | Info Received   | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |

      | TSS L3 Sanction Investigator NO group | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Trainee NO group      | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Trainee NO group         | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AA%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AA%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Trainee NO group      | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AA%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Trainee NO group         | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AA%    | Real Time | Fraud     | Off    |

    @P3
    @EBE000320-4315_ON
    Examples:
      | User                                  | Action          | Status Before           | Status After            | Org Unit           | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L2 Investigator NO group          | Info Received   | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | On     |
      | TSS L2 Trainee NO group               | Info Received   | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | On     |

      | TSS L3 Sanction Investigator NO group | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
      | TSS L3 Fraud Investigator NO group    | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
      | TSS L3 Sanction Trainee NO group      | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
      | TSS L3 Fraud Trainee NO group         | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
      | TSS L3 Sanction Investigator NO group | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AA%    | Real Time | Sanctions | On     |
      | TSS L3 Fraud Investigator NO group    | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AA%    | Real Time | Fraud     | On     |
      | TSS L3 Sanction Trainee NO group      | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AA%    | Real Time | Sanctions | On     |
      | TSS L3 Fraud Trainee NO group         | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AA%    | Real Time | Fraud     | On     |

    @temp_SWIFT_EBE000320-5239
    Examples:
      | User                                  | Action          | Status Before           | Status After            | Org Unit           | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | TSS L2 Investigator NO group          | Info Received   | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
      | TSS L2 Trainee NO group               | Info Received   | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Sanction Investigator NO group | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Trainee NO group      | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Trainee NO group         | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Investigator NO group | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AA%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Investigator NO group    | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AA%    | Real Time | Fraud     | Off    |
      | TSS L3 Sanction Trainee NO group      | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AA%    | Real Time | Sanctions | Off    |
      | TSS L3 Fraud Trainee NO group         | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AA%    | Real Time | Fraud     | Off    |

  @20-122
    @ignore
    @Functional
    @Negative
    @Workflows
    @BasePlat
    @Permissions
    @WLM
    @SWIFT
    @ActionUnavailable
  Scenario Outline: 20-122 Verify that "<User>" user cannot perform "<Action>" action from "<Status Before>" status on WLM SWIFT <Source> Alert Details screen (org unit: <Org Unit>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Alert Source           | <Source>        |
      | Message ID             | <Message ID>    |
      | Organization Unit      | <Org Unit>      |
      | Check Reason           | <Check Reason>  |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I cannot see the "<Action>" key action button on the WLM SWIFT Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4315_OFF
    Examples:
      | User                             | Action   | Status Before           | Org Unit           | Check Reason        | Message ID | Source    | 4-eyes |
      | TSS L1 Trainee NO group          | Escalate | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | Off    |
      | TSS L1 Trainee NO group          | Escalate | L1 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Off    |
      | TSS L1 Trainee NO group          | Release  | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | Off    |
      | TSS L1 Trainee NO group          | Release  | L1 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Off    |

      | TSS L2 Trainee NO group          | Escalate | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | Off    |
      | TSS L2 Trainee NO group          | Escalate | L2 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Off    |
      | TSS L2 Trainee NO group          | Escalate | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Off    |
      | TSS L2 Trainee NO group          | Escalate | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Off    |
      | TSS L2 Trainee NO group          | Release  | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | Off    |
      | TSS L2 Trainee NO group          | Release  | L2 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Off    |
      | TSS L2 Trainee NO group          | Release  | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Off    |
      | TSS L2 Trainee NO group          | Release  | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Off    |

      | TSS L3 Sanction Trainee NO group | Release  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Release  | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Release  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Release  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Release  | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Release  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Cancel   | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Cancel   | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Freeze   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Freeze   | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Freeze   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Freeze   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Freeze   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Seize    | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Seize    | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Seize    | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Seize    | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Seize    | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Disprove | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Disprove | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Disprove | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Disprove | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Disprove | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Disprove | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Disprove | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Disprove | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Disprove | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Disprove | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Concern  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Concern  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Concern  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Concern  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Concern  | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Concern  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Concern  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Concern  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Concern  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Concern  | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Batch     | Off    |

    @P3
    @EBE000320-4315_ON
    Examples:
      | User                                  | Action   | Status Before           | Org Unit           | Check Reason        | Message ID | Source    | 4-eyes |
      | TSS L1 Trainee NO group               | Escalate | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | On     |
      | TSS L1 Trainee NO group               | Escalate | L1 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-RR%    | Real Time | On     |
      | TSS L1 Trainee NO group               | Release  | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | On     |
      | TSS L1 Trainee NO group               | Release  | L1 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-RR%    | Real Time | On     |
      | TSS L1 Investigator NO group          | Release  | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | On     |
      | TSS L1 Investigator NO group          | Disprove | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Batch     | On     |

      | TSS L2 Trainee NO group               | Escalate | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | On     |
      | TSS L2 Trainee NO group               | Escalate | L2 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-RR%    | Real Time | On     |
      | TSS L2 Trainee NO group               | Escalate | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | On     |
      | TSS L2 Trainee NO group               | Escalate | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | On     |
      | TSS L2 Trainee NO group               | Release  | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | On     |
      | TSS L2 Trainee NO group               | Release  | L2 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-RR%    | Real Time | On     |
      | TSS L2 Trainee NO group               | Release  | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | On     |
      | TSS L2 Trainee NO group               | Release  | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | On     |
      | TSS L2 Investigator NO group          | Release  | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | On     |
      | TSS L2 Investigator NO group          | Release  | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | On     |
      | TSS L2 Investigator NO group          | Release  | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | On     |
      | TSS L2 Investigator NO group          | Disprove | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Batch     | On     |
      | TSS L2 Investigator NO group          | Disprove | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Batch     | On     |
      | TSS L2 Investigator NO group          | Disprove | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Batch     | On     |

      | TSS L3 Sanction Trainee NO group      | Release  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Release  | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Release  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Release  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Release  | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Release  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
      | TSS L3 Sanction Investigator NO group | Release  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
      | TSS L3 Sanction Investigator NO group | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
      | TSS L3 Sanction Investigator NO group | Release  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
      | TSS L3 Sanction Investigator NO group | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
      | TSS L3 Fraud Investigator NO group    | Release  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
      | TSS L3 Fraud Investigator NO group    | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
      | TSS L3 Fraud Investigator NO group    | Release  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
      | TSS L3 Fraud Investigator NO group    | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Cancel   | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Cancel   | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
      | TSS L3 Sanction Investigator NO group | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
      | TSS L3 Sanction Investigator NO group | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
      | TSS L3 Sanction Investigator NO group | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
      | TSS L3 Sanction Investigator NO group | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
      | TSS L3 Fraud Investigator NO group    | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
      | TSS L3 Fraud Investigator NO group    | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
      | TSS L3 Fraud Investigator NO group    | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
      | TSS L3 Fraud Investigator NO group    | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Freeze   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Freeze   | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Freeze   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Freeze   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Freeze   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
      | TSS L3 Sanction Investigator NO group | Freeze   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
      | TSS L3 Sanction Investigator NO group | Freeze   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
      | TSS L3 Sanction Investigator NO group | Freeze   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
      | TSS L3 Sanction Investigator NO group | Freeze   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Seize    | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Seize    | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Seize    | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Seize    | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
      | TSS L3 Fraud Trainee NO group         | Seize    | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
      | TSS L3 Fraud Investigator NO group    | Seize    | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
      | TSS L3 Fraud Investigator NO group    | Seize    | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
      | TSS L3 Fraud Investigator NO group    | Seize    | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
      | TSS L3 Fraud Investigator NO group    | Seize    | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
      | TSS L3 Sanction Trainee NO group      | Disprove | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Batch     | On     |
      | TSS L3 Sanction Trainee NO group      | Disprove | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Batch     | On     |
      | TSS L3 Sanction Trainee NO group      | Disprove | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Batch     | On     |
      | TSS L3 Sanction Trainee NO group      | Disprove | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Batch     | On     |
      | TSS L3 Sanction Trainee NO group      | Disprove | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Batch     | On     |
      | TSS L3 Fraud Trainee NO group         | Disprove | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Batch     | On     |
      | TSS L3 Fraud Trainee NO group         | Disprove | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Batch     | On     |
      | TSS L3 Fraud Trainee NO group         | Disprove | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Batch     | On     |
      | TSS L3 Fraud Trainee NO group         | Disprove | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Batch     | On     |
      | TSS L3 Fraud Trainee NO group         | Disprove | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Batch     | On     |
      | TSS L3 Sanction Investigator NO group | Disprove | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Batch     | On     |
      | TSS L3 Sanction Investigator NO group | Disprove | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Batch     | On     |
      | TSS L3 Sanction Investigator NO group | Disprove | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Batch     | On     |
      | TSS L3 Sanction Investigator NO group | Disprove | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Batch     | On     |
      | TSS L3 Fraud Investigator NO group    | Disprove | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Batch     | On     |
      | TSS L3 Fraud Investigator NO group    | Disprove | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Batch     | On     |
      | TSS L3 Fraud Investigator NO group    | Disprove | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Batch     | On     |
      | TSS L3 Fraud Investigator NO group    | Disprove | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Batch     | On     |
      | TSS L3 Sanction Trainee NO group      | Concern  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Batch     | On     |
      | TSS L3 Sanction Trainee NO group      | Concern  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Batch     | On     |
      | TSS L3 Sanction Trainee NO group      | Concern  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Batch     | On     |
      | TSS L3 Sanction Trainee NO group      | Concern  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Batch     | On     |
      | TSS L3 Sanction Trainee NO group      | Concern  | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Batch     | On     |
      | TSS L3 Fraud Trainee NO group         | Concern  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Batch     | On     |
      | TSS L3 Fraud Trainee NO group         | Concern  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Batch     | On     |
      | TSS L3 Fraud Trainee NO group         | Concern  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Batch     | On     |
      | TSS L3 Fraud Trainee NO group         | Concern  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Batch     | On     |
      | TSS L3 Fraud Trainee NO group         | Concern  | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Batch     | On     |
      | TSS L3 Sanction Investigator NO group | Concern  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Batch     | On     |
      | TSS L3 Sanction Investigator NO group | Concern  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Batch     | On     |
      | TSS L3 Sanction Investigator NO group | Concern  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Batch     | On     |
      | TSS L3 Sanction Investigator NO group | Concern  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Batch     | On     |
      | TSS L3 Fraud Investigator NO group    | Concern  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Batch     | On     |
      | TSS L3 Fraud Investigator NO group    | Concern  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Batch     | On     |
      | TSS L3 Fraud Investigator NO group    | Concern  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Batch     | On     |
      | TSS L3 Fraud Investigator NO group    | Concern  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Batch     | On     |

    @temp_SWIFT_EBE000320-5239
    Examples:
      | User                             | Action   | Status Before           | Org Unit           | Check Reason        | Message ID | Source    | 4-eyes |
      | TSS L1 Trainee NO group          | Escalate | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | Off    |
      | TSS L1 Trainee NO group          | Escalate | L1 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Off    |
      | TSS L1 Trainee NO group          | Release  | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | Off    |
      | TSS L1 Trainee NO group          | Release  | L1 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Off    |

      | TSS L2 Trainee NO group          | Escalate | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | Off    |
      | TSS L2 Trainee NO group          | Escalate | L2 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Off    |
      | TSS L2 Trainee NO group          | Escalate | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Off    |
      | TSS L2 Trainee NO group          | Escalate | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Off    |
      | TSS L2 Trainee NO group          | Release  | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | Off    |
      | TSS L2 Trainee NO group          | Release  | L2 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Off    |
      | TSS L2 Trainee NO group          | Release  | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Off    |
      | TSS L2 Trainee NO group          | Release  | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Off    |

      | TSS L3 Sanction Trainee NO group | Release  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Release  | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Release  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Release  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Release  | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Release  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Cancel   | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Cancel   | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Freeze   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Freeze   | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Freeze   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Freeze   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Freeze   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Seize    | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Seize    | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Seize    | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Seize    | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | Off    |
      | TSS L3 Fraud Trainee NO group    | Seize    | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | Off    |
      | TSS L3 Sanction Trainee NO group | Disprove | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Disprove | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Disprove | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Disprove | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Disprove | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Disprove | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Disprove | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Disprove | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Disprove | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Disprove | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Concern  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Concern  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Concern  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Concern  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Batch     | Off    |
      | TSS L3 Sanction Trainee NO group | Concern  | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Concern  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Concern  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Concern  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Concern  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Batch     | Off    |
      | TSS L3 Fraud Trainee NO group    | Concern  | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Batch     | Off    |

  @20-123
    @ignore
    @Functional
    @Positive
    @Workflows
    @WLM
    @SWIFT
    @AutomatedEscalation
  Scenario Outline: 20-123 Verify that Automated Escalation works for WLM SWIFT <Source> alerts (org unit: <Organization Unit>, match: <Match>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value               |
      | Created Between (From) | 01/01/2018          |
      | Alert Source           | <Source>            |
      | Message ID             | <Message ID>        |
      | Organization Unit      | <Organization Unit> |
      | Check Reason           | <Check Reason>      |
      | Active/Inactive        | Active              |
      | Status                 | L3 Pending          |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that match outcomes are empty on WLM SWIFT Alert Details screen
    And I assert that audit log contains entry with following data on WLM SWIFT Alert Details Screen
      | Comment                              | Performed By   | From Status | To Status  | Reason   |
      | 'Automatic escalation to L3 Pending' | admin lastname | L1 New      | L3 Pending | Escalate |
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4315
    Examples:
      | User                                      | Organization Unit    | Check Reason        | Message ID | Source    | Match     |
      | International Units Investigator GB group | Nordea Bank London   | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions |
      | International Units Investigator GB group | Nordea Bank London   | tss_g_fraud_iban    | %L1-N%     | Real Time | Fraud     |
      | International Units Investigator GB group | Nordea Bank London   | tss_g_sanc_ind_name | %L1-N%     | Batch     | Sanctions |
      | International Units Investigator GB group | Nordea Bank London   | tss_g_fraud_iban    | %L1-N%     | Batch     | Fraud     |
      | International Units Investigator CN group | Nordea Bank Shanghai | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions |
      | International Units Investigator CN group | Nordea Bank Shanghai | tss_g_fraud_iban    | %L1-N%     | Real Time | Fraud     |
      | International Units Investigator CN group | Nordea Bank Shanghai | tss_g_sanc_ind_name | %L1-N%     | Batch     | Sanctions |
      | International Units Investigator CN group | Nordea Bank Shanghai | tss_g_fraud_iban    | %L1-N%     | Batch     | Fraud     |

  @20-124
    @ignore
    @Functional
    @Positive
    @Workflows
    @BasePlat
    @Permissions
    @WLM
    @SWIFT
    @CPL
  Scenario Outline: 20-124 Verify that "<User>" user can request adding transaction to CPL through "<Action>" workflow action on WLM SWIFT <Source> Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2018     |
      | Alert Source           | <Source>       |
      | Message ID             | <Message ID>   |
      | Check Reason           | <Check Reason> |
      | Active/Inactive        | Active         |
      | Status                 | L3 Pending     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
    And I select Request Adding to CPL action and Click Save on EIM Action Comment screen
    And I add "<Comment>" and click Save and submit on CPL Comment screen
    Then I assert that I do not see any error or warning message
    And I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "CPL Administrator"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "New" status on CPL Requests screen
    And I filter results by "Comment" column with "<Comment>" value
    Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4315
    Examples:
      | User                                  | Action  | Status After | Outcome                             | Message ID | Check Reason        | Source    | Comment                                                                 |
      | TSS L3 Sanction Investigator NO group | Cancel  | L3 Cancelled | Sanctions: Cancel - Company Policy  | %L3-P%     | tss_g_sanc_ind_name | Real Time | Request adding to CPL / Cancel / TSS L3 Sanction Investigator NO group  |
      | TSS L3 Sanction Investigator NO group | Freeze  | L3 Frozen    | Sanctions: Freeze                   | %L3-P%     | tss_g_sanc_ind_name | Real Time | Request adding to CPL / Freeze / TSS L3 Sanction Investigator NO group  |
      | TSS L3 Sanction Investigator NO group | Concern | L3 Concern   | Sanctions: Concern - Company Policy | %L3-P%     | tss_g_sanc_ind_name | Batch     | Request adding to CPL / Concern / TSS L3 Sanction Investigator NO group |

  @20-125
    @ignore
    @Functional
    @Negative
    @Workflows
    @BasePlat
    @Permissions
    @WLM
    @SWIFT
    @CPL
  Scenario Outline: 20-125 Verify that "<User>" user cannot request adding transaction to CPL through "<Action>" workflow action on WLM SWIFT <Source> Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2018     |
      | Alert Source           | <Source>       |
      | Message ID             | <Message ID>   |
      | Check Reason           | <Check Reason> |
      | Active/Inactive        | Active         |
      | Status                 | L3 Pending     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
    Then I assert that following options are not displayed on the EIM Action Comment screen
      | Request Adding to CPL |
    And I click "Cancel" button on CPL Comment screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-4315
    Examples:
      | User                               | Action  | Outcome                       | Message ID | Check Reason     | Source    |
      | TSS L3 Fraud Investigator NO group | Cancel  | Fraud: Cancel - Fraud Concern | %L3-P%     | tss_g_fraud_iban | Real Time |
      | TSS L3 Fraud Investigator NO group | Seize   | Fraud: Seize                  | %L3-P%     | tss_g_fraud_iban | Real Time |
      | TSS L3 Fraud Investigator NO group | Concern | Fraud: Concern – Fraud        | %L3-P%     | tss_g_fraud_iban | Batch     |

  @20-126
    @ignore
    @Functional
    @Positive
    @Workflows
    @WLM
    @SWIFT
    @Outcomes
    @P3
    @EBE000320-4315
  Scenario Outline: 20-126 Verify that all required match outcomes are present in "Outcome" dropdown on WLM SWIFT <Source> Alert Details screen (status: <Status>)
    When I log into NetReveal as "TSS L1 Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value        |
      | Created Between (From) | 01/01/2018   |
      | Alert Source           | <Source>     |
      | Message ID             | <Message ID> |
      | Active/Inactive        | Active       |
      | Status                 | <Status>     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown contains following options on WLM SWIFT Alert Details screen:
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
      | Status              | Message ID | Source    |
      | L1 New              | %L1-N%     | Real Time |
      | L1 Review Requested | %L1-RR%    | Real Time |
      | L1 New              | %L1-N%     | Batch     |
      | L1 Review Requested | %L1-RR%    | Batch     |

  @20-127
    @ignore
    @Functional
    @Positive
    @Workflows
    @WLM
    @SWIFT
    @Outcomes
    @P3
    @EBE000320-4315
  Scenario Outline: 20-127 Verify that all required match outcomes are present in "Outcome" dropdown on WLM SWIFT <Source> Alert Details screen (status: <Status>)
    When I log into NetReveal as "TSS L2 Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value        |
      | Created Between (From) | 01/01/2018   |
      | Alert Source           | <Source>     |
      | Message ID             | <Message ID> |
      | Active/Inactive        | Active       |
      | Status                 | <Status>     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown contains following options on WLM SWIFT Alert Details screen:
      | Pass - Permissible Sectoral |
      | Pass - False Positive       |
      | Escalate to L3              |
      | Request Information         |
    And I am on Main Menu
    And I log out

    Examples:
      | Status                  | Message ID | Source    |
      | L2 Pending              | %L2-P%     | Real Time |
      | L2 Review Requested     | %L2-RR%    | Real Time |
      | L2 Awaiting Information | %L2-AI%    | Real Time |
      | L2 Information Received | %L2-IR%    | Real Time |
      | L2 Pending              | %L2-P%     | Batch     |
      | L2 Review Requested     | %L2-RR%    | Batch     |
      | L2 Awaiting Information | %L2-AI%    | Batch     |
      | L2 Information Received | %L2-IR%    | Batch     |

  @20-128
    @ignore
    @Functional
    @Positive
    @Workflows
    @WLM
    @SWIFT
    @Outcomes
    @P3
    @EBE000320-4315
  Scenario Outline: 20-128 Verify that all required Sanctions match outcomes are present in "Outcome" dropdown on WLM SWIFT Real Time Alert Details screen (status: <Status>)
    When I log into NetReveal as "TSS L3 Sanction Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value               |
      | Created Between (From) | 01/01/2018          |
      | Alert Source           | Real Time           |
      | Message ID             | <Message ID>        |
      | Check Reason           | tss_g_sanc_ind_name |
      | Active/Inactive        | Active              |
      | Status                 | <Status>            |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown contains following options on WLM SWIFT Alert Details screen:
      | Sanctions: Pass - False Positive                |
      | Sanctions: Pass - No US Nexus                   |
      | Sanctions: Pass - Sectoral Sanction             |
      | Sanctions: Pass - GFCC Exemption in Place       |
      | Sanctions: Permissible - General Licence        |
      | Sanctions: Permissible - Specific Licence       |
      | Sanctions: Permissible - Other                  |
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
      | Status                  | Message ID |
      | L3 Pending              | %L3-P%     |
      | L3 Review Requested     | %L3-RR%    |
      | L3 Awaiting Information | %L3-AI%    |
      | L3 Information Received | %L3-IR%    |
      | L3 Awaiting Advice      | %L3-AA%    |
      | L3 Advice Received      | %L3-AR%    |

  @20-129
    @ignore
    @Functional
    @Positive
    @Workflows
    @WLM
    @SWIFT
    @Outcomes
    @P3
    @EBE000320-4315
  Scenario Outline: 20-129 Verify that all required Sanctions match outcomes are present in "Outcome" dropdown on WLM SWIFT Batch Alert Details screen (status: <Status>)
    When I log into NetReveal as "TSS L3 Sanction Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value               |
      | Created Between (From) | 01/01/2018          |
      | Alert Source           | Batch               |
      | Message ID             | <Message ID>        |
      | Check Reason           | tss_g_sanc_ind_name |
      | Active/Inactive        | Active              |
      | Status                 | <Status>            |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown contains following options on WLM SWIFT Alert Details screen:
      | Sanctions: Pass - False Positive          |
      | Sanctions: Pass - No US Nexus             |
      | Sanctions: Pass - Sectoral Sanction       |
      | Sanctions: Pass - GFCC Exemption in Place |
      | Sanctions: Permissible - General Licence  |
      | Sanctions: Permissible - Specific Licence |
      | Sanctions: Permissible - Other            |
      | Sanctions: Concern - Company Policy       |
      | Sanctions: Concern - Sanctions            |
      | Sanctions: Concern - Lack of Information  |
      | Sanctions: Concern - AML                  |
      | Sanctions: Concern - Other Reason         |
      | Request Advice                            |
      | Request Information                       |
    And I am on Main Menu
    And I log out

    Examples:
      | Status                  | Message ID |
      | L3 Pending              | %L3-P%     |
      | L3 Review Requested     | %L3-RR%    |
      | L3 Awaiting Information | %L3-AI%    |
      | L3 Information Received | %L3-IR%    |
      | L3 Awaiting Advice      | %L3-AA%    |
      | L3 Advice Received      | %L3-AR%    |

  @20-130
    @ignore
    @Functional
    @Positive
    @Workflows
    @WLM
    @SWIFT
    @Outcomes
    @P3
    @EBE000320-4315
  Scenario Outline: 20-130 Verify that all required Fraud match outcomes are present in "Outcome" dropdown on WLM SWIFT Real Time Alert Details screen (status: <Status>)
    When I log into NetReveal as "TSS L3 Fraud Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value            |
      | Created Between (From) | 01/01/2018       |
      | Alert Source           | Real Time        |
      | Message ID             | <Message ID>     |
      | Check Reason           | tss_g_fraud_iban |
      | Active/Inactive        | Active           |
      | Status                 | <Status>         |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown contains following options on WLM SWIFT Alert Details screen:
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
      | Status                  | Message ID |
      | L3 Pending              | %L3-P%     |
      | L3 Review Requested     | %L3-RR%    |
      | L3 Awaiting Information | %L3-AI%    |
      | L3 Information Received | %L3-IR%    |
      | L3 Awaiting Advice      | %L3-AA%    |
      | L3 Advice Received      | %L3-AR%    |

  @20-131
    @ignore
    @Functional
    @Positive
    @Workflows
    @WLM
    @SWIFT
    @Outcomes
    @P3
    @EBE000320-4315
  Scenario Outline: 20-131 Verify that all required Fraud match outcomes are present in "Outcome" dropdown on WLM SWIFT Batch Alert Details screen (status: <Status>)
    When I log into NetReveal as "TSS L3 Fraud Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value            |
      | Created Between (From) | 01/01/2018       |
      | Alert Source           | Batch            |
      | Message ID             | <Message ID>     |
      | Check Reason           | tss_g_fraud_iban |
      | Active/Inactive        | Active           |
      | Status                 | <Status>         |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown contains following options on WLM SWIFT Alert Details screen:
      | Fraud: Pass - False Positive       |
      | Fraud: Concern – Fraud             |
      | Fraud: Concern – AML               |
      | Fraud: Concern – Misuse of Account |
      | Request Advice                     |
      | Request Information                |
    And I am on Main Menu
    And I log out

    Examples:
      | Status                  | Message ID |
      | L3 Pending              | %L3-P%     |
      | L3 Review Requested     | %L3-RR%    |
      | L3 Awaiting Information | %L3-AI%    |
      | L3 Information Received | %L3-IR%    |
      | L3 Awaiting Advice      | %L3-AA%    |
      | L3 Advice Received      | %L3-AR%    |