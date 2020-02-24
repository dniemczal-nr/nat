#mvn clean verify -Dtags="@AWorkflow" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Old
Feature: Unlock closed sessions
  Special feature made for unlocking locked session from the level of application,
  there is also possibility to uncomment section in hocks that will make sure that
  even fail test do not lock the session.

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"

  @Unlock_112
  Scenario: Unlock closed sessions
    When I am on Main Menu
    And I open menu item: "Administration->Operations->Lock Manager"
    And I unlock all closed session on Lock Manager Page
    Then Success prompt is displayed on Any Page

