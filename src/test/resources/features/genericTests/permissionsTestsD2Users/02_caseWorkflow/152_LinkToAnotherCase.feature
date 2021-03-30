#mvn clean verify -Dcucumber.filter.tags="@GEN_152_LinkToAnotherCase_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase2
@GEN_152_LinkToAnotherCase
@NetRevealGenericPermissionsCase_D2
@NetRevealGenericPermissionsCase1_D2
@GEN_152_LinkToAnotherCase_D2

Feature: Permissions - 152 - Case - Link to Another Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link to another case (mass action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I get "2" available Case Name on All Cases Page
    And I select "2" entity checkbox on All Cases Page
    And I link Case to current Case on All Cases Page (Mass Action)
    When I navigate back to current Case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Related Cases" Tab in Entities Tab on Case Details Page
    And I search remembered Case using filter cell on Case Details Page
    And I wait for end of the processing
    Then I assert that remembered Case is present on Case Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |