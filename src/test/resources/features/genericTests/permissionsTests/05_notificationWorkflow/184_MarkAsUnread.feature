#mvn clean verify -Dcucumber.filter.tags="@GEN_184_MarkNotificationAsUnread" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsNotification
@All
@Smoke
@GEN_184_MarkNotificationAsUnread
@NetRevealOOTB

Feature:  Permissions - 184 - Notifications - Mark As Unread

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can mark notification as unread
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I access first available Notification on Inbox Notification Page
    And I mark Notification as unread on Inbox Notification Page
    Then I assert that first Notification is in "Unread" status on Inbox Notification Page

    Examples:
      | user                 |
      | admin                |
      | test-wlminvestigator |
      | test-wlmsupervisor   |
      | test-cddinvestigator |
      | test-cddsupervisor   |