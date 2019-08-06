#mvn clean verify -Dtags="@22" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@22
@Workflows
@Permissions
@AllAlertsScreen

Feature: 22 All Alerts Screen

  Background:
    Given I open NetReveal Environment

#  @ignore
#  @22-1
#  @NetReveal
#  @P2
#  @TssLevel
#  @WorkflowLevel1
#  @Negative
#  @LinkAlertToNewCase
#  @MyAlertsScreenGeneric
#  @EBE000320-625
#
#  Scenario Outline: 22-1 Verify that logged user with <User> role cannot perform <Action> action on alerts (Generic view)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
#    Then On "Generic" All Alerts screen I don't see "<Actions>" button in Matching Alerts section
#
#    Examples:
#      | User  | Actions            |
##      | WLM Real-Time L1 Supervisor | Key Actions |
#      | admin | Link to a new Case |
#
#  @ignore
#  @22-2
#  @NetReveal
#  @P2
#  @TssLevel
#  @WorkflowLevel1
#  @Negative
#  @LinkAlertToExistingCase
#  @MyAlertsScreenGeneric
#  @EBE000320-625
#
#  Scenario Outline: 22-2 Verify that logged user with <User> role cannot perform <Action> action on alerts (Generic view)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Generic"
#    Then On "Generic" All Alerts screen I don't see "<Actions>" button in Matching Alerts section
#
#    Examples:
#      | User  | Actions                  |
##      | WLM Real-Time L1 Supervisor | Key Actions |
#      | admin | Link to an existing Case |
#
#  @ignore
#  @22-3
#  @NetReveal
#  @P2
#  @TssLevel
#  @WorkflowLevel1
#  @Negative
#  @LinkAlertToCurrentCase
#  @MyAlertsScreenGeneric
#  @EBE000320-625
#
#  Scenario Outline: 22-3 Verify that logged user with <User> role cannot perform <Action> action on alerts (Generic view)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Generic"
#    Then On "Generic" All Alerts screen I don't see "<Actions>" button in Matching Alerts section
#
#    Examples:
#      | User  | Actions                  |
##      | WLM Real-Time L1 Supervisor | Key Actions |
#      | admin | Link to the current Case |

  @ignore
  @22-7
  @NetReveal
  @P2
  @TssLevel
  @WorkflowLevel1
  @Positive
  @MMassActionAssign
  @NonChangingStatus

  Scenario Outline: 22-7 Verify that logged user with <User> role cannot perform Assign mass action on alerts in status <Status>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I am providing and submitting a search criteria on All Alerts:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Active/Inactive        | Active     |
      | Status                 | <Status>   |
      | Type/Sub-Type          | WLM        |
    Then On All Alerts screen see Assign button in Matching Alerts section
    When I select at least "2" unlocked alerts with Assign to me value in Assigned to column
    And I go to Search EIM User screen by clicking on mass Assign button
    And I search for "%admin%" Name in Find User section
    And I select "admin lastname" from search results list in Matching Users section
    And I populate mandatory fields on Action Comment Section
    And I go back to All Alerts screen by clicking Save on Action Comment Section
    Then Previously assigned alerts are assigned to "admin lastname" in Assigned to column
    And The alerts are still in status "<Status>"

    Examples:
      | User  | Status           |
#      | WLM Real-Time L1 Supervisor | New              |
#      | WLM Real-Time L1 Supervisor | Review Requested |
      | admin | New              |
      | admin | Review Requested |

#  @ignore
#  @22-8
#  @NetReveal
#  @P2
#  @TssLevel
#  @WorkflowLevel1
#  @Negative
#  @MassActionRelease
#  @MassActionEscalate
#  @MassActionRequestBlock
#  @MassActionRequestTransactionInformation
#  @MassActionBlock
#  @ChangingStatus
#  @MyAlertsScreenGeneric
#  @EBE000320-622
#
#  Scenario Outline: 22-8 Verify that logged user with <User> role cannot perform <Action> mass action on alerts (Generic view)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Generic"
#    Then On the screen I don't see "<Actions>" link in Matching Alerts section
#
#    Examples:
#      | User                                          | Actions     |
##      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
##      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
##      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |
#      | admin                                         | Key Actions |
#
#  @ignore
#  @22-9
#  @NetReveal
#  @P2
#  @TssLevel
#  @WorkflowLevel1
#  @Negative
#  @LinkAlertToNewCase
#  @MyAlertsScreenWLM
#  @EBE000320-625
#
#  Scenario Outline: 22-9 Verify that logged user with <User> role cannot perform <Action> action on alerts (Watch List Manager view)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    Then On "Watch List Manager" All Alerts screen I don't see "<Actions>" button in Matching Alerts section
#
#    Examples:
#      | User  | Actions            |
##      | WLM Real-Time L1 Supervisor | Key Actions |
#      | admin | Link to a new Case |
#
#  @ignore
#  @22-10
#  @NetReveal
#  @P2
#  @TssLevel
#  @WorkflowLevel1
#  @Negative
#  @LinkAlertToExistingCase
#  @MyAlertsScreenWLM
#  @EBE000320-625
#
#  Scenario Outline: 22-10 Verify that logged user with <User> role cannot perform <Action> action on alerts (Watch List Manager view)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    Then On "Watch List Manager" All Alerts screen I don't see "<Actions>" button in Matching Alerts section
#
#    Examples:
#      | User  | Actions                  |
##      | WLM Real-Time L1 Supervisor | Key Actions |
#      | admin | Link to an existing Case |
#
#  @ignore
#  @22-11
#  @NetReveal
#  @P2
#  @TssLevel
#  @WorkflowLevel1
#  @Negative
#  @LinkAlertToCurrentCase
#  @MyAlertsScreenWLM
#  @EBE000320-625
#
#  Scenario Outline: 22-11 Verify that logged user with <User> role cannot perform <Action> action on alerts (Watch List Manager view)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    Then On "Watch List Manager" All Alerts screen I don't see "<Actions>" button in Matching Alerts section
#
#    Examples:
#      | User  | Actions                  |
##      | WLM Real-Time L1 Supervisor | Key Actions |
#      | admin | Link to the current Case |

#  @ignore
#  @22-16
#  @NetReveal
#  @P2
#  @TssLevel
#  @WorkflowLevel1
#  @Negative
#  @MassActionRelease
#  @MassActionEscalate
#  @MassActionRequestBlock
#  @MassActionRequestTransactionInformation
#  @MassActionBlock
#  @ChangingStatus
#  @MyAlertsScreenWLM
#  @EBE000320-622
#
#  Scenario Outline: 22-16 Verify that logged user with <User> role cannot perform <Action> mass action on alerts (Watch List Manager view)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    Then On the screen I don't see "<Actions>" link in Matching Alerts section
#
#    Examples:
#      | User                                          | Actions     |
##      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
##      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
##      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |
#      | admin                                         | Key Actions |