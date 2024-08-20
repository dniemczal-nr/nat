#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@386_PartnerRiskByMonthDashboard
@BHFS-5313
@screenshot

Feature: Project Specific - 386 - Partner Risk By Month Dashboard

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Partner Risk By Month Dashboard
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Partner Risk by Month Dashboard"
    Then I assert that the title of the page contains: "Partner Risk by Month Dashboard"

    Examples:
      | user    |
      | admin   |