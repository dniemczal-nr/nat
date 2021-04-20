#mvn clean verify -Dcucumber.filter.tags="@GEN_184_MarkNotificationAsUnread_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsNotification
@NetRevealGenericPermissionsOther
@GEN_184_MarkNotificationAsUnread
@NetRevealGenericPermissionsNotification_D1
@NetRevealGenericPermissionsOther_D1
@GEN_184_MarkNotificationAsUnread_D1

Feature:  Permissions - 184 - Notifications - Mark As Unread

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can mark notification as unread
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I make sure that there is at least one notification send to "<user>" on Inbox Notification Page
    And I access first available Notification on Inbox Notification Page
    And I mark Notification as unread on Inbox Notification Page
    Then I assert that first Notification is in "Unread" status on Inbox Notification Page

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