#mvn clean verify -Dtags="@21" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@21
@WLM
@BasePlat
@Screens
@Workflows
@Permissions
@MyAlertsScreen

Feature: 21 Alert Details Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @21-1
  @NetReveal
  @P2
  @TssLevel
  @Negative
  @LinkAlertToNewCase
  @MyAlertsScreenGeneric
  @EBE000320-625
  Scenario Outline: 21-1 Verify that logged user with <User> role cannot perform <Action> action on alert (Generic view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Active Alerts screen view to "Generic"
    Then On "Generic" My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User                        | Action             |
      | WLM Real-Time L1 Supervisor | Link to a new Case |

  @ignore
  @21-2
  @NetReveal
  @P2
  @TssLevel
  @Negative
  @LinkAlertToExistingCase
  @MyAlertsScreenGeneric
  @EBE000320-625
  Scenario Outline: 21-2 Verify that logged user with <User> role cannot perform <Action> action on alert (Generic view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Active Alerts screen view to "Generic"
    Then On "Generic" My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User                        | Action                   |
      | WLM Real-Time L1 Supervisor | Link to an existing Case |

  @ignore
  @21-3
  @NetReveal
  @P2
  @TssLevel
  @Negative
  @LinkAlertToCurrentCase
  @MyAlertsScreenGeneric
  @EBE000320-625
  Scenario Outline: 21-3 Verify that logged user with <User> role cannot perform <Action> action on alert (Generic view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Active Alerts screen view to "Generic"
    Then On "Generic" My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User                        | Action                   |
      | WLM Real-Time L1 Supervisor | Link to the current Case |

  @ignore
  @21-4
  @NetReveal
  @P2
  @TssLevel
  @Positive
  @Visibility
  @MyAlertsScreenGeneric
  @MyAlertsScreenWLM
  @EBE000320-625
  Scenario Outline: 21-4 Verify that logged <User> can see TSS alerts in status <Status> on <View> View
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
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Active Alerts screen view to "<View>"
    Then On "<View>" My Alerts screen I see TSS alert in status "<Status>"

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
  @21-7
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @MassActionRelease
  @MassActionEscalate
  @MassActionRequestBlock
  @MassActionRequestTransactionInformation
  @MassActionBlock
  @ChangingStatus
  @MyAlertsScreenGeneric
  @EBE000320-622
  Scenario Outline: 21-7 Verify that logged user with <User> role cannot perform <Action> mass action on alerts (Generic View)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Active Alerts screen view to "Generic"
    Then On the screen I don't see "<Action>" link in Matching Alerts section

    Examples:
      | User                                          | Action      |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |

  @ignore
  @21-8
  @NetReveal
  @P2
  @TssLevel
  @Negative
  @LinkAlertToNewCase
  @MyAlertsScreenWLM
  @EBE000320-625
  Scenario Outline: 21-8 Verify that logged user with <User> role cannot perform <Action> action on alert (Watch List Manager view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Active Alerts screen view to "Watch List Manager"
    Then On "Watch List Manager" My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User                        | Action             |
      | WLM Real-Time L1 Supervisor | Link to a new Case |

  @ignore
  @21-9
  @NetReveal
  @P2
  @TssLevel
  @Negative
  @LinkAlertToExistingCase
  @MyAlertsScreenWLM
  @EBE000320-625
  Scenario Outline: 21-9 Verify that logged user with <User> role cannot perform <Action> action on alert (Watch List Manager view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Active Alerts screen view to "Watch List Manager"
    Then On "Watch List Manager" My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User                        | Action                   |
      | WLM Real-Time L1 Supervisor | Link to an existing Case |

  @ignore
  @21-10
  @NetReveal
  @P2
  @TssLevel
  @Negative
  @LinkAlertToCurrentCase
  @MyAlertsScreenWLM
  @EBE000320-625
  Scenario Outline: 21-10 Verify that logged user with <User> role cannot perform <Action> action on alert (Watch List Manager view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Active Alerts screen view to "Watch List Manager"
    Then On "Watch List Manager" My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User                        | Action                   |
      | WLM Real-Time L1 Supervisor | Link to the current Case |

  @ignore
  @21-14
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @MassActionRelease
  @MassActionEscalate
  @MassActionRequestBlock
  @MassActionRequestTransactionInformation
  @MassActionBlock
  @ChangingStatus
  @MyAlertsScreenWLM
  @EBE000320-622
  Scenario Outline: 21-14 Verify that logged user with <User> role cannot perform <Action> mass action on alerts (Watch List Manager view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Active Alerts screen view to "Watch List Manager"
    Then On the screen I don't see "<Action>" link in Matching Alerts section

    Examples:
      | User                                          | Action      |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |

  @ignore
  @21-15
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @MassActionAddNote
  @MassActionSendEmail
  @MassActionSendNotification
  @MassActionCreateNewTask
  @NonChangingStatus
  @MyAlertsScreenWLM
  @MyAlertsScreenGeneric
  @EBE000320-625
  Scenario Outline: 21-15 Verify that logged user with <User> role cannot perform <Action> mass action on alerts on <View> View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Active Alerts screen view to "<View>"
    Then On "<View>" My Alerts screen I don't see "<Actions>" button in Matching Alerts section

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
  @21-16
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Visibility
  @Negative
  @MyAlertsScreenToolbar
  @MyCasesButton
  @CreateNewCaseButton
  @EBE000320-623
  @EBE000320-625
  Scenario Outline: 21-16 Verify that logged user with <User> role can't see <Button> button in EIM:My Alerts screen toolbar
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    Then On "Generic" My Alerts screen I don't see "<Button>" button in Matching Alerts section

    Examples:
      | User                                          | Button          |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | My Cases        |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | My Cases        |
      | WLM Real-Time L1 Investigator 4-eyes Required | My Cases        |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Create New Case |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Create New Case |
      | WLM Real-Time L1 Investigator 4-eyes Required | Create New Case |