#mvn clean verify -Dtags="@21" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@21
@Workflows
@Permissions
@MyAlertsScreen
@EBE000320-622

Feature: 21 Alert Details Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @21-7a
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

  Scenario Outline: 21-7a Verify that logged user with <User> role cannot perform <Action> mass action on alerts on Generic View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch view to "Generic"
      Then On My Alerts screen I don't see "<Action>" link in Matching Alerts section

    Examples:
      | User  | Action      |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |
      | admin | Key Actions |

  @ignore
  @21-7b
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

  Scenario Outline: 21-7b Verify that logged user with <User> role cannot perform <Action> mass action on alerts on Watch List Manager view
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch view to "Watch List Manager"
    Then On My Alerts screen I don't see "<Action>" link in Matching Alerts section

    Examples:
      | User  | Action      |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |
      | admin | Key Actions |

  @ignore
  @21-8a
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @LinkAlertToNewCase
  @MyAlertsScreenGeneric

  Scenario Outline: 21-8a Verify that logged user with <User> role cannot perform <Action> action on alert on Generic View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch view to "Generic"
    Then On My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User  | Action             |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |
      | admin | Link to a new Case |

    @ignore
  @21-8b
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @LinkAlertToNewCase
  @MyAlertsScreenWLM

  Scenario Outline: 21-8b Verify that logged user with <User> role cannot perform <Action> action on alert on Watch List Manager view
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch view to "Watch List Manager"
    Then On My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User  | Action             |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |
      | admin | Link to a new Case |

  @ignore
  @21-9a
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @LinkAlertToExistingCase
  @MyAlertsScreenGeneric

  Scenario Outline: 21-9a Verify that logged user with <User> role cannot perform <Action> action on alert on Generic View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch view to "Generic"
    Then On My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User  | Action             |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |
      | admin | Link to an existing Case |

    @ignore
  @21-9b
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @LinkAlertToExistingCase
  @MyAlertsScreenWLM

  Scenario Outline: 21-9b Verify that logged user with <User> role cannot perform <Action> action on alert on Watch List Manager view
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch view to "Watch List Manager"
    Then On My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User  | Action             |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |
      | admin | Link to an existing Case |

  @ignore
  @21-10a
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @LinkAlertToCurrentCase
  @MyAlertsScreenGeneric

  Scenario Outline: 21-10a Verify that logged user with <User> role cannot perform <Action> action on alert on Generic View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch view to "Generic"
    Then On My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User  | Action                   |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |
      | admin | Link to the current Case |

  @ignore
  @21-10b
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Negative
  @LinkAlertToCurrentCase
  @MyAlertsScreenWLM

  Scenario Outline: 21-10b Verify that logged user with <User> role cannot perform <Action> action on alert on Watch List Manager view
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch view to "Watch List Manager"
    Then On My Alerts screen I don't see "<Action>" button in Matching Alerts section

    Examples:
      | User  | Action                   |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |
      | admin | Link to the current Case |

