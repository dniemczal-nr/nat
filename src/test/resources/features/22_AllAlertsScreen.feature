#mvn clean verify -Dtags="@22" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@22
@Workflows
@Permissions
@AllAlertsScreen
@EBE000320-622
@EBE000320-623

Feature: 21 Alert Details Screen

  Background:
    Given I open NetReveal Environment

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
      | User                        | Status           |
      | WLM Real-Time L1 Supervisor | New              |
      | WLM Real-Time L1 Supervisor | Review Requested |


  @ignore
  @22-8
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

  Scenario Outline: 22-8 Verify that logged user with <User> role cannot perform <Action> mass action on alerts
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then On All Alerts screen I don't see <Actions> button in Matching Alerts section

    Examples:
      | User                                          | Actions     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |