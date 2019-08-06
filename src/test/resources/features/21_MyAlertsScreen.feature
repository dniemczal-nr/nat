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

  Scenario Outline: 21-7 Verify that logged user with <User> role cannot perform <Action> mass action on alerts (Generic View)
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

  Scenario Outline: 21-14 Verify that logged user with <User> role cannot perform <Action> mass action on alerts (Watch List Manager view)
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