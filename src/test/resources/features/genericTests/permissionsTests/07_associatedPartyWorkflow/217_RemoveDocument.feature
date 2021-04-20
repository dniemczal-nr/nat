#mvn clean verify -Dcucumber.filter.tags="@GEN_217_RemoveDocument_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@NetRevealGenericPermissionsOther
@GEN_217_RemoveDocument
@NetRevealGenericPermissionsAssociatedParty_D1
@NetRevealGenericPermissionsOther_D1
@GEN_217_RemoveDocument_D1
@ignore

Feature: Permissions - 217 - Associated Party - Remove Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add note to associated party
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first not locked Associated Party on Associated Parties Page
    And I navigate to "Content" tab on Associated Party Details Page
    And I navigate to "Attached Files" tab on Associated Party Details Page
    And I attach document if there is no attachment added on Associated Party Details Page
    And I get first attached document name on Associated Party Details Page
    And I delete first attached document using trash icon on Associated Party Details Page
    Then I assert that remembered document is deleted on Associated Party Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |