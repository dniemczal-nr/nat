#mvn clean verify -Dcucumber.filter.tags="@GEN_222_UnlinkAssociatedParty_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@NetRevealGenericPermissionsOther
@GEN_222_UnlinkAssociatedParty
@NetRevealGenericPermissionsAssociatedParty_D2
@NetRevealGenericPermissionsOther_D2
@GEN_222_UnlinkAssociatedParty_D2

Feature: Permissions - 222 - Associated Party - Unlink Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink associated party
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first not locked Associated Party on Associated Parties Page
    And I navigate to "Subjects" tab on Associated Party Details Page
    And I navigate to "Other Associated Parties" tab on Associated Party Details Page
    And I link manual Associated Party to Associated Party on Associated Party Details Page
    And I search remembered Associated Party Name using subsearcher on Associated Party Details Page
    And I remove first link in Subjects tab on Associated Party Details Page
    Then I assert that remembered Associated Party is not present on Associated Party Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |