#mvn clean verify -Dcucumber.filter.tags="@GEN_184a_DeleteNotificationDpa" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Dpa_closing
@NotificationDpa
@GEN_184a_DeleteNotificationDpa

Feature:  Permissions - 184 - Notifications - Mark As Unread

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can mark notification as unread
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I access first available Notification on Inbox Notification Page
    And I get first available Notification text on Inbox Notification Page
    And I click delete button without trash icon on Inbox Notification Page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I change latest_action_timestamp for Notification for dpa purposes and set year <year>

    Examples:
      | user  | year |
      | admin | 2010 |
      | admin | 2023 |