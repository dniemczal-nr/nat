#mvn clean verify -Dcucumber.filter.tags="@GEN_214_UpdateAssociatedParty_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@NetRevealGenericPermissionsOther
@GEN_214_UpdateAssociatedParty
@NetRevealGenericPermissionsAssociatedParty_D2
@NetRevealGenericPermissionsOther_D2
@GEN_214_UpdateAssociatedParty_D2

Feature: Permissions - 214 - Associated Party - Update Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update associated party on associated party details page
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search Associated Party from "Manual" Source on Associated Parties Page
    And I select the first not locked Associated Party on Associated Parties Page
    And I navigate to "Associated Party" tab on Associated Party Details Page
    And I update Associated Party Name on Associated Party Details Page
    Then I assert that Associated Party is updated on Associated Party Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |