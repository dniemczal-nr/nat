#mvn clean verify -Dtags="@GEN_232_AddOrUpdateAccountMonitoringStatus_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAccount
@GEN_232_AddOrUpdateAccountMonitoringStatus
@NetRevealGenericPermissionsOther_D1
@NetRevealGenericPermissionsAccount_D1
@GEN_232_AddOrUpdateAccountMonitoringStatus_D1
@ignore

Feature: Permissions - 232 - Account - Add or Update Account Monitoring Status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Add or Update Account Monitoring Status
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I search all account on Accounts Page
    And I select the first available account on Accounts Page
    And I navigate to "Monitors" tab on Account Details Page
    And I overwrite the monitors data
    Then I assert that Monitors tab is updated with correct data

    Examples:
      | user            |
	  | ISP AML Officer |
	  | ISP Governance2 |