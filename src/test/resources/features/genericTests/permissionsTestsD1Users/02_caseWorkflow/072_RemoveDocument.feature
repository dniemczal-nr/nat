#mvn clean verify -Dcucumber.filter.tags="@GEN_072_RemoveDocument_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase1
@GEN_072_RemoveDocument
@NetRevealGenericPermissionsCase_D1
@NetRevealGenericPermissionsCase1_D1
@GEN_072_RemoveDocument_D1
@ignore

Feature: Permissions - 072 - Case - Remove Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove document
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Attached Files" Tab in Content Tab on Case Details Page
    And I attach document if there is no documents attached on Case Details Page
    And I get first attached document name on Case Details Page
    And I delete first attached document using trash icon on Case Details Page
    Then I assert that remembered document is deleted on Case Details Page

    Examples:
      | user            |
	  | ISP AML Analyst |
	  | ISP AML Officer |