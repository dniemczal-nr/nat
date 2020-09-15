#mvn clean verify -Dtags="@GEN_093_LinkAnAccountToNewCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@GEN_093_LinkAnAccountToNewCase
@ignore

Feature: Permissions - 093 - Case - Link An Account To New Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link account to new case (from main account details page)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I search all account on Accounts Page
    And I get first Account Id on Accounts Page
    And I select the first available account on Accounts Page
    And I link Account to new Case on Account Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Case Details Page
    Then I assert that remembered Account is present on Case Details Page
    When I select remembered Account on Case Details Page
    And I navigate to "Summary" tab on Account Details Page
    Then I assert that Case with remembered Name is present on Account Details Page
    And I log out using browser

    Examples:
      | user                          |
	  | isp l2 supervisor             |
	  | isp l2 analyst                |
	  | isp competence center manager |