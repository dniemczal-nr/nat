#mvn clean verify -Dtags="@3" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@3
@BasePlat
@LogInOut

Feature: 3 Log in and log out from NetReveal

  Background:
    Given I open NetReveal Environment

  @3-1
  @NetReveal
  @P1
  @Sanity
  @Sanity3-1
  @Sanity94
  @Sanity95
  @Sanity95_AML
  @Sanity95_WLM
  Scenario: 3-1 Log in and log out from NetReveal as Admin
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I log out
    Then I am on the NetReveal LoginPage