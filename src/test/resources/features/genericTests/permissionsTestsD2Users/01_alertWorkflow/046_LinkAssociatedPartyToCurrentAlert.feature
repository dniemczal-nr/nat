#mvn clean verify -Dcucumber.filter.tags="@GEN_046_LinkAssociatedPartyToCurrentAlert_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert2
@GEN_046_LinkAssociatedPartyToCurrentAlert
@NetRevealGenericPermissionsAlert_D2
@NetRevealGenericPermissionsAlert2_D2
@GEN_046_LinkAssociatedPartyToCurrentAlert_D2

Feature: Permissions - 046 - Alert - Link Associated Party To Current Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link associated party to current alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Alert Details Page
    And I link Associated Party To Alert in Associated Party Section on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Alert Details Page
    Then I assert that remembered Associated Party is present on Alert Details Page
    When I select remembered Associated Party on Alert Details Page
    And I navigate to "Alerts" tab on Associated Party Details Page
    And I am searching for remembered alert on Associated Party Details Page
    Then I assert that Alert with remembered id is present on Associated Party Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |