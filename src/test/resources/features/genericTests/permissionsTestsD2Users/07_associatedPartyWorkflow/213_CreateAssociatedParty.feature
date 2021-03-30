#mvn clean verify -Dcucumber.filter.tags="@GEN_213_CreateAssociatedParty_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@NetRevealGenericPermissionsOther
@GEN_213_CreateAssociatedParty
@NetRevealGenericPermissionsAssociatedParty_D2
@NetRevealGenericPermissionsOther_D2
@GEN_213_CreateAssociatedParty_D2

Feature: Permissions - 213 - Associated Party - Create Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create associated party on associated party page
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I wait for end of the processing
    And I create new Personal Associated Party on Associated Parties Page
    And I search Associated Party with specific name on Associated Parties Page
    Then I assert that Associated Party is created and contains data entered during creation on Associated Parties Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |