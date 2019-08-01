#mvn clean verify -Dtags="@NetRevealIsp" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts

Feature: Create Alert Workflow QA.

  Background:
    Given I open NetReveal Environment

  @CreateAlert
  Scenario Outline: Check if specified user can create an alert.
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I am logging out
    Then I am on the NetReveal LoginPage

    Examples:
      | user  |
      | admin |