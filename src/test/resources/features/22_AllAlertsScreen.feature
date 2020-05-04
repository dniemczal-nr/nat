#mvn clean verify -Dtags="@22" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0623

@22
@BasePlat
@Permissions
@AllAlertsScreen
@NetReveal

Feature: 22 All Alerts Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @22-1
  @P2
  @WLM
  @AML
  @Screens
  @Workflows
  @TssLevel1
  @WorkflowLevel1
  @Visibility
  @Negative
  @MassActionLinkAlertToNewCase
  @MassActionLinkAlertToExistingCase
  @MassActionLinkAlertToTheCurrentCase
  @AllAlertsScreenWLM
  @AllAlertsScreenGeneric
  @EBE000320-625
  @EBE000320-1520
  Scenario Outline: 22-1 Verify that logged user with <User> role cannot perform <Action> mass action on alerts on <View>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I don't see "<Actions>" button in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                   | Actions                  | View    |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to a new Case       | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to a new Case       | Watch List Manager |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to an existing Case | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to an existing Case | Watch List Manager |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to the current Case | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to the current Case | Watch List Manager |
#
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to a new Case       | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to a new Case       | Watch List Manager |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to an existing Case | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to an existing Case | Watch List Manager |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to the current Case | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to the current Case | Watch List Manager |
#
#      | WLM Real-Time L1 Investigator 4-eyes Required | Link to a new Case       | Generic            |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Link to a new Case       | Watch List Manager |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Link to an existing Case | Generic            |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Link to an existing Case | Watch List Manager |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Link to the current Case | Generic            |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Link to the current Case | Watch List Manager |

      | AML Supervisor                         | Link to a new Case       | Generic |
      | AML Supervisor                         | Link to an existing Case | Generic |
      | AML Supervisor                         | Link to the current Case | Generic |

      | System Administration                  | Link to a new Case       | Generic |
      | System Administration                  | Link to an existing Case | Generic |
      | System Administration                  | Link to the current Case | Generic |

      | User Administration                    | Link to a new Case       | Generic |
      | User Administration                    | Link to an existing Case | Generic |
      | User Administration                    | Link to the current Case | Generic |

      | Administration Role                    | Link to a new Case       | Generic |
      | Administration Role                    | Link to an existing Case | Generic |
      | Administration Role                    | Link to the current Case | Generic |

      | Enterprise Investigation Administrator | Link to a new Case       | Generic |
      | Enterprise Investigation Administrator | Link to an existing Case | Generic |
      | Enterprise Investigation Administrator | Link to the current Case | Generic |

      | AML Read-Only                          | Link to a new Case       | Generic |
      | AML Read-Only                          | Link to an existing Case | Generic |
      | AML Read-Only                          | Link to the current Case | Generic |

  @22-2
  @P2
  @AML
  @Workflows
  @Screens
  @Visibility
  @Negative
  @ActionAssignToMe
  @AllAlertsScreenGeneric
  @EBE000320-1520
  Scenario Outline: 22-2 Verify that logged user with <User> role can't see 'Assign to me' on All Alerts screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Active/Inactive        | Inactive   |
      | Status                 | <Status>   |
      | Type/Sub-Type          | AML        |
    Then I cannot use 'Assign to me' on any alert on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                   | Status |
      | AML Supervisor                         | New    |
      | AML Supervisor                         | Triage |
      | System Administration                  | New    |
      | System Administration                  | Triage |
      | User Administration                    | New    |
      | User Administration                    | Triage |
      | Administration Role                    | New    |
      | Administration Role                    | Triage |
      | Enterprise Investigation Administrator | New    |
      | Enterprise Investigation Administrator | Triage |
      | AML Read-Only                          | New    |
      | AML Read-Only                          | Triage |

  @ignore
  @22-4
  @P2
  @WLM
  @Screens
  @TssLevel1
  @Visibility
  @Positive
  @New
  @ReviewRequested
  @AllAlertsScreenGeneric
  @AllAlertsScreenWLM
  @EBE000320-625
  Scenario Outline: 22-4 Verify that logged <User> can see TSS alerts in status <Status> on <View> View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
    Then I see alert in status "<Status>" on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          | Status           | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Generic            |
      | WLM Real-Time L1 Supervisor                   | New              | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Generic            |
      | WLM Real-Time L1 Supervisor                   | Review Requested | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Watch List Manager |
      | WLM Real-Time L1 Supervisor                   | New              | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Watch List Manager |
      | WLM Real-Time L1 Supervisor                   | Review Requested | Watch List Manager |

  @ignore
  @22-7
  @P2
  @WLM
  @AML
  @Screens
  @Workflows
  @TssLevel1
  @WorkflowLevel1
  @Positive
  @MassActionAssign
  @NonChangingStatus
  @ChangingStatus
  @AllAlertsScreenGeneric
  @AllAlertsScreenWLM
  @EBE000320-623
  @EBE000320-1520
  Scenario Outline: 22-7 Verify that logged user with <User> role can perform Assign mass action on alerts in status <Status1> on <View> View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Active/Inactive        | Active     |
      | Status                 | <Status1>  |
      | Type/Sub-Type          | <Type>     |
      | Alert Source           | <Source>   |
    Then I see "Assign" link in Matching Alerts section
    When I select "2" unlocked alerts without "admin" value in Assigned to column
    Then I note down selected Alerts IDs
    When I click on "Assign" mass action link
    And I search for "admin lastname" Name in Find User section
    And I select "admin lastname" from search results list in Matching Users section
    And I populate mandatory fields on Action Comment Section and click Save button
    Then Previously assigned alerts are assigned to "admin lastname" in Assigned to column and they are in status "<Status2>"
    And I am on Main Menu
    And I log out

    Examples:
      | User              | Status1   | View    | Status2   | Type | Source |
#      | WLM Real-Time L1 Supervisor | New              | Generic            | New     |Filtering Transactions|Real Time|
#      | WLM Real-Time L1 Supervisor | Review Requested | Generic            | New     |Filtering Transactions|Real Time|
#      | WLM Real-Time L1 Supervisor | New              | Watch List Manager | New     |Filtering Transactions|Real Time|
#      | WLM Real-Time L1 Supervisor | Review Requested | Watch List Manager | New     |Filtering Transactions|Real Time|

      | AML  Investigator | New       | Generic | Triage    | AML  |        |
      | AML  Investigator | Triage    | Generic | Triage    | AML  |        |
      | AML  Investigator | Triage    | Generic | Escalated | AML  |        |


      | AML  Supervisor   | New       | Generic | Triage    | AML  |        |
      | AML  Supervisor   | Triage    | Generic | Triage    | AML  |        |
      | AML  Supervisor   | Escalated | Generic | Escalated | AML  |        |

  @ignore
  @22-8
  @P2
  @WLM
  @AML
  @Screens
  @TssLevel1
  @Workflows
  @WorkflowLevel1
  @Visibility
  @Negative
  @MassActionRelease
  @MassActionEscalate
  @MassActionRequestBlock
  @MassActionRequestTransactionInformation
  @MassActionBlock
  @MassActionAssign
  @ChangingStatus
  @AllAlertsScreenGeneric
  @AllAlertsScreenWLM
  @EBE000320-622
  @EBE000320-1520
  Scenario Outline: 22-8 Verify that logged user with <User> role cannot perform <Action> mass action on alerts on <View> View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I don't see "<Actions>" link in Matching Alerts section
    And I am on Main Menu
    And I log out

    Examples:
      | User                                   | Actions | View    |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions | Generic            |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions | Watch List Manager |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions | Watch List Manager |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions | Watch List Manager |
      | AML Supervisor                         | Assign  | Generic |
      | System Administration                  | Assign  | Generic |
      | User Administration                    | Assign  | Generic |
      | Administration Role                    | Assign  | Generic |
      | Enterprise Investigation Administrator | Assign  | Generic |
      | AML Read-Only                          | Assign  | Generic |

  @22-9
  @P2
  @AML
  @Workflows
  @AllAlertsScreenGeneric
  @ChangingStatus
  @MassActionLinkToANewCase
  @Screens
  @Positive
  @ActionOnSave
  @EBE000320-1428
  @EBE000320-1520
  Scenario Outline: 22-9 Verify that logged user with <User> role can use mass action 'Link to a new Case' on AML SA alerts in status <StatusBefore>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2000     |
      | Active/Inactive        | Active         |
      | Status                 | <StatusBefore> |
      | Type/Sub-Type          | AML            |
    And I select "1" unlocked alerts without "<User>" value in Assigned to column
    And I note down selected Alerts IDs
    And I click on "Link to a new Case" mass action button
    And I add comment in Action Comment Section and click Save button
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | testCaseAmlSa             |
      | Description       | testCaseAmlSa             |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    Then I assert that the title of the page contains: "CaseName"
    When I go to the previous screen by clicking Back button
    Then Previously assigned alerts are assigned to "<User>" in Assigned to column and they are in status "<StatusAfter>"
    When I am on Main Menu
    Then I log out

    Examples:
      | User           | StatusBefore | StatusAfter |
      | admin lastname | Triage       | Linked      |
#      | AML Investigator | New          | Linked      |
#      | AML Investigator | Triage       | Linked      |
#      | AML Investigator | Escalated    | Linked      |

  @22-10
  @P2
  @AML
  @Workflows
  @AllAlertsScreenGeneric
  @MassActionLinkToTheCurrentCase
  @Screens
  @Positive
  @ChangingStatus
  @ActionOnSave
  @EBE000320-1428
  @EBE000320-1520
  Scenario Outline: 22-10 Verify that logged user with <User> role can use mass action 'Link to the current Case' on AML SA alerts in status <StatusBefore>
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
    And I search for "<User>" Name in Find User section
    And I click on link with text: "<User>"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that Case is assigned to "<User>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2000     |
      | Active/Inactive        | Active         |
      | Status                 | <StatusBefore> |
      | Type/Sub-Type          | AML            |
    And I select "1" unlocked alerts without "<User>" value in Assigned to column
    And I note down selected Alerts IDs
    And I click on "Link to the current Case" mass action button
    And I add comment in Action Comment Section and click Save button
    Then I assert that the title of the page contains: "CaseName"
    When I go to the previous screen by clicking Back button
    Then Previously assigned alerts are assigned to "<User>" in Assigned to column and they are in status "<StatusAfter>"
    When I am on Main Menu
    Then I log out

    Examples:
      | User           | StatusBefore | StatusAfter |
      | admin lastname | Triage       | Linked      |
#      | AML Investigator | New          | Linked      |
#      | AML Investigator | Triage       | Linked      |
#      | AML Investigator | Escalated    | Linked      |

  @22-11
  @P2
  @AML
  @Workflows
  @AllAlertsScreenGeneric
  @MassActionLinkToAnExistingCase
  @Screens
  @Positive
  @ChangingStatus
  @ActionOnSave
  @EBE000320-1428
  @EBE000320-1520
  Scenario Outline: 22-11 Verify that logged user with <User> role can use mass action 'Link to an existing Case' on AML SA alerts in status <StatusBefore>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2000     |
      | Active/Inactive        | Active         |
      | Status                 | <StatusBefore> |
      | Type/Sub-Type          | AML            |
    And I select "1" unlocked alerts without "<User>" value in Assigned to column
    And I note down selected Alerts IDs
    And I click on "Link to a new Case" mass action button
    And I provide and submit a search criteria on All Cases screen:
      | field           | value |
      | Case Identifier | c%    |
    And I link an alert to the first matching case
    And I add comment in Action Comment Section and click Save button
    Then I assert that the title of the page contains: "CaseName"
    When I go to the previous screen by clicking Back button
    Then Previously assigned alerts are assigned to "<User>" in Assigned to column and they are in status "<StatusAfter>"
    When I am on Main Menu
    Then I log out

    Examples:
      | User           | StatusBefore | StatusAfter |
      | admin lastname | Triage       | Linked      |
#      | AML Investigator | New          | Linked      |
#      | AML Investigator | Triage       | Linked      |
#      | AML Investigator | Escalated    | Linked      |

  @ignore
  @22-16
  @P2
  @WLM
  @Screens
  @TssLevel1
  @WorkflowLevel1
  @Visibility
  @Negative
  @AllAlertsScreenToolbar
  @MyCasesButton
  @CreateNewCaseButton
  @EBE000320-625
  Scenario Outline: 22-16 Verify that logged user with <User> role can't see <Button> button in EIM: Search Alerts screen toolbar
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I don't see "<Button>" button in Toolbar section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          | Button          |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | My Cases        |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | My Cases        |
      | WLM Real-Time L1 Investigator 4-eyes Required | My Cases        |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Create New Case |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Create New Case |
      | WLM Real-Time L1 Investigator 4-eyes Required | Create New Case |

  @ignore
  @22-17
  @P2
  @WLM
  @Workflows
  @Screens
  @TssLevel1
  @WorkflowLevel1
  @Negative
  @MassActionAddNote
  @NonChangingStatus
  @AllAlertsScreenGeneric
  @AllAlertsScreenWLM
  @EBE000320-623
  @EBE000320-625
  Scenario Outline: 22-17 Verify that logged user with <User> role cannot perform <Actions> mass action on alerts on <View> View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I don't see "<Actions>" button in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          | Actions           | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Add Note          | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Add Note          | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Add Note          | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Add Note          | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Add Note          | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Add Note          | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Send Email        | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Send Email        | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Send Email        | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Send Email        | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Send Email        | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Send Email        | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Send Notification | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Send Notification | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Send Notification | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Send Notification | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Send Notification | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Send Notification | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Create new Task   | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Create new Task   | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Create new Task   | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Create new Task   | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Create new Task   | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Create new Task   | Watch List Manager |

  @ignore
  @22-18
  @P2
  @WLM
  @AML
  @Workflows
  @TssLevel1
  @WorkflowLevel1
  @Positive
  @ActionAssignToMe
  @NonChangingStatus
  @ChangingStatus
  @AllAlertsScreenGeneric
  @AllAlertsScreenWLM
  @EBE000320-623
  @EBE000320-1520
  Scenario Outline: 22-18 Verify that logged user with <User> role can perform Assign to me action on alerts on <View> View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Active/Inactive        | Active     |
      | Status                 | <Status1>  |
      | Type/Sub-Type          | <Type>     |
      | Alert Source           | <Source>   |
    And I select Assign to me option for an unlocked alert
    Then I can see logged user's "<Name>" in Assigned To field on Alert Details tab
    And I see alert in status "<Status2>" on Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User             | Name             | View    | Type | Status1   | Source | Status2   |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | A L1_ON                              | Generic            | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | A L1_OFF                             | Generic            | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator 4-eyes Required | A wlm_l1_investigator_4eyes_required | Generic            | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | A L1_ON                              | Watch List Manager | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | A L1_OFF                             | Watch List Manager | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator 4-eyes Required | A wlm_l1_investigator_4eyes_required | Watch List Manager | Filtering Transactions | New    | Real Time |

      | AML Investigator | AML Investigator | Generic | AML  | New       |        | Triage    |
      | AML Investigator | AML Investigator | Generic | AML  | Triage    |        | Triage    |
      | AML Investigator | AML Investigator | Generic | AML  | Escalated |        | Triage    |

      | AML Supervisor   | AML Investigator | Generic | AML  | New       |        | Triage    |
      | AML Supervisor   | AML Investigator | Generic | AML  | Triage    |        | Triage    |
      | AML Supervisor   | AML Investigator | Generic | AML  | Escalated |        | Escalated |