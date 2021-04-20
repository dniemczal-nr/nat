#mvn clean verify -Dtags="@GEN_231_AddOrUpdateAccountExemptionStatus_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAccount
@GEN_231_AddOrUpdateAccountExemptionStatus
@NetRevealGenericPermissionsOther_D1
@NetRevealGenericPermissionsAccount_D1
@GEN_231_AddOrUpdateAccountExemptionStatus_D1
@ignore

Feature: Permissions - 231 - Account - Add or Update Account Exemption Status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Add or Update Account Exemption Status
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I search all account on Accounts Page
    And I select the first available account on Accounts Page
    And I navigate to "Exemptions" tab on Account Details Page
    And I overwrite the exemptions data
    Then I assert that Exemptions tab is updated with correct data

    Examples:
      | user            |
	  | ISP AML Officer |
	  | ISP Governance2 |