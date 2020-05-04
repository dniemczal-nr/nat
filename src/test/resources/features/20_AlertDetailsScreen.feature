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
  @Screens
  @Visibility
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
  @P2
  @WLM
  @Permissions
  @Functional
  @Screens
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

  @20-3
  @P2
  @AML
  @Workflows
  @Screens
  @Permissions
  @ActionLinkToExistingCase
  @ChangingStatus
  @Positive
  @Functional
  @ActionOnSave
  @EBE000320-1428
  @EBE000320-1520
  Scenario Outline: 20-3 Verify that logged user with <User> role can Link <Status1> AML alert to Existing Case and that changes its status to <Status2>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Active/Inactive        | Active     |
      | Status                 | <Status1>  |
      | Type/Sub-Type          | AML        |
    And I open the first not locked alert from the search results list
    And I note down opened alertID
    And I go to EIM: screen by clicking on "Link to Existing Case" button
    And I provide and submit a search criteria on All Cases screen:
      | field           | value |
      | Case Identifier | c%    |
    And I link an alert to the first matching case
    And I add comment in Action Comment Section and click Save button
    Then I assert that I am back on the same Alert Details screen
    And I see alert in status "<Status2>" on Alert Details screen
    And I am on Main Menu
    And I log out
#    Test WORKING ON DEV 0623

    Examples:
      | User             | Status1   | Status2 |
#      | admin lastname | Triage  | Linked  |
      | aml_investigator | New       | Linked  |
      | aml_investigator | Triage    | Linked  |
      | aml_investigator | Escalated | Linked  |

  @20-4
  @P2
  @AML
  @Workflows
  @Permissions
  @ActionLinkToANewCase
  @ChangingStatus
  @Positive
  @Functional
  @ActionOnSave
  @EBE000320-1428
  @EBE000320-1520
  Scenario Outline: 20-4 Verify that logged user with <User> role can Link <Status1> AML alert to New Case and that changes its status to <Status2>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Active/Inactive        | Active     |
      | Status                 | <Status1>  |
      | Type/Sub-Type          | AML        |
    And I open the first not locked alert from the search results list
    And I go to EIM: screen by clicking on "Link to New Case" button
    And I add comment in Action Comment Section and click Save button
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | <CaseName>                |
      | Description       | <CaseDescription>         |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    Then I assert that the title of the page contains: "<CaseName>"
    When I go to the previous screen by clicking Back button
    Then I see alert in status "<Status2>" on Alert Details screen
    And I am on Main Menu
    And I log out
#    Test WORKING ON DEV 0623; Action on save fail


    Examples:
      | User             | Status1   | Status2 | CaseName            | CaseDescription     |
#      | admin lastname   | Triage    | Linked  | [AUTOTEST] amlCase2 | [AUTOTEST] amlCase2 |
      | aml_investigator | New       | Linked  | [AUTOTEST] amlCase1 | [AUTOTEST] amlCase1 |
      | aml_investigator | Triage    | Linked  | [AUTOTEST] amlCase2 | [AUTOTEST] amlCase2 |
      | aml_investigator | Escalated | Linked  | [AUTOTEST] amlCase3 | [AUTOTEST] amlCase3 |

  @20-5
  @P2
  @AML
  @Workflows
  @Permissions
  @ActionLinkToTheCurrentCase
  @ChangingStatus
  @Positive
  @Functional
  @ActionOnSave
  @EBE000320-1428
  @EBE000320-1520
  Scenario Outline: 20-5 Verify that logged user with <User> role can Link <Status1> AML alert to Current Case and that changes its status to <Status2>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | testCase            |
      | Description       | testCase            |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Active/Inactive        | Active     |
      | Status                 | <Status1>  |
      | Type/Sub-Type          | AML        |
    And I open the first not locked alert from the search results list
    And I note down opened alertID
    And I go to EIM: screen by clicking on "Link to Current Case" button
    And I add comment in Action Comment Section and click Save button
    Then I assert that I am back on the same Alert Details screen
    And I see alert in status "<Status2>" on Alert Details screen
    And I am on Main Menu
    And I log out
#    Test WORKING ON DEV 0623;
    Examples:
      | User             | Status1   | Status2 |
#      | admin lastname   | Triage    | Linked  |
      | aml_investigator | New       | Linked  |
      | aml_investigator | Triage    | Linked  |
      | aml_investigator | Escalated | Linked  |

  @20-6
  @P2
  @AML
  @Workflows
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
  @EBE000320-1520
  Scenario Outline: 20-6 Verify that logged user with <User> role can <Action> <StatusBefore> AML Alert that changes its status to <Status2>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2000        |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status1>         |
      | Type/Sub-Type          | AML               |
    And I open the first not locked alert from the search results list
    And I go to EIM: screen by clicking on "<Action>" button
    And I add comment in Action Comment Section and click Save button
    Then I see alert in status "<Status2>" on Alert Details screen
    And I am on Main Menu
    And I log out
#   Test WORKING ON DEV 0623;

    Examples:
      | User             | Active/Inactive | Status1               | Action                  | Status2               |
#      | aml_investigator | Active          | New                   | Close as Suspicious     | Closed Suspicious     |
#      | aml_investigator | Active          | New                   | Close as Non Suspicious | Closed Non Suspicious |
      | aml_investigator | Active          | Triage                | Close as Suspicious     | Closed Suspicious     |
      | aml_investigator | Active          | Triage                | Close as Non Suspicious | Closed Non Suspicious |
#      | aml_investigator | Active          | Linked                | Unlink                  | Triage                |
#      | aml_investigator | Active          | Triage                | Escalate                | Escalated             |
#      | aml_investigator | Active          | Escalated             | Revert to Triage        | Triage                |
#      | aml_investigator | Inactive        | Closed Suspicious     | Reopen                  | Triage                |
#      | aml_investigator | Inactive        | Closed Non Suspicious | Reopen                  | Triage                |
#
#      | aml_supervisor   | Active          | Triage                | Escalate                | Escalated             |
#      | aml_supervisor   | Active          | Escalated             | Revert to Triage        | Triage                |


  @20-7
  @P2
  @AML
  @Workflows
  @Permissions
  @ActionClose
  @ActionReopen
  @ChangingStatus
  @Positive
  @Functional
  @EBE000320-1520
  Scenario: 20-7 Verify that logged user with AML Investigator role can close and reopen AML Alert linked to a case
    When I log into NetReveal as "aml_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Active/Inactive        | Active     |
      | Status                 | Triage     |
      | Type/Sub-Type          | AML        |
#    And I am on Main Menu
#    And I open menu item: "My Work->Get Next Alert"
    And I open the first not locked alert from the search results list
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
    And I am on Main Menu
    And I log out
#    Test WORKING ON DEV 0623;

  @20-8
  @P2
  @AML
  @EditAlert
  @Screens
  @Workflows
  @Permissions
  @NotChangingStatus
  @Positive
  @Functional
  @EBE000320-1520
  Scenario Outline: 20-8 Verify that logged user with <User> role can edit <Status> AML Alert and it does not change alert's status
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                     |
      | Created Between (From) | 01/01/2000                |
      | Alert Source           | MANUAL                    |
      | Active/Inactive        | Active                    |
      | Status                 | <Status>                  |
      | Type/Sub-Type          | AML - Suspicious Activity |
    And I open the first not locked alert from the search results list
    And I edit alert by replacing "<Field>" field value with "<NewValue>" on Alert Details screen
    Then I see alert in status "<Status>" on Alert Details screen
    And I see alert's "<Field>" field value equals "<NewValue>"
    And I am on Main Menu
    And I log out
#    Test WORKING ON DEV 0623;

    Examples:
      | User             | Status    | Field       | NewValue |
#      | aml_investigator | New       | Description | Test01   |
      | aml_investigator | Triage    | Description | Test01   |
      | aml_investigator | Escalated | Description | Test01   |
      | aml_investigator | Linked    | Description | Test01   |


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

  @20-10
  @P2
  @AML
  @Workflows
  @Visibility
  @Screens
  @Permissions
  @Negative
  @Functional
  @KeyActionsSection
  @EBE000320-1520
  Scenario Outline: 20-10 Verify that logged user with <User> role cannot perform any workflow action on <Status> AML Alert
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
    And I am on Main Menu
    And I log out

    Examples:
      | User                                   | Active/Inactive | Status                |
#      | aml_quality_assurance                  | Active          | New                   |
      | aml_quality_assurance                  | Active          | Triage                |
      | aml_quality_assurance                  | Active          | Escalated             |
      | aml_quality_assurance                  | Active          | Linked                |
      | aml_quality_assurance                  | Inactive        | Closed Suspicious     |
      | aml_quality_assurance                  | Inactive        | Closed Non Suspicious |
      | aml_quality_assurance                  | Inactive        | Linked Closed         |

#      | system_administration                  | Active          | New                   |
      | system_administration                  | Active          | Triage                |
      | system_administration                  | Active          | Escalated             |
      | system_administration                  | Active          | Linked                |
      | system_administration                  | Inactive        | Closed Suspicious     |
      | system_administration                  | Inactive        | Closed Non Suspicious |
      | system_administration                  | Inactive        | Linked Closed         |

#      | user_administration                    | Active          | New                   |
      | user_administration                    | Active          | Triage                |
      | user_administration                    | Active          | Escalated             |
      | user_administration                    | Active          | Linked                |
      | user_administration                    | Inactive        | Closed Suspicious     |
      | user_administration                    | Inactive        | Closed Non Suspicious |
      | user_administration                    | Inactive        | Linked Closed         |

#      | administration_role                    | Active          | New                   |
      | administration_role                    | Active          | Triage                |
      | administration_role                    | Active          | Escalated             |
      | administration_role                    | Active          | Linked                |
      | administration_role                    | Inactive        | Closed Suspicious     |
      | administration_role                    | Inactive        | Closed Non Suspicious |
      | administration_role                    | Inactive        | Linked Closed         |

#      | enterprise_investigation_administrator | Active          | New                   |
      | enterprise_investigation_administrator | Active          | Triage                |
      | enterprise_investigation_administrator | Active          | Escalated             |
      | enterprise_investigation_administrator | Active          | Linked                |
      | enterprise_investigation_administrator | Inactive        | Closed Suspicious     |
      | enterprise_investigation_administrator | Inactive        | Closed Non Suspicious |
      | enterprise_investigation_administrator | Inactive        | Linked Closed         |

#      | aml_read_only                          | Active          | New                   |
      | aml_read_only                          | Active          | Triage                |
      | aml_read_only                          | Active          | Escalated             |
      | aml_read_only                          | Active          | Linked                |
      | aml_read_only                          | Inactive        | Closed Suspicious     |
      | aml_read_only                          | Inactive        | Closed Non Suspicious |
      | aml_read_only                          | Inactive        | Linked Closed         |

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
  @P2
  @WLM
  @AML
  @Permissions
  @TssLevel1
  @Workflows
  @WorkflowLevel1
  @Positive
  @ActionAssign
  @NonChangingStatus
  @ChangingStatus
  @EBE000320-623
  @EBE000320-1520
  Scenario Outline: 20-12 Verify that logged user with <User1> role can Assign an alert to another user (<Status1> -> <Status2>, Assigned)
    When I log into NetReveal as "<User1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Type/Sub-Type          | <Type>         |
      | Alert Source           | <Alert Source> |
      | Created Between (From) | 01/01/2018     |
      | Active/Inactive        | Active         |
      | Status                 | <Status1>      |
    And I open the first not locked alert from the search results list
    Then I see "Assign" button in Key Actions section on Alert Details screen
    When I go to Search EIM User screen by clicking on Assign button
    And I add comment in Action Comment Section and click Save button
    And I search for "<User2>" Name in Find User section
    And I select "<User2>" from search results list in Matching Users section
    Then I see that "<User2>" is displayed in Assigned To field
    And I see alert in status "<Status2>" on Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User1            | User2          | Status1   | Type | Alert Source | Status2   |
