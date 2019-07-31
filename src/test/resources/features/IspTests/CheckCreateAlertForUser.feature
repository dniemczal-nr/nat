#mvn clean verify -Dtags="@NetRevealIsp" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts

Feature: Create Alert Workflow QA.

  Background:
    Given I open NetReveal Environment

  @CreateAlert
  Scenario: Possibility of adding the Description column to the Alert search screen
    When I log into NetReveal as "aml_analyst"
    And I am on Main Menu
    And I am logging out
    Then I am on the NetReveal LoginPage
