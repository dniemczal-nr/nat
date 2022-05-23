#mvn clean verify -Dtags="@16" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@16
@WLM
@Permissions
@QueuingAndRouting
@WLM
@Screens
@BasePlat
@MainMenu

Feature: 16 Queuing and Routing menu item

  Background:
    Given I open NetReveal Environment

  @ignore
  @16-1
  @Verify
  @Visibility
  @Positive
  @TssLevel1
  @Functional
  @P2
  @EBE000320-625
  Scenario Outline: 16-1 Verify that logged <User> can see Queuing and Routing menu item
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    Then I assert that I can open menu item: "Administration->Queuing and Routing"
    And I log out

    Examples:
      | User                                          |
      | WLM Real-Time L1 Supervisor                   |