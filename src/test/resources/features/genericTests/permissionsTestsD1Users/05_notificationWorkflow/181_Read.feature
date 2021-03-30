#mvn clean verify -Dcucumber.filter.tags="@GEN_181_ReadNotification_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsNotification
@NetRevealGenericPermissionsOther
@GEN_181_ReadNotification
@NetRevealGenericPermissionsNotification_D1
@NetRevealGenericPermissionsOther_D1
@GEN_181_ReadNotification_D1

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
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Reviewer                   |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |
	  | ISP Governance2                |
	  | ISP Quality Assurance Local    |
	  | ISP Quality Assurance          |