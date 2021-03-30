#mvn clean verify -Dcucumber.filter.tags="@GEN_005_AddDocument_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert1
@GEN_005_AddDocument
@NetRevealGenericPermissionsAlert_D1
@NetRevealGenericPermissionsAlert1_D1
@GEN_005_AddDocument_D1
@ignore

Feature: Permissions - 005 - Alert - Add Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add document
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Content" tab on Alert Details Page
    And I navigate to "Attached Files" Tab in Content Tab on Alert Details Page
    And I attach document on Alert Details Page
    Then I assert that remembered document is present on Alert Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |