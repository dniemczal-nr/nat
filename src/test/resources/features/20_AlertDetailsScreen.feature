#mvn clean verify -Dtags="@20" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@20
@NetReveal
@AlertDetailsScreen

Feature: 20 Alert Details Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @20-1
  @WLM
  @Permissions
  @P2
  @Visibility
  @Screens
  @Negative
  @AlertDetailsScreenToolbar
  @MyCasesButton
  @CreateNewCaseButton
  @WlmRtSwift
  @TssLevel1
  @Functional
  @EBE000320-625
  Scenario Outline: 20-1 Verify that logged user can't see My Cases button in Alert Details screen toolbar
    When I log into NetReveal as "<User>"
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
    And I open the first not locked alert from the search results list
    Then I don't see "My Cases button" on toolbar on Alert Details screen
    And I don't see "Create New Case button" on toolbar on Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          | Alert Source | Type/Sub-Type          | Data Source |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Real Time    | Filtering Transactions | SWIFT       |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Real Time    | Filtering Transactions | SWIFT       |
      | WLM Real-Time L1 Investigator 4-eyes Required | Real Time    | Filtering Transactions | SWIFT       |

  @ignore
  @20-2
  @WLM
  @Permissions
  @P2
  @Screens
  @Functional
  @Visibility
  @Positive
  @TssLevel1
  @EBE000320-625
  Scenario Outline: 20-2 Verify that logged user with <User> role can see the Related Alerts section
    When I log into NetReveal as "<User>"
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
    And I open the first not locked alert from the search results list
    Then I can see Related Alerts tab
    When I go to Related Alerts tab
    Then I can see related alerts in the related alerts tab
    And I am on Main Menu
    And I log out

    Examples:
      | User                        |
      | WLM Real-Time L1 Supervisor |

  @ignore
  @20-9
  @WLM
  @Permissions
  @Visibility
  @Screens
  @TssLevel1
  @Negative
  @ActionOutcome
  @WlmRtSwift
  @AllMatchesTab
  @Functional
  @EBE000320-625
  @EBE000320-624
  Scenario Outline: 20-9 Verify that logged <User> can't see <Button> button in All Matches section
    When I log into NetReveal as "<User>"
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
    And I open the first not locked alert from the search results list
    Then I don't see "<Button>" button on Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          | Alert Source | Type/Sub-Type          | Data Source | Button  |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Real Time    | Filtering Transactions | SWIFT       | Exclude |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Real Time    | Filtering Transactions | SWIFT       | Exclude |
      | WLM Real-Time L1 Investigator 4-eyes Required | Real Time    | Filtering Transactions | SWIFT       | Exclude |
      | WLM Real-Time L1 Supervisor                   | Real Time    | Filtering Transactions | SWIFT       | Exclude |

  @ignore
  @20-11
  @WLM
  @Permissions
  @P2
  @TssLevel1
  @Workflows
  @WorkflowLevel1
  @Positive
  @ActionEscalate
  @ChangingStatus
  @EBE000320-622
  Scenario Outline: 20-11 Verify that logged user with <User> role can Escalate an alert (<Status Before> -> <Status After>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list
    And I go to Alert Details tab
    And I note down opened alertID
    And I provide outcome "Escalate to L2" for all matches
    Then I see "Escalate" button in Key Actions section on Alert Details screen
    When I go to EIM: screen by clicking on "Escalate" button
    And I select Get next alert Action on Save and save changes
    Then I assert that changed alert has now status "<Status After>"
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          | Status Before    | Status After |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Pending 2    |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Pending 2    |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Pending 2    |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Pending 2    |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Pending 2    |

  @ignore
  @20-12
  @WLM
  @Permissions
  @P2
  @TssLevel1
  @Workflows
  @WorkflowLevel1
  @Positive
  @ActionAssign
  @NonChangingStatus
  @EBE000320-623
  Scenario Outline: 20-12 Verify that logged user with <User> role can Assign an alert to another user (<Status> -> <Status>, Assigned)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list
    And I go to Alert Details tab
    And I note down opened alert status
    Then I see "Assign" button in Key Actions section on Alert Details screen
    When I go to Search EIM User screen by clicking on Assign button
    And I search for "%admin%" Name in Find User section
    And I select "admin lastname" from search results list in Matching Users section
    And I go to Alert Details tab
    Then I see that "admin lastname" is displayed in Assigned To field
    And The alert is still in status "<string>" on Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                        | Status           |
      | WLM Real-Time L1 Supervisor | New              |
      | WLM Real-Time L1 Supervisor | Review Requested |

  @ignore
  @20-13
  @WLM
  @Permissions
  @P2
  @Workflows
  @TssLevel1
  @WorkflowLevel1
  @Positive
  @ActionRelease
  @ChangingStatus
  @EBE000320-622
  Scenario Outline: 20-13 Verify that logged user with <User> role can Release an alert (<Status Before> -> <Status After>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list
    And I go to Alert Details tab
    And I note down opened alertID
    And I provide outcome "NSI - Vessel not Individual" for all matches
    Then I see "Release" button in Key Actions section on Alert Details screen
    When I go to EIM: screen by clicking on "Release" button
    And I select Get next alert Action on Save and save changes
    Then I assert that changed alert has now status "<Status After>"
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          | Status Before    | Status After     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Review Requested |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Released         |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Released         |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Released         |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Review Requested |

  @ignore
  @20-14
  @WLM
  @Permissions
  @P2
  @TssLevel1
  @Workflows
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
  @EBE000320-622
  Scenario Outline: 20-14 Verify that logged user with <User> role cannot <Button> an alert in status <Status>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list
    Then I cannot see "<Button>" button in Key Actions sections on SWIFT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          | Status           | Button                          |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Request Block                   |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Request Transaction Information |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Block                           |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Assign                          |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Assign                          |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Request Block                   |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Request Transaction Information |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Block                           |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Assign                          |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Assign                          |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Request Block                   |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Request Transaction Information |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Block                           |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Assign                          |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Assign                          |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Escalate                        |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Release                         |

  @ignore
  @20-15
  @WLM
  @Permissions
  @P2
  @TssLevel1
  @Workflows
  @WorkflowLevel1
  @Positive
  @ActionAddNote
  @NonChangingStatus
  @EBE000320-623
  Scenario Outline: 20-15 Verify that logged user with <User> role can Add Note to an alert
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | New                    |
    And I open the first not locked alert from the search results list
    And I go to Notes tab
    Then I can see the Add Note icon
    When I click on Add a note to alert icon, populate the text field with "Test" value on Add Note pop-up and save changes
    Then A record "Test" is added in the Notes tab
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @ignore
  @20-16
  @WLM
  @Permissions
  @P2
  @Permissions
  @Visibility
  @Negative
  @RelatedAlertsTab
  @TssLevel1
  @Functional
  @EBE000320-625
  Scenario Outline: 20-16 Verify that logged user with <User> role can't see the Related Alerts section
    When I log into NetReveal as "<User>"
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
    And I open the first not locked alert from the search results list
    Then I can't see Related Alerts tab
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @20-17
  @NetRevealSanity
  @WLM
  @FilteringTransactions
  @Batch
  @P1
  @ChangingStatus
  @ActionMatch
  @ActionConfirm
  @Positive
  @Functional
  Scenario: Match and Confirm Filtering Transactions Batch Alert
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
    And I open the first not locked alert from the search results list
    And I go to EIM: screen by clicking on "Assign" button
    And I search for "admin lastname" Name in Find User section
    And I select "admin lastname" from search results list in Matching Users section
    And I add comment in Action Comment Section and click Save button
    Then I see that "admin lastname" is displayed in Assigned To field
    When I go to EIM: screen by clicking on "Match" button
    And Success message is displayed
    And I go to EIM: screen by clicking on "Confirm" button
    And I add comment in Action Comment Section and click Save button
    Then I see alert in status "Confirmed" on Alert Details screen
    When I am on Main Menu
    Then I log out

  @20-18
  @NetRevealSanity
  @WLM
  @Sanctions&Pep
  @RealTime
  @P1
  @ChangingStatus
  @ActionMatch
  @Positive
  @Functional
  Scenario: Match Sanctions & Pep alert
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Active/Inactive        | Active          |
      | Status                 | New             |
      | Type/Sub-Type          | Sanctions & PEP |
    And I open the first not locked alert from the search results list
    And I go to EIM: screen by clicking on "Assign" button
    And I search for "admin lastname" Name in Find User section
    And I select "admin lastname" from search results list in Matching Users section
    And I add comment in Action Comment Section and click Save button
    Then I see that "admin lastname" is displayed in Assigned To field
    When I go to EIM: screen by clicking on "Match" button
    Then I see alert in status "Suspected" on Alert Details screen
    When I am on Main Menu
    Then I log out

  @20-19
  @NetRevealSanity
  @AML
  @P1
  @ActionLinkToExistingCase
  @ChangingStatus
  @Positive
  @Functional
  Scenario Outline: <User> can perform workflow action <Action> that changes <StatusBefore> AML Alert status to <Status>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2000     |
      | Active/Inactive        | Active         |
      | Status                 | <StatusBefore> |
      | Type/Sub-Type          | AML            |
    And I open the first not locked alert from the search results list
    And I go to EIM: screen by clicking on "<Action>" button
    And I provide and submit a search criteria on All Cases screen:
      | field           | value |
      | Case Identifier | c%    |
    And I link an alert to the first matching case
    And I add comment in Action Comment Section and click Save button
    Then I see alert in status "<StatusAfter>" on Alert Details screen
    When I am on Main Menu
    Then I log out

    Examples:
      | User  | StatusBefore | Action                | StatusAfter |
      | admin | New          | Link to Existing Case | Linked      |
      | admin | Triage       | Link to Existing Case | Linked      |

  @20-20
  @NetRevealSanity
  @AML
  @P1
  @ActionCloseAsSuspicious
  @ActionCloseAsNonSuspicious
  @ChangingStatus
  @Positive
  @Functional
  Scenario Outline: <User> can perform workflow action <Action> that changes <StatusBefore> AML Alert status to <Status>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2000     |
      | Active/Inactive        | Active         |
      | Status                 | <StatusBefore> |
      | Type/Sub-Type          | AML            |
    And I open the first not locked alert from the search results list
    And I go to EIM: screen by clicking on "<Action>" button
    And I add comment in Action Comment Section and click Save button
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | testCaseAmlSa             |
      | Description       | testCaseAmlSa             |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    Then I see alert in status "<StatusAfter>" on Alert Details screen
    When I am on Main Menu
    Then I log out

    Examples:
      | User  | StatusBefore | Action           | StatusAfter |
      | admin | Triage       | Link to New Case | Linked      |
      | admin | New          | Link to New Case | Linked      |

  @20-21
  @NetRevealSanity
  @AML
  @P1
  @ActionLinkToCurrentCase
  @ChangingStatus
  @Positive
  @Functional
  Scenario Outline: <User> can perform workflow action <Action> that changes <StatusBefore> AML Alert status to <Status>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | testCase                  |
      | Description       | testCase                  |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    And In Key Actions section I click on "Assign" button on Case Details screen
    And I search for "admin lastname" Name in Find User section
    And I click on link with text: "admin lastname"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that Case is assigned to "admin lastname"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2000     |
      | Active/Inactive        | Active         |
      | Status                 | <StatusBefore> |
      | Type/Sub-Type          | AML            |
    And I open the first not locked alert from the search results list
    And I go to EIM: screen by clicking on "<Action>" button
    And I add comment in Action Comment Section and click Save button
    Then I see alert in status "<StatusAfter>" on Alert Details screen
    When I am on Main Menu
    Then I log out

    Examples:
      | User  | StatusBefore | Action               | StatusAfter |
      | admin | New          | Link to Current Case | Linked      |
      | admin | Triage       | Link to Current Case | Linked      |

  @20-22
  @NetRevealSanity
  @AML
  @P1
  @ActionCloseAsSuspicious
  @ActionCloseAsNonSuspicious
  @ActionReOpen
  @ActionUnlink
  @ChangingStatus
  @Positive
  @Functional
  Scenario Outline: <User> can perform workflow action <Action> that changes <StatusBefore> AML Alert status to <Status>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2000        |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <StatusBefore>    |
      | Type/Sub-Type          | AML               |
    And I open the first not locked alert from the search results list
    And I go to EIM: screen by clicking on "<Action>" button
    And I add comment in Action Comment Section and click Save button
    Then I see alert in status "<StatusAfter>" on Alert Details screen
    When I am on Main Menu
    Then I log out

    Examples:
      | User  | Active/Inactive | StatusBefore          | Action                  | StatusAfter           |
      | admin | Active          | New                   | Close as Suspicious     | Closed Suspicious     |
      | admin | Active          | New                   | Close as Non Suspicious | Closed Non Suspicious |
      | admin | Active          | Triage                | Close as Suspicious     | Closed Suspicious     |
      | admin | Active          | Triage                | Close as Non Suspicious | Closed Non Suspicious |
      | admin | Active          | Linked                | Unlink                  | Triage                |

      | admin | Inactive        | Closed Suspicious     | Reopen                  | Triage                |
      | admin | Inactive        | Closed Non Suspicious | Reopen                  | Triage                |

      | admin | Active          | Triage                | Escalate                | Escalated             |
      | admin | Active          | Escalate              | Escalate to Triage      | Triage                |

  @20-23
  @NetRevealSanity
  @AML
  @P1
  @ActionClose
  @ActionReopen
  @ChangingStatus
  @Positive
  @Functional
  Scenario: AML Investigator can perform workflow action can close and reopen AML Alert linked to a case
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    And I go to EIM: screen by clicking on "Link to New Case" button
    And I add comment in Action Comment Section and click Save button
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | testCase                  |
      | Description       | testCase                  |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    And I open case related to the alert
    And In Key Actions section I click on "Close" button on Case Details screen
    And I add comment in Action Comment Section and click Save button
    And I go to the previous screen by clicking Back button
    Then I see alert in status "Linked Closed" on Alert Details screen
    When I open case related to the alert
    And In Key Actions section I click on "Re-Open" button on Case Details screen
    And I add comment in Action Comment Section and click Save button
    And I go to the previous screen by clicking Back button
    Then I see alert in status "Linked" on Alert Details screen
    When I am on Main Menu
    Then I log out

  @20-24
  @NetRevealSanity
  @AML
  @P1
  @ActionCloseAsSuspicious
  @ActionCloseAsNonSuspicious
  @ChangingStatus
  @Positive
  @Functional
  Scenario Outline: <User> can perform workflow action <Action> that changes <StatusBefore> AML Alert status to <Status>
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2000     |
      | Active/Inactive        | Active         |
      | Status                 | <StatusBefore> |
      | Type/Sub-Type          | AML            |
    And I open the first not locked alert from the search results list
    And I go to EIM: screen by clicking on "<Action>" button
    And I add comment in Action Comment Section and click Save button
    And I search for "<User>" Name in Find User section
    And I select "<User>" from search results list in Matching Users section
    Then I see that "<User>" is displayed in Assigned To field
    And I see alert in status "<StatusAfter>" on Alert Details screen
    When I am on Main Menu
    Then I log out

    Examples:
      | User           | StatusBefore | Action | StatusAfter |
      | admin lastname | New          | Assign | Triage      |
      | admin lastname | Triage       | Assign | Triage      |
#      | amlinvestigator | Escalated    | Assign | Escalated   |
#
#      | amlsupervisor   | New          | Assign | Triage      |
#      | amlsupervisor   | Triage       | Assign | Triage      |
#      | amlsupervisor   | Escalated    | Assign | Escalated   |

  @20-25
  @NetRevealSanity
  @AML
  @P1
  @ActionCloseAsSuspicious
  @ActionCloseAsNonSuspicious
  @NotChangingStatus
  @Positive
  @Functional
  Scenario Outline: <User> can perform workflow action <Action> that changes <StatusBefore> AML Alert status to <Status>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                     |
      | Created Between (From) | 01/01/2000                |
      | Active/Inactive        | Active                    |
      | Status                 | <StatusBefore>            |
      | Type/Sub-Type          | AML - Suspicious Activity |
    And I open the first not locked alert from the search results list
    And I go to EIM: screen by clicking on "<Action>" button
    And I add comment in Action Comment Section and click Save button
    And I search for "<User>" Name in Find User section
    And I select "<User>" from search results list in Matching Users section
    Then I see that "<User>" is displayed in Assigned To field
    And I see alert in status "<StatusAfter>" on Alert Details screen
    When I am on Main Menu
    Then I log out

    Examples:
      | User  | StatusBefore | Action | StatusAfter |
      | admin | New          | Edit   | New         |
      | admin | Triage       | Edit   | Triage      |
      | admin | Linked       | Edit   | Linked      |

  @20-26
  @AML
  @P1
  @Negative
  @Functional
  Scenario Outline: <User> can perform workflow action <Action> that changes <StatusBefore> AML Alert status to <Status>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2000        |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |
      | Type/Sub-Type          | AML               |
    And I open the first not locked alert from the search results list
    Then Key Actions section is empty on Alert Details screen
    When I am on Main Menu
    Then I log out

    Examples:
      | User  | Active/Inactive | Status                |
      | admin | Active          | New                   |
      | admin | Active          | Triage                |
      | admin | Active          | Escalated             |
      | admin | Active          | Linked                |
      | admin | Inactive        | Closed Suspicious     |
      | admin | Inactive        | Closed Non Suspicious |
      | admin | Inactive        | Linked Closed         |

      | 1     | Active          | New                   |
      | 1     | Active          | Triage                |
      | 1     | Active          | Escalated             |
      | 1     | Active          | Linked                |
      | 1     | Inactive        | Closed Suspicious     |
      | 1     | Inactive        | Closed Non Suspicious |
      | 1     | Inactive        | Linked Closed         |

      | 2     | Active          | New                   |
      | 2     | Active          | Triage                |
      | 2     | Active          | Escalated             |
      | 2     | Active          | Linked                |
      | 2     | Inactive        | Closed Suspicious     |
      | 2     | Inactive        | Closed Non Suspicious |
      | 2     | Inactive        | Linked Closed         |