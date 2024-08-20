#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@385_PartnerRiskDashboard
@BHFS-5585
@screenshot

Feature: Project Specific - 385 - Partner Risk Dashboard

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Partner Risk Dashboard
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Partner Risk Dashboard"
    Then I assert that the title of the page contains: "Partner Risk Dashboard"

    Examples:
      | user    |
      | admin   |