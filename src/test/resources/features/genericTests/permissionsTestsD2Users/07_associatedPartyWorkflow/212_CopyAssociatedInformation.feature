#mvn clean verify -Dcucumber.filter.tags="@GEN_212_CopyAssociatedInformation_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@NetRevealGenericPermissionsOther
@GEN_212_CopyAssociatedInformation
@NetRevealGenericPermissionsAssociatedParty_D2
@NetRevealGenericPermissionsOther_D2
@GEN_212_CopyAssociatedInformation_D2

Feature: Permissions - 212 - Associated Party - Copy Associated Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can copy associated information on associated party page
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first not locked Associated Party on Associated Parties Page
    And I navigate to "Associated Information" tab on Associated Party Details Page
    And I add Associated Information about Arrest Details if there is no added on Associated Party Details Page
    And I count number of Arrest Details Associated Information on Associated Party Details Page
    And I navigate to "1" Arrest Details editing section on Associated Party Details Page
    And I get data from Charged Offence Field on Associated Party Details Page
    And I copy Associated Information about Arrest Details on Associated Party Details Page
    Then I assert that there is one more Arrest Details Associated Information after copy on Associated Party Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |