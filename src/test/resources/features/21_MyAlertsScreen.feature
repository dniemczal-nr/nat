#mvn clean verify -Dtags="@21" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@21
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
  @NonChangingStatus
  @MyAlertsScreenWLM
  @MyAlertsScreenGeneric
  @EBE000320-623
  Scenario Outline: 21-15 Verify that logged user with <User> role cannot perform <Action> mass action on alerts on <View> View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Active Alerts screen view to "<View>"
    Then On "<View>" My Alerts screen I don't see "<Actions>" button in Matching Alerts section

    Examples:
      | User                                          | Actions  | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Add Note | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Add Note | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Add Note | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Add Note | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Add Note | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Add Note | Watch List Manager |