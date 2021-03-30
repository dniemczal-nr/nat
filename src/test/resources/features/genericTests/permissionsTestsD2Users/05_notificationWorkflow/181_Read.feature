#mvn clean verify -Dcucumber.filter.tags="@GEN_181_ReadNotification_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsNotification
@NetRevealGenericPermissionsOther
@GEN_181_ReadNotification
@NetRevealGenericPermissionsNotification_D2
@NetRevealGenericPermissionsOther_D2
@GEN_181_ReadNotification_D2

Feature:  Permissions - 181 - Notifications - Read

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can read notification
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I make sure that there is at least one notification send to "<user>" on Inbox Notification Page
    And I get first available Notification text on Inbox Notification Page
    And I access first available Notification on Inbox Notification Page
    Then I assert that Notification can be read on Inbox Notification Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
	  | ISP AML Officer Head Office   |
	  | ISP QA Team                   |
	  | ISP First level Controls      |
	  | Compliance Audit              |
	  | ISP SARs Head Office Function |