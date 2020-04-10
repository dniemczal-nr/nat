#mvn clean verify -Dtags="@22" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@22
@WLM
@BasePlat
@Permissions
@AllAlertsScreen

Feature: 22 All Alerts Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @22-1
  @NetReveal
  @P2
  @Screens
  @TssLevel1
  @WorkflowLevel1
  @Visibility
  @Negative
  @MassActionLinkAlertToNewCase
  @MassActionLinkAlertToExistingCase
  @MassActionLinkAlertToCurrentCase
  @EBE000320-625
  Scenario Outline: 22-1 Verify that logged user with <User> role cannot perform <Action> mass action on alerts on <View>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I don't see "<Actions>" button in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          | Actions                  | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to a new Case       | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to a new Case       | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Link to a new Case       | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to a new Case       | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to a new Case       | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Link to a new Case       | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to an existing Case | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to an existing Case | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Link to an existing Case | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to an existing Case | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to an existing Case | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Link to an existing Case | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to the current Case | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to the current Case | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Link to the current Case | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to the current Case | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to the current Case | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Link to the current Case | Watch List Manager |

  @ignore
  @22-4
  @NetReveal
  @P2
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
  @NetReveal
  @P2
  @Screens
  @Workflows
  @TssLevel1
  @WorkflowLevel1
  @Positive
  @MMassActionAssign
  @NonChangingStatus
  @AllAlertsScreenGeneric
  @AllAlertsScreenWLM
  @EBE000320-623
  Scenario Outline: 22-7 Verify that logged user with <User> role can perform Assign mass action on alerts in status <Status> on <View> View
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
    Then I see "Assign" link in Matching Alerts section
    When I select "2" unlocked alerts without "admin" value in Assigned to column
    Then I note down selected Alerts IDs
    When I click on "Assign" mass action link
    And I search for "admin lastname" Name in Find User section
    And I select "admin lastname" from search results list in Matching Users section
    And I populate mandatory fields on Action Comment Section and click Save button
    Then Previously assigned alerts are assigned to "admin lastname" in Assigned to column and they are in status "<Status>"
    And I am on Main Menu
    And I log out

    Examples:
      | User                        | Status           | View               |
      | WLM Real-Time L1 Supervisor | New              | Generic            |
      | WLM Real-Time L1 Supervisor | Review Requested | Generic            |
      | WLM Real-Time L1 Supervisor | New              | Watch List Manager |
      | WLM Real-Time L1 Supervisor | Review Requested | Watch List Manager |

  @ignore
  @22-8
  @NetReveal
  @P2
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
  @ChangingStatus
  @AllAlertsScreenGeneric
  @AllAlertsScreenWLM
  @EBE000320-622
  Scenario Outline: 22-8 Verify that logged user with <User> role cannot perform <Action> mass action on alerts on <View> View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I don't see "<Actions>" link in Matching Alerts section
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          | Actions     | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions | Watch List Manager |

  @22-9
  @NetReveal
  @P1
  @MassActions
  @Screens
  @Positive
  Scenario Outline: 22-12 Verify that logged user with <User> role can use mass action Assign on All Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2000     |
      | Active/Inactive        | Inactive       |
      | Status                 | <StatusBefore> |
      | Type/Sub-Type          | AML            |
    And I select "1" unlocked alerts without "admin" value in Assigned to column
    And I note down selected Alerts IDs
    And I click on "Assign" mass action link
    And I search for "<User>" Name in Find User section
    And I click on link with text: "<User>"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then Previously assigned alerts are assigned to "<User>" in Assigned to column and they are in status "<StatusAfter>"
    And I am on Main Menu
    And I log out

    Examples:
      | User           | StatusBefore | StatusAfter |
      | admin lastname | New          | Triage      |

  @22-10
  @NetReveal
  @P1
  @MassActions
  @Screens
  @Positive
  Scenario Outline: 22-10 Verify that logged user with <User> role can use mass action Link to a new Case on All Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2000     |
      | Active/Inactive        | Inactive       |
      | Status                 | <StatusBefore> |
      | Type/Sub-Type          | AML            |
    And I select "1" unlocked alerts without "admin" value in Assigned to column
    And I note down selected Alerts IDs
    And I click on "Link to a new Case" mass action button
    And I add comment in Action Comment Section and click Save button
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | testCaseAmlSa             |
      | Description       | testCaseAmlSa             |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    Then Previously assigned alerts are assigned to "<User>" in Assigned to column and they are in status "<StatusAfter>"
    When I am on Main Menu
    Then I log out

    Examples:
      | User           | StatusBefore | StatusAfter |
      | admin lastname | New          | Linked      |
      | admin lastname | Triage       | Linked      |

  @22-11
  @NetReveal
  @P1
  @MassActions
  @Screens
  @Negative
  Scenario Outline: 22-11 Verify that logged user with <User> role can use mass action Link to an existing Case on All Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2000     |
      | Active/Inactive        | Inactive       |
      | Status                 | <StatusBefore> |
      | Type/Sub-Type          | AML            |
    And I select "1" unlocked alerts without "admin" value in Assigned to column
    And I note down selected Alerts IDs
    And I click on "Link to a new Case" mass action button
    And I provide and submit a search criteria on All Cases screen:
      | field           | value |
      | Case Identifier | c%    |
    And I link an alert to the first matching case
    And I add comment in Action Comment Section and click Save button
    Then Previously assigned alerts are assigned to "<User>" in Assigned to column and they are in status "<StatusAfter>"
    When I am on Main Menu
    Then I log out

    Examples:
      | User           | StatusBefore | StatusAfter |
      | admin lastname | New          | Linked      |
      | admin lastname | Triage       | Linked      |

  @22-12
  @NetReveal
  @P1
  @MassActions
  @Screens
  @Negative
  Scenario Outline: 22-12 Verify that logged user with <User> role can use mass action Link to the current Case on All Alerts screen
    When I log into NetReveal as "admin"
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
      | Active/Inactive        | Inactive       |
      | Status                 | <StatusBefore> |
      | Type/Sub-Type          | AML            |
    And I select "1" unlocked alerts without "admin" value in Assigned to column
    And I note down selected Alerts IDs
    And I click on "Link to the current Case" mass action button
    And I add comment in Action Comment Section and click Save button
    Then Previously assigned alerts are assigned to "<User>" in Assigned to column and they are in status "<StatusAfter>"
    When I am on Main Menu
    Then I log out

    Examples:
      | User           | StatusBefore | StatusAfter |
      | admin lastname | New          | Linked      |
      | admin lastname | Triage       | Linked      |

  @22-13
  @NetReveal
  @P1
  @Screens
  @Negative
  Scenario Outline: 22-12 Verify that logged user with <User> role can't see <Button> button on All Alerts screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Active/Inactive        | Active     |
      | Status                 | <Status>   |
      | Type/Sub-Type          | AML        |
    Then I don't see "<Button>" button in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User  | Status | Button                   |
      | admin | New    | Assign                   |
      | admin | New    | Link to a new Case       |
      | admin | New    | Link to an existing Case |
      | admin | New    | Link to the current Case |

      | admin | Triage | Assign                   |
      | admin | Triage | Link to a new Case       |
      | admin | Triage | Link to an existing Case |
      | admin | Triage | Link to the current Case |

  @22-14
  @NetReveal
  @P1
  @ActionAssignToMe
  @Screens
  @Negative
  Scenario Outline: 22-12 Verify that logged user with <User> role can't see 'Assign to me' on All Alerts screen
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
    Then I cannot use 'assign to me' on any alert on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User  | Status |
      | admin | New    |
      | admin | Triage |

      | 1     | New    |
      | 1     | Triage |

      | 2     | New    |
      | 2     | Triage |

  @ignore
  @22-16
  @NetReveal
  @P2
  @Screens
  @TssLevel1
  @WorkflowLevel1
  @Visibility
  @Negative
  @AllAlertsScreenToolbar
  @MyCasesButton
  @CreateNewCaseButton
  @EBE000320-625
  Scenario Outline: 22-12 Verify that logged user with <User> role can't see <Button> button in EIM: Search Alerts screen toolbar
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
  @NetReveal
  @P2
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
  @NetReveal
  @P2
  @Workflows
  @TssLevel1
  @WorkflowLevel1
  @Positive
  @ActionAssignToMe
  @NonChangingStatus
  @AllAlertsScreenGeneric
  @AllAlertsScreenWLM
  @EBE000320-623
  Scenario Outline: 22-18 Verify that logged user with <User> role can perform Assign to me action on alerts on <View> View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | New                    |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
    And I select Assign to me option for an unlocked alert
    Then I can see logged user's "<Name>" in Assigned To field on Alert Details tab
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          | Name                                 | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | A L1_ON                              | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | A L1_OFF                             | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | A wlm_l1_investigator_4eyes_required | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | A L1_ON                              | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | A L1_OFF                             | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | A wlm_l1_investigator_4eyes_required | Watch List Manager |