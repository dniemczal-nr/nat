#mvn clean verify -Dcucumber.filter.tags="@GEN_211_DeleteAssociatedInformation_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@NetRevealGenericPermissionsOther
@GEN_211_DeleteAssociatedInformation
@NetRevealGenericPermissionsAssociatedParty_D2
@NetRevealGenericPermissionsOther_D2
@GEN_211_DeleteAssociatedInformation_D2

Feature: Permissions - 211 - Associated Party - Delete Associated Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can delete associated information from associated party
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first not locked Associated Party on Associated Parties Page
    And I navigate to "Associated Information" tab on Associated Party Details Page
    And I add Associated Information about Arrest Details on Associated Party Details Page
    And I navigate to remembered Arrest Details editing section on Associated Party Details Page
    And I delete Associated Information about Arrest Details on Associated Party Details Page
    Then I assert that Associated Information about Arrest Details is deleted on Associated Party Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |