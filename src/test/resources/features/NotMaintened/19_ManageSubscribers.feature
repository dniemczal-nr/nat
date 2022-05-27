#mvn clean verify -Dtags="@19" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@19
@WLM
@Permissions
@ManageSubscribersScreen
@BasePlat
@NetReveal
@ManageSubscribers

Feature: 19 Manage Subscribers

  Background:
    Given I open NetReveal Environment

  @ignore
    @19-1
    @NetReveal
    @P2
    @Visibility
    @TssLevel1
    @Screens
    @Positive
    @ManageSubscribers
    @Subscribe
  Scenario Outline: 19-1 Verify that logged <User1> can search and subscribe <User2> in WLM Investigator Group to queue <Queue>
    When I log into NetReveal as "<User1>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I search for "<User2>" Name and "WLM Investigation Group" in Search for Users section on Manage Subscribers screen
    And I select "<User2>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that "<Queue>" is not already subscribed on Manage Subscribers screen
    When I choose "<Queue>" from Candidate Queues section and click Subscribe button on Manage Subscribers screen
    And I select "<User2>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that "<Queue>" is now visible in Subscribed Queues section on Manage Subscribers screen
    And I am on Main Menu
    And I log out

    @EBE000320-625
    Examples:
      | User1                       | User2            | Queue                            |
      | WLM Real-Time L1 Supervisor | wlm investigator | TF Real time Investigation Queue |

    @EBE000320-1630
    Examples:
      | User1                                       | User2            | Queue                            |
      | L1 Supervisor Role                          | wlm investigator | TF Real time Investigation Queue |
      | L2 Supervisor Role                          | wlm investigator | TF Real time Investigation Queue |
      | WLM Alert Investigation Administrator Role  | wlm investigator | TF Real time Investigation Queue |

    @EBE000320-1652
    Examples:
      | User1                      | User2            | Queue                            |
      | L1 TSS Supervisor DK group | wlm investigator | TF Real time Investigation Queue |
      | L2 TSS Supervisor DK group | wlm investigator | TF Real time Investigation Queue |

  @ignore
    @19-2
    @NetReveal
    @P2
    @Visibility
    @TssLevel1
    @Screens
    @Positive
    @ManageSubscribers
    @Unsubscribe
    @EBE000320-625
  Scenario Outline: 19-2 Verify that logged <User1> can search and unsubscribe <User2> in WLM Investigator Group to queue <Queue>
    When I log into NetReveal as "<User1>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I search for "<User2>" Name and "WLM Investigation Group" in Search for Users section on Manage Subscribers screen
    And I select "<User2>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that "<Queue>" is subscribed on Manage Subscribers screen
    When I choose "<Queue>" from Subscribed Queues section and click Unsubscribe button on Manage Subscribers screen
    And I select "<User2>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that "<Queue>" is now visible in Candidate Queues section on Manage Subscribers screen
    And I am on Main Menu
    And I log out

    @EBE000320-625
    Examples:
      | User1                       | User2          | Queue                            |
      | WLM Real-Time L1 Supervisor | wlm supervisor | TF Real time Investigation Queue |

    @EBE000320-1630
    Examples:
      | User1                                       | User2            | Queue                            |
      | L1 Supervisor Role                          | wlm investigator | TF Real time Investigation Queue |
      | L2 Supervisor Role                          | wlm investigator | TF Real time Investigation Queue |
      | WLM Alert Investigation Administrator Role  | wlm investigator | TF Real time Investigation Queue |

    @EBE000320-1652
    Examples:
      | User1                      | User2            | Queue                            |
      | L1 TSS Supervisor DK group | wlm investigator | TF Real time Investigation Queue |
      | L2 TSS Supervisor DK group | wlm investigator | TF Real time Investigation Queue |

  @19-3
    @ignore
    @P3
    @Functional
    @Negative
    @QueuesUnavailable
  Scenario Outline: 19-3 Verify that the "<User Name>" user cannot be subscribed to any queue
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I search for user "<User Name>" on Manage Subscribers screen
    Then I assert that there are no subscribed queues on the Manage Subscribers screen
    And I assert that there are no candidate queues on the Manage Subscribers screen
    And I am on Main Menu
    And I log out

    @EBE000320-3404
    Examples:
      | User Name                              |
      | AML Supervisor Nordea Bank CN Group    |
      | AML Supervisor Nordea Bank DE Group    |
      | AML Supervisor Nordea Bank DK Group    |
      | AML Supervisor Nordea Bank FCIIA Group |
      | AML Supervisor Nordea Bank FI Group    |
      | AML Supervisor Nordea Bank GB Group    |
      | AML Supervisor Nordea Bank LU Group    |
      | AML Supervisor Nordea Bank NO Group    |
      | AML Supervisor Nordea Bank PL Group    |
      | AML Supervisor Nordea Bank SE Group    |
      | AML Supervisor Nordea Bank SG Group    |
      | MLRO Group                             |