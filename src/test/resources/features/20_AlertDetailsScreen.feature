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
  @AML
  @P1
  @ActionCloseAsSuspicious
  @ActionCloseAsNonSuspicious
  @ChangingStatus
  @Positive
  @Functional
  Scenario Outline: <Action> changes active <StatusBefore> Aml Suspicious Activity Alert status to <Status>
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                     |
      | Created Between (From) | 01/01/2000                |
      | Active/Inactive        | Active                    |
      | Status                 | <StatusBefore>            |
      | Type/Sub-Type          | AML - Suspicious Activity |
    And I open the first not locked alert from the search results list
    And I go to EIM: screen by clicking on "Assign" button
    And I add comment in Action Comment Section and click Save button
    And I search for "admin lastname" Name in Find User section
    And I select "admin lastname" from search results list in Matching Users section
    Then I see that "admin lastname" is displayed in Assigned To field
    When I go to EIM: screen by clicking on "<Action>" button
    And I add comment in Action Comment Section and click Save button
    Then I see alert in status "<StatusAfter>" on Alert Details screen
    When I am on Main Menu
    Then I log out

    Examples:
      | StatusBefore | Action                  | StatusAfter           |
      | New          | Close as Suspicious     | Closed Suspicious     |
      | New          | Close as Non Suspicious | Closed Non Suspicious |

  @ignore
  @20-18
  @NetRevealSanity
  @AML
  @P1
  @ActionReopen
  @ChangingStatus
  @Positive
  @Functional
  Scenario Outline: <Action> changes inactive <StatusBefore> Aml Suspicious Activity Alert status to <Status>
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                     |
      | Created Between (From) | 01/01/2000                |
      | Active/Inactive        | Inactive                  |
      | Status                 | <StatusBefore>            |
      | Type/Sub-Type          | AML - Suspicious Activity |
    And I open the first not locked alert from the search results list
    And I go to EIM: screen by clicking on "<Action>" button
    And I add comment in Action Comment Section and click Save button
    Then I see alert in status "<StatusAfter>" on Alert Details screen
    When I am on Main Menu
    Then I log out

    Examples:
      | StatusBefore          | Action | StatusAfter |
      | Closed Suspicious     | Reopen | Triage      |
      | Closed Non Suspicious | Reopen | Triage      |

  @20-19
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

  @20-20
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

  @20-21
  @AML
  @Permissions
  @P2
  @Visibility
  @Negative
  @Functional
  @EBE000320-1520
  Scenario Outline: 20-21 Verify that logged user with <User> role cannot edit details of <Active/Inactive> alert in <Status> status
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Type/Sub-Type          | AML               |
      | Alert Source           | MANUAL            |
      | Created Between (From) | 01/01/2018        |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |
    And I open the first not locked alert from the search results list
    Then I cannot edit the alert's details on the Manual Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User            | Active/Inactive | Status                      |
      | amlinvestigator | Active          | New                         |
      | amlinvestigator | Active          | Triage                      |
      | amlinvestigator | Active          | Linked                      |
      | amlinvestigator | Inactive        | Closed by Risk Event Triage |
      | amlsupervisor   | Active          | New                         |
      | amlsupervisor   | Active          | Triage                      |
      | amlsupervisor   | Active          | Linked                      |
      | amlsupervisor   | Inactive        | Closed by Risk Event Triage |

  @20-22
  @AML
  @Permissions
  @P2
  @Visibility
  @Negative
  @Functional
  @EBE000320-1520
  Scenario Outline: 20-22 Verify that it is impossible to move an AML alert into 'Closed by Risk Event Triage' status by any workflow available for the user
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2018        |
      | Type/Sub-Type          | AML               |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |
    And I open the first not locked alert from the search results list
    Then I see "<NumberOfActions>" Key Actions which cannot move an alert into the 'Closed by Risk Event Triage' status
    And I am on Main Menu
    And I log out

    Examples:
      | User            | Active/Inactive | Status                | NumberOfActions |
      | amlinvestigator | Active          | New                   | 6               |
      | amlinvestigator | Active          | Triage                | 7               |
      | amlinvestigator | Active          | Escalated             | 7               |
      | amlinvestigator | Active          | Linked                | 2               |
      | amlinvestigator | Inactive        | Linked Closed         | 1               |
      | amlinvestigator | Inactive        | Closed Suspicious     | 1               |
      | amlinvestigator | Inactive        | Closed Non Suspicious | 1               |
      | amlsupervisor   | Active          | New                   | 1               |
      | amlsupervisor   | Active          | Triage                | 2               |
      | amlsupervisor   | Active          | Escalated             | 2               |
      | amlsupervisor   | Active          | Linked                | 0               |
      | amlsupervisor   | Inactive        | Linked Closed         | 0               |
      | amlsupervisor   | Inactive        | Closed Suspicious     | 0               |
      | amlsupervisor   | Inactive        | Closed Non Suspicious | 0               |