#mvn clean verify -Dcucumber.filter.tags="@GEN_132_LinkAssociatedPartyToCurrentCase_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase2
@GEN_132_LinkAssociatedPartyToCurrentCase
@NetRevealGenericPermissionsCase_D2
@NetRevealGenericPermissionsCase2_D2
@GEN_132_LinkAssociatedPartyToCurrentCase_D2

Feature: Permissions - 132 - Case - Link Associated Party(s) To Current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link associated party(s) to current case (mass action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I am getting Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I get first Associated Party Name on Associated Parties Page
    And I select first Associated Party checkbox on Associated Parties Page
    And I link Associated Party to current Case on Associated Parties Page (Mass Action)
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Case Details Page
    And I search remembered Associated Party Name using subsearcher on Case Details Page
    And I select first entity checkbox on Case Details Page
    Then I assert that remembered Associated Party is present on Case Details Page
    When I select remembered Associated Party on Case Details Page
    Then I assert that Case is linked to Associated Party in Case tab on Associated Party Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |