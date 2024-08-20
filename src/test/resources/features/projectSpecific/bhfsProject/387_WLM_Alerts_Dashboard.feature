#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@386_WLMAlertsDashboard
@BHFS-5216
@screenshot

Feature: Project Specific - 387 - WLM Alerts Dashboard

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM Alerts Dashboard
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->WLM Alerts Dashboard"
    Then I assert that the title of the page contains: "WLM Alerts Dashboard"

    Examples:
      | user    |
      | admin   |