#      | WLM Real-Time L1 Supervisor | admin lastname | New              | Filtering Transactions | Real Time    | New       |
#      | WLM Real-Time L1 Supervisor | admin lastname | Review Requested | Filtering Transactions | Real Time    | New       |

      | Aml Investigator | admin lastname | New       | AML  |              | Triage    |
      | Aml Investigator | admin lastname | Triage    | AML  |              | Triage    |
      | Aml Investigator | admin lastname | Escalated | AML  |              | Escalated |

      | Aml Supervisor   | admin lastname | New       | AML  |              | Triage    |
      | Aml Supervisor   | admin lastname | Triage    | AML  |              | Triage    |
      | Aml Supervisor   | admin lastname | Escalated | AML  |              | Escalated |


  @ignore
  @P2
  @20-13
  @WLM
  @Permissions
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
  @P2
  @20-14
  @WLM
  @Permissions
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
  @EBE000320-1520
  Scenario Outline: 20-14 Verify that logged user with <User> role cannot <Button> an alert in status <Status>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Type/Sub-Type          | <Type>            |
      | Alert Source           | <Source>          |
      | Created Between (From) | 01/01/2018        |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |

    And I open the first not locked alert from the search results list
    Then I cannot see "<Button>" button in Key Actions sections on SWIFT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User           | Active/Inactive | Type | Source | Status                | Button                  |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Active          | Filtering Transactions | Real Time | New                   | Request Block                   |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Active          | Filtering Transactions | Real Time | New                   | Request Transaction Information |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Active          | Filtering Transactions | Real Time | Review Requested      | Block                           |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Active          | Filtering Transactions | Real Time | New                   | Assign                          |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Active          | Filtering Transactions | Real Time | Review Requested      | Assign                          |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Active          | Filtering Transactions | Real Time | New                   | Request Block                   |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Active          | Filtering Transactions | Real Time | New                   | Request Transaction Information |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Active          | Filtering Transactions | Real Time | Review Requested      | Block                           |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Active          | Filtering Transactions | Real Time | New                   | Assign                          |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Active          | Filtering Transactions | Real Time | Review Requested      | Assign                          |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Active          | Filtering Transactions | Real Time | New                   | Request Block                   |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Active          | Filtering Transactions | Real Time | New                   | Request Transaction Information |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Active          | Filtering Transactions | Real Time | Review Requested      | Block                           |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Active          | Filtering Transactions | Real Time | New                   | Assign                          |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Active          | Filtering Transactions | Real Time | Review Requested      | Assign                          |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Active          | Filtering Transactions | Real Time | Review Requested      | Escalate                        |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Active          | Filtering Transactions | Real Time | Review Requested      | Release                         |

      | AML Supervisor | Active          | AML  |        | New                   | Close as Suspicious     |
      | AML Supervisor | Active          | AML  |        | New                   | Close as Non Suspicious |
      | AML Supervisor | Active          | AML  |        | New                   | Link to Existing Case   |
      | AML Supervisor | Active          | AML  |        | New                   | Link to Current Case    |
      | AML Supervisor | Active          | AML  |        | New                   | Link to New Case        |
      | AML Supervisor | Active          | AML  |        | Triage                | Close as Suspicious     |
      | AML Supervisor | Active          | AML  |        | Triage                | Close as Non Suspicious |
      | AML Supervisor | Active          | AML  |        | Triage                | Link to Existing Case   |
      | AML Supervisor | Active          | AML  |        | Triage                | Link to Current Case    |
      | AML Supervisor | Active          | AML  |        | Triage                | Link to New Case        |
      | AML Supervisor | Active          | AML  |        | Escalated             | Close as Suspicious     |
      | AML Supervisor | Active          | AML  |        | Escalated             | Close as Non Suspicious |
      | AML Supervisor | Active          | AML  |        | Escalated             | Link to Existing Case   |
      | AML Supervisor | Active          | AML  |        | Escalated             | Link to Current Case    |
      | AML Supervisor | Active          | AML  |        | Escalated             | Link to New Case        |
      | AML Supervisor | Active          | AML  |        | Linked                | Unlink                  |
      | AML Supervisor | Inactive        | AML  |        | Closed Suspicious     | Re-open                 |
      | AML Supervisor | Inactive        | AML  |        | Closed Non Suspicious | Re-open                 |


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
    And I am on Main Menu
    And I log out

  @ignore
  @20-19
  @P2
  @AML
  @Workflows
  @Negative
  @NonChangingStatus
  @StatusClosedByRiskEventTriage
  @EBE000320-1529
  @EBE000320-1520
  Scenario: 20-19 Verify that AML alert can exist in status 'Closed by Risk Event Triage' and can't be moved back to any other status
    Given I have "AML" "MANUAL" alert in status "Closed by Risk Event Triage"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                       |
      | Created Between (From) | 01/01/2000                  |
      | Active/Inactive        | Inactive                    |
      | Status                 | Closed by Risk Event Triage |
      | Type/Sub-Type          | AML                         |
    Then I see at least one alert in Matching Alerts section
    When I open the first not locked alert from the search results list
    Then Key Actions section is empty on Alert Details screen
    And I am on Main Menu
    And I log out