#mvn clean verify -Dtags="@23" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123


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
      | User                        |
      | WLM Real-Time L1 Supervisor |

  @23-4
  @EBE000320-2522
  Scenario: 23-4 Verify that the values in the Transaction Id, No. of Matches and Message Id columns do not contain ".00"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Dashboards->Transaction Filtering MIS"
    And I search for alerts from last "1" days on MIS Report: Transaction Filtering screen
    Then I assert that values from following columns do not contain ".00" on MIS Report: Transaction Filtering screen
      | Transaction Id |
      | No. of Matches |
      | Message Id     |
    And I am on Main Menu
    And I log out