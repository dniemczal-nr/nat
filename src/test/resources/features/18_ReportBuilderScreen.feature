#mvn clean verify -Dtags="@18" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@18
@ReportBuilderScreen
@Permissions
@ReportBuilder
@WLM
@Reporting
@Screens
@BasePlat

Feature: 18 Report Builder screen

  Background:
    Given I open NetReveal Environment

  @18-1
  @Visibility
  @Positive
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 18-1 Verify that logged <User> can access Report Builder screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    Then I assert that I can open menu item: "Command And Control->Report Builder"
    And I am on Main Menu
    And I log out

    Examples:
      | User                        |
      | WLM Real-Time L1 Supervisor |

  @18-1
  @Visibility
  @Positive
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario Outline: Verify that it is possible to configure a report based on given conditions - all drop downs need to contain correct options
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    Then I assert that I can see following options in Channel dropdown on Report Builder screen
    When I provide following criteria on Report Builder screen
      | field   | value |
      | Channel | WLM   |
    Then I assert that I can see following options in Data Source dropdown on Report Builder screen
    And I assert that I can see following options in Data Source dropdown on Report Builder screen
    And I am on Main Menu
    And I log out

  @EBE000320-2366
    Examples:
      | User  |
      | admin |

