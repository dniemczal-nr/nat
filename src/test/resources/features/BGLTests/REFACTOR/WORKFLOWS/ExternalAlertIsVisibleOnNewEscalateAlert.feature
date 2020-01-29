#mvn clean verify -Dtags="@ExternalAlertIsVisibleOnNewEscalateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ExternalAlertIsVisibleOnNewEscalateAlert
@BGL
@WORKFLOWS
@EBE000407-387

Feature: External Alert is visible on New Escalated Alerts L2

  Background:
    Given I open NetReveal Environment

  Scenario: External Alert is visible on New Escalated Alerts L2
    When Prepare external alerts data file
    And I start generation of external alerts
    Then I wait for files to be processed
    When I log into NetReveal as "l2_investigator_commercial"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Alerts L2 | Visible |
    And I am on Main Menu
    And I am logging out
