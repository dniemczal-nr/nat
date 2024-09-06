#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@388_SLAAHTDashboard
@BHFS-5218
@screenshot

Feature: Project Specific - 388 - SLA and AHT Dashboard

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM Alerts Dashboard
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Alert Performance Dashboard"
    Then I assert that the title of the page contains: "Alert Performance Dashboard"

    Examples:
      | user    |
      | admin   |