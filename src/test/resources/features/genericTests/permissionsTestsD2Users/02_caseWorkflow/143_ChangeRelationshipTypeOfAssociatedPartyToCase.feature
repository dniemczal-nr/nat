#mvn clean verify -Dcucumber.filter.tags="@GEN_143_ChangeRelationshipTypeOfAssociatedPartyToCase_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase2
@GEN_143_ChangeRelationshipTypeOfAssociatedPartyToCase
@NetRevealGenericPermissionsCase_D2
@NetRevealGenericPermissionsCase2_D2
@GEN_143_ChangeRelationshipTypeOfAssociatedPartyToCase_D2

Feature: Permissions - 143 - Case - Change relationship type of Associated Party to Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can change relationship type of associated party to case
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Case Details Page
    And I link Associated Party if there is no Associated Party linked on Case Details Page
    And I get first Associated Party Name on Case Details Page
    And I change relationship type on Case Details Page
    Then I assert that remembered relationship type is present on Case Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |