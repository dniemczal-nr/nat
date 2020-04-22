#mvn clean verify -Dtags="@AddOrUpdateAccountExemptionStatus" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@AddOrUpdateAccountExemptionStatus

Feature: Permissions - 231 - Account - Add or Update Account Exemption Status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Add or Update Account Exemption Status
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I search a sample account on Accounts Page
    And I select the first available account on Accounts Page
    And I navigate to "Exemptions" tab on Account Details Page
    And I overwrite the exemptions data
    Then I assert that Exemptions tab is updated with correct data

    Examples:
      | user        |
      | admin       |
      | aml_officer |