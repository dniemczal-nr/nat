#mvn clean verify -Dcucumber.filter.tags="@GEN_184_MarkNotificationAsUnread" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsNotification
@All
@OOTB_EIM
@GEN_184a_DeleteNotificationDpa

Feature:  Permissions - 184 - Notifications - Mark As Unread

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can mark notification as unread
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I access first available Notification on Inbox Notification Page
    And I click button with label: "Delete"
    Then I see success containing message: "CFG-20009 - Workflow action completed."

    Examples:
      | user  |
      | admin |