#mvn clean verify -Dtags="@16" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@16
@WLM
@Permissions
@QueuingAndRouting
@WLM
@Screens
@BasePlat

Feature: 16 Queuing and Routing menu item

  Background:
    Given I open NetReveal Environment

  @16-1
  @Verify
  @Visibility
  @Positive
  @TssLevel1
  @Functional
  @P2
  Scenario Outline: 16-1 Verify that logged user can see Queuing and Routing menu item
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I can open menu item: "Administration->Queuing and Routing"
    And I can open menu item: "Administration"
    Examples:
      | User                                          |
      | WLM Real-Time L1 Supervisor                   |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |



