#mvn clean verify -Dcucumber.filter.tags="@GEN_153_UnlinkCase_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

  #Functionality Not working as intednded

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase2
@GEN_153_UnlinkCase
@NetRevealGenericPermissionsCase_D2
@NetRevealGenericPermissionsCase2_D2
@GEN_153_UnlinkCase_D2
@ignore

Feature: Permissions - 153 - Case - Unlink Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink case
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Related Cases" Tab in Entities Tab on Case Details Page
    And I link another Case to current Case in Related Cases tab on Case Details Page
    And I search remembered Case using filter cell on Case Details Page
    And I get first Case Name on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Case is not present on Case Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |