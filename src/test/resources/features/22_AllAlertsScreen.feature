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
  @Negative
  @LinkAlertToNewCase
  @AllAlertsScreenGeneric
  @EBE000320-625
  Scenario Outline: 22-1 Verify that logged user with <User> role cannot perform <Action> action on alerts (Generic view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    Then On "Generic" All Alerts screen I don't see "<Actions>" button in Matching Alerts section

    Examples:
      | User                        | Actions            |
      | WLM Real-Time L1 Supervisor | Link to a new Case |

  @ignore
  @22-2
  @NetReveal
  @P2
  @TssLevel1
  @WorkflowLevel1
  @Negative
  @LinkAlertToExistingCase
  @AllAlertsScreenGeneric
  @EBE000320-625
  Scenario Outline: 22-2 Verify that logged user with <User> role cannot perform <Action> action on alerts (Generic view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    Then On "Generic" All Alerts screen I don't see "<Actions>" button in Matching Alerts section

    Examples:
      | User                        | Actions                  |
      | WLM Real-Time L1 Supervisor | Link to an existing Case |

  @ignore
  @22-3
  @NetReveal
  @P2
  @TssLevel1
  @WorkflowLevel1
  @Negative
  @LinkAlertToCurrentCase
  @AllAlertsScreenGeneric
  @EBE000320-625
  Scenario Outline: 22-3 Verify that logged user with <User> role cannot perform <Action> action on alerts (Generic view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    Then On "Generic" All Alerts screen I don't see "<Actions>" button in Matching Alerts section

    Examples:
      | User                        | Actions                  |
      | WLM Real-Time L1 Supervisor | Link to the current Case |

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
  @EBE000320-623
  Scenario Outline: 22-7 Verify that logged user with <User> role can perform Assign mass action on alerts in status <Status> (Generic view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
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
      | User                        | Status           |
      | WLM Real-Time L1 Supervisor | New              |
      | WLM Real-Time L1 Supervisor | Review Requested |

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
  @EBE000320-622
  Scenario Outline: 22-8 Verify that logged user with <User> role cannot perform <Action> mass action on alerts (Generic view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    Then On the screen I don't see "<Actions>" link in Matching Alerts section

    Examples:
      | User                                          | Actions     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |

  @ignore
  @22-9
  @NetReveal
  @P2
  @Negative
  @LinkAlertToNewCase
  @AllAlertsScreenWLM
  @EBE000320-625
  Scenario Outline: 22-9 Verify that logged user with <User> role cannot perform <Action> action on alerts (Watch List Manager view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    Then On "Watch List Manager" All Alerts screen I don't see "<Actions>" button in Matching Alerts section

    Examples:
      | User                        | Actions            |
      | WLM Real-Time L1 Supervisor | Link to a new Case |

  @ignore
  @22-10
  @NetReveal
  @P2
  @TssLevel1
  @Negative
  @LinkAlertToExistingCase
  @AllAlertsScreenWLM
  @EBE000320-625
  Scenario Outline: 22-10 Verify that logged user with <User> role cannot perform <Action> action on alerts (Watch List Manager view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    Then On "Watch List Manager" All Alerts screen I don't see "<Actions>" button in Matching Alerts section

    Examples:
      | User                        | Actions                  |
      | WLM Real-Time L1 Supervisor | Link to an existing Case |

  @ignore
  @22-11
  @NetReveal
  @P2
  @TssLevel1
  @Negative
  @LinkAlertToCurrentCase
  @AllAlertsScreenWLM
  @EBE000320-625
  Scenario Outline: 22-11 Verify that logged user with <User> role cannot perform <Action> action on alerts (Watch List Manager view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    Then On "Watch List Manager" All Alerts screen I don't see "<Actions>" button in Matching Alerts section

    Examples:
      | User                        | Actions                  |
      | WLM Real-Time L1 Supervisor | Link to the current Case |

  @ignore
  @22-15
  @NetReveal
  @P2
  @TssLevel1
  @WorkflowLevel1
  @Positive
  @MMassActionAssign
  @NonChangingStatus
  @AllAlertsScreenWLM
  @EBE000320-623
  Scenario Outline: 22-15 Verify that logged user with <User> role can perform Assign mass action on alerts in status <Status> (Watch List Manager view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I am providing and submitting a search criteria on WLM All Alerts:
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
      | User                        | Status           |
      | WLM Real-Time L1 Supervisor | New              |
      | WLM Real-Time L1 Supervisor | Review Requested |

  @ignore
  @22-16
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
  @AllAlertsScreenWLM
  @EBE000320-622
  Scenario Outline: 22-16 Verify that logged user with <User> role cannot perform <Action> mass action on alerts (Watch List Manager view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    Then On the screen I don't see "<Actions>" link in Matching Alerts section

    Examples:
      | User                                          | Actions     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions |
      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions |

  @ignore
  @22-17
  @NetReveal
  @P2
  @TssLevel1
  @WorkflowLevel1
  @Negative
  @MassActionAddNote
  @NonChangingStatus
  @AllAlertsScreenWLM
  @AllAlertsScreenGeneric
  @EBE000320-623
  Scenario Outline: 22-17 Verify that logged user with <User> role cannot perform <Action> mass action on alerts on <View> View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then On "<View>" All Alerts screen I don't see "<Actions>" button in Matching Alerts section

    Examples:
      | User                                          | Actions  | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Add Note | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Add Note | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Add Note | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Add Note | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Add Note | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Add Note | Watch List Manager |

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
  @EBE000320-623
  Scenario Outline: 22-18 Verify that logged user with <User> role can perform Assign to me action on alerts (Generic view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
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
      | User                                          | Name                                 |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | A L1_ON                              |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | A L1_OFF                             |
      | WLM Real-Time L1 Investigator 4-eyes Required | A wlm_l1_investigator_4eyes_required |

  @ignore
  @22-19
  @NetReveal
  @P2
  @TssLevel1
  @WorkflowLevel1
  @Positive
  @ActionAssignToMe
  @NonChangingStatus
  @AllAlertsScreenWLM
  @EBE000320-623
  Scenario Outline: 22-19 Verify that logged user with <User> role can perform Assign to me action on alerts (Watch List Manager view)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I am providing and submitting a search criteria on WLM All Alerts:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | New                    |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
    And I select Assign to me option for an unlocked alert
    Then I can see logged user's "<Name>" in Assigned To field on Alert Details tab

    Examples:
      | User                                          | Name                                 |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | A L1_ON                              |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | A L1_OFF                             |
      | WLM Real-Time L1 Investigator 4-eyes Required | A wlm_l1_investigator_4eyes_required |