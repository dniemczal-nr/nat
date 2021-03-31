#mvn clean verify -Dcucumber.filter.tags="@GEN_057_UnlinkAssociatedPartyFromAlert_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert2
@GEN_057_UnlinkAssociatedPartyFromAlert
@NetRevealGenericPermissionsAlert_D2
@NetRevealGenericPermissionsAlert2_D2
@GEN_057_UnlinkAssociatedPartyFromAlert_D2

Feature: Permissions - 057 - Alert - Unlink Associated Party from Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions unlink associated party from alert
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Alert Details Page
    And I link Associated Party To Alert in Associated Party Section on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Alert Details Page
    And I search remembered Associated Party Name using subsearcher in Associated Party tab on Alert Details Page
    And I wait for end of the processing
    And I unlink first available record on Alert Details Page
    Then I assert that remembered Associated Party is not present in Associated Parties Tab on Alert Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |