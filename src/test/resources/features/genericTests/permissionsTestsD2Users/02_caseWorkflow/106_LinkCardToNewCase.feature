#mvn clean verify -Dcucumber.filter.tags="@GEN_106_LinkCardToNewCase_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase1
@GEN_106_LinkCardToNewCase
@NetRevealGenericPermissionsCase_D2
@NetRevealGenericPermissionsCase1_D2
@GEN_106_LinkCardToNewCase_D2

Feature:  Permissions - 106 - Case - Link Card to New Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link card to new case
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Cards"
    And I search all Cards on Cards Page
    And I get first available Card Number on Cards Page
    And I access first available Card on Cards Page
    And I navigate to "Summary" tab on Card Details Page
    And I link Card to new Case in Summary tab on Card Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Cards" Tab in Entities Tab on Case Details Page
    And I link Card To Case in Cards tab on Case Details Page
    Then I assert that Card is linked to Case in Cards Tab on Case Details Page
    When I select remembered Card on Case Details Page
    And I navigate to "Summary" tab on Card Details Page
    Then I assert that Case with remembered Name is present on Card Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |