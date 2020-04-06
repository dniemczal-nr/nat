#mvn clean verify -Dtags="@AWorkflow" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@UnlockSession
Feature: Unlock closed sessions
  Special feature made for unlocking locked session from the level of application.

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"

  @Unlock_112
  Scenario: Unlock closed sessions
    When I am on Main Menu
    And I open menu item: "Administration->Operations->Lock Manager"
    And I unlock all closed session on Lock Manager Page
    And I click button with role button and title "Perform"
    Then Success prompt is visible on Any Page
    And I am logging out

