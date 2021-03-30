#mvn clean verify -Dcucumber.filter.tags="@GEN_029_LinkCardToCurrentAlert_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert2
@NetRevealGenericPermissionsAlert03
@GEN_029_LinkCardToCurrentAlert
@NetRevealGenericPermissionsAlert_D2
@NetRevealGenericPermissionsAlert1_D2
@GEN_029_LinkCardToCurrentAlert_D2

Feature: Permissions - 029 - Alert - Link Card To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link card to current alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Cards" Tab in Entities Tab on Alert Details Page
    And I link Card To current Alert in Card tab on Alert Details Page
    Then I assert that remembered Card is present on Alert Details Page
    When I select remembered Card on Alert Details Page
    And I navigate to "Alerts" tab on Card Details Page
    Then I assert that Alert with remembered id is present on Card Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |