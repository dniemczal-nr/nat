#mvn clean verify -Dtags="@22" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@22
@WLM
@BasePlat
@Screens
@Workflows
@Permissions
@AllAlertsScreen

Feature: 22 All Alerts Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @22-1
  @NetReveal
  @P2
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
    Then On "<View>" All Alerts screen I don't see "<Actions>" button in Matching Alerts section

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
  @TssLevel1
  @Visibility
  @Positive
  @New
  @ReviewRequested
  @AllAlertsScreenGeneric
  @AllAlertsScreenWLM
  @EBE000320-625
  Scenario Outline: 22-4 Verify that logged <User> can see TSS alerts in status <Status> on <View> View
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I am providing and submitting a search criteria on All Alerts:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
    Then On the screen I see "Assign" link in Matching Alerts section
    When I select an unlocked alert without "<Name>" value in Assigned to column
    And I click on "Assign" mass action link
    And I search for "<Name>" Name in Find User section
    And I select "<Name>" from search results list in Matching Users section
    And I populate mandatory fields on Action Comment Section
    Then I go back to All Alerts screen by clicking Save on Action Comment Section
    When I am on Main Menu
    And I am logging out
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then On "<View>" All Alerts screen I see TSS alert in status "<Status>"

    Examples:
      | User                                          | Status           | View               | Name                                 |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Generic            | A L1_ON                              |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Generic            | A L1_OFF                             |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Generic            | A wlm_l1_investigator_4eyes_required |
      | WLM Real-Time L1 Supervisor                   | New              | Generic            | A WLM Real-Time L1 Supervisor        |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Generic            | A L1_ON                              |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Generic            | A L1_OFF                             |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Generic            | A wlm_l1_investigator_4eyes_required |
      | WLM Real-Time L1 Supervisor                   | Review Requested | Generic            | A WLM Real-Time L1 Supervisor        |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Watch List Manager | A L1_ON                              |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Watch List Manager | A L1_OFF                             |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Watch List Manager | A wlm_l1_investigator_4eyes_required |
      | WLM Real-Time L1 Supervisor                   | New              | Watch List Manager | A WLM Real-Time L1 Supervisor        |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Watch List Manager | A L1_ON                              |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Watch List Manager | A L1_OFF                             |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Watch List Manager | A wlm_l1_investigator_4eyes_required |
      | WLM Real-Time L1 Supervisor                   | Review Requested | Watch List Manager | A WLM Real-Time L1 Supervisor        |

  @ignore
  @22-7
  @NetReveal
  @P2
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
    And I switch All Alerts screen view to "<View>""
    And I am providing and submitting a search criteria on All Alerts:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
    Then On the screen I see "Assign" link in Matching Alerts section
    When I select 2 unlocked alerts without "admin" value in Assigned to column
    Then I note down selected Alert's IDs
    When I click on "Assign" mass action link
    And I search for "admin lastname" Name in Find User section
    And I select "admin lastname" from search results list in Matching Users section
    And I populate mandatory fields on Action Comment Section
    And I go back to All Alerts screen by clicking Save on Action Comment Section
    Then Previously assigned alerts are assigned to "admin lastname" in Assigned to column and they are in status "<Status>"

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
  @TssLevel1
  @WorkflowLevel1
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
    Then On the screen I don't see "<Actions>" link in Matching Alerts section

    Examples:
      | User                                          | Actions     | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions | Watch List Manager |

  @ignore
  @22-12
  @NetReveal
  @P2
  @TssLevel1
  @WorkflowLevel1
  @Visibility
  @Negative
  @AllAlertsScreenToolbar
  @MyCasesButton
  @CreateNewCaseButton
  @EBE000320-623
  @EBE000320-625
  Scenario Outline: 22-12 Verify that logged user with <User> role can't see <Button> button in All Alerts screen toolbar
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then On All Alerts screen I don't see "<Button>" button in Toolbar section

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
  @TssLevel1
  @WorkflowLevel1
  @Negative
  @MassActionAddNote
  @NonChangingStatus
  @AllAlertsScreenGeneric
  @AllAlertsScreenWLM
  @EBE000320-623
  Scenario Outline: 22-17 Verify that logged user with <User> role cannot perform <Action> mass action on alerts on <View> View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then On "<View>" All Alerts screen I don't see "<Actions>" button in Matching Alerts section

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
    And I am providing and submitting a search criteria on All Alerts:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | New                    |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
    And I select Assign to me option for an unlocked alert
    Then I can see logged user's "<Name>" in Assigned To field on Alert Details tab

    Examples:
      | User                                          | Name                                 | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | A L1_ON                              | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | A L1_OFF                             | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | A wlm_l1_investigator_4eyes_required | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | A L1_ON                              | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | A L1_OFF                             | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | A wlm_l1_investigator_4eyes_required | Watch List Manager |