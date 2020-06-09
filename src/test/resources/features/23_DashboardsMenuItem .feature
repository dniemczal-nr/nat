#mvn clean verify -Dtags="@23" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@23
@DashboardsMenuItem
@Permissions
@Dashboards
@WLM
@Screens
@BasePlat

Feature: 23 Dashboards menu item

  Background:
    Given I open NetReveal Environment

  @23-1
  @Visibility
  @Positive
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 23-1 Verify that logged <User> can see Dashboards menu item
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    Then I assert that I can open menu item: "Dashboards"
    And I log out

    Examples:
      | User                                          |
      | WLM Real-Time L1 Supervisor                   |