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
      | User                                          |
      | WLM Real-Time L1 Supervisor                   |