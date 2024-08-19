#mvn clean verify -Dcucumber.filter.tags="@383_KYB_CDD_Outbound_Calls_Timestamp_Format"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@384_CDDAlertDashboard
@BHFS-5585
@screenshot

Feature: Project Specific - 384 - CDD Alert Dashboard

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD Alert Dashboard
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->CDD Alerts Dashboard"
    Then I assert that the title of the page contains: "CDD Alerts Dashboard"

    Examples:
      | user    |
      | admin   |