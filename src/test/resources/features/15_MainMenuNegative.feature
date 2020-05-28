#mvn clean verify -Dtags="@15" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@15
@WLM
@Permissions
@WLM
@Screens
@BasePlat
@MainMenu

Feature: 15 Main Menu Negative

  Background:
    Given I open NetReveal Environment

  @15-1
  @Visibility
  @Negative
  @CreateAlertScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-1 Verify that logged user cannot see Create Alert screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "My Work->My Alerts->Create Alert"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |
      | WLM Real-Time L1 Supervisor                   |

  @15-2
  @Visibility
  @Negative
  @PerformanceProcedures
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-2 Verify that logged user cannot see Performance procedures menu item
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "Performance procedures"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-3
  @Visibility
  @Negative
  @AllEFiles
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-3 Verify that logged user can't see All E-Files menu item
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "Group Work->All E-Files"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-4
  @Visibility
  @Negative
  @EventsScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-4 Verify that logged user can't see Events screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "Back Office->Events"
    And I log out
    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-5
  @Visibility
  @Negative
  @CardsScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-5 Verify that logged user can't see Cards screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "Back Office->Cards"
    And I log out
    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-6
  @Visibility
  @Negative
  @AllMinorGroupsScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-6 Verify that logged user can't see All Minor Groups screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "Group Work->All Minor Groups"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-7
  @Visibility
  @Negative
  @MyMinorGroupsScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-7 Verify that logged user can't see My Minor Groups screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "My Work->My Minor Groups"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-8
  @Visibility
  @Negative
  @CommandAndControl
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-8 Verify that logged user can't see Command And Control menu item
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "Command And Control"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-9
  @Negative
  @DisclosuresHomeScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-9 Verify that logged user can't see Disclosures: Home screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "Group Work->Disclosures: Home"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-10
  @Visibility
  @Negative
  @AllDisclosuresScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-10 Verify that logged user can't see All Disclosures screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "Group Work->All Disclosures"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-11
  @Visibility
  @Negative
  @MyDisclosures
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-11 Verify that logged user can't see My Disclosures menu item
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "My Work->My Disclosures"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-12
  @Visibility
  @Negative
  @AllCasesScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-12 Verify that logged user can't see All Cases screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "Group Work->All Cases"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-13
  @Visibility
  @Negative
  @MyCasesScreen
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-13 Verify that logged user can't see My Cases in menu
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "My Work->My Cases"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-14
  @Visibility
  @Negative
  @QueuingAndRouting
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-14 Verify that logged user can't see Queuing and Routing menu item
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "Administration->Queuing and Routing"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @15-15
  @Visibility
  @Negative
  @Dashboards
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 15-15 Verify that logged user can't see Dashboards menu item
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I cannot open menu item: "Dashboards"
    And I log out

    Examples:
      | User Role                                     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |

  @ignore
  @15-16
  @P2
  @AML
  @Visibility
  @Screens
  @AllAlertsScreen
  @MyAlertsScreen
  @KeyActionsSection
  @Permissions
  @Negative
  @Functional
  @EBE000320-1520
  @1520-Workflows
  Scenario Outline: 15-16 Verify that logged user with <User Role> role can't see <Menu item> menu items
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I cannot open menu item: "<Menu Item>"
    And I log out

    Examples:
      | User Role                              | Menu Item  |
      | System Administration                  | Group Work |
      | System Administration                  | My Work    |

      | User Administration                    | Group Work |
      | User Administration                    | My Work    |

      | Administration Role                    | Group Work |
      | Administration Role                    | My Work    |

      | Enterprise Investigation Administrator | Group Work |
      | Enterprise Investigation Administrator | My Work    |

      | Nordea Local Administrator             | Group Work |
      | Nordea Local Administrator             | My Work    |

      | Command and Control Report Builder     | Group Work |
      | Command and Control Report Builder     | My Work    |

      | Command and Control Administrator      | Group Work |
      | Command and Control Administrator      | My Work    |

      | Scenario Manager Lists - Denmark       | Group Work |
      | Scenario Manager Lists - Denmark       | My Work    |