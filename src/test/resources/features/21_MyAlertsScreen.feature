#mvn clean verify -Dtags="@21" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@21
@Workflows
@Permissions
@MyAlertsScreen
@EBE000320-625

Feature: 21 Alert Details Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @21-1
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @LinkAlertToNewCase
  @MyAlertsScreenGeneric

  Scenario Outline: 21-1 Verify that logged user with <User> role cannot perform <Action> action on alert (Generic view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch view to "Generic"
    Then On My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User  | Action             |
#      | WLM Real-Time L1 Supervisor | Link to a new Case |
      | admin | Link to a new Case |

  @ignore
  @21-2
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @LinkAlertToExistingCase
  @MyAlertsScreenGeneric

  Scenario Outline: 21-2 Verify that logged user with <User> role cannot perform <Action> action on alert (Generic view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch view to "Generic"
    Then On My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User  | Action                   |
#      | WLM Real-Time L1 Supervisor | Link to an existing Case |
      | admin | Link to an existing Case |

  @ignore
  @21-3
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @LinkAlertToCurrentCase
  @MyAlertsScreenGeneric

  Scenario Outline: 21-1 Verify that logged user with <User> role cannot perform <Action> action on alert (Generic view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch view to "Generic"
    Then On My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User  | Action                   |
#      | WLM Real-Time L1 Supervisor | Link to the current Case |
      | admin | Link to the current Case |

  @ignore
  @21-8
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @LinkAlertToNewCase
  @MyAlertsScreenWLM

  Scenario Outline: 21-8 Verify that logged user with <User> role cannot perform <Action> action on alert (Watch List Manager view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch view to "Watch List Manager"
    Then On My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User  | Action             |
#      | WLM Real-Time L1 Supervisor | Link to a new Case |
      | admin | Link to a new Case |

  @ignore
  @21-9
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @LinkAlertToExistingCase
  @MyAlertsScreenWLM

  Scenario Outline: 21-9 Verify that logged user with <User> role cannot perform <Action> action on alert (Watch List Manager view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch view to "Watch List Manager"
    Then On My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User  | Action                   |
#      | WLM Real-Time L1 Supervisor | Link to an existing Case |
      | admin | Link to an existing Case |

  @ignore
  @21-10
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @LinkAlertToCurrentCase
  @MyAlertsScreenWLM

  Scenario Outline: 21-10 Verify that logged user with <User> role cannot perform <Action> action on alert (Watch List Manager view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch view to "Watch List Manager"
    Then On My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User  | Action                   |
#      | WLM Real-Time L1 Supervisor | Link to the current Case |
      | admin | Link to the current Case |