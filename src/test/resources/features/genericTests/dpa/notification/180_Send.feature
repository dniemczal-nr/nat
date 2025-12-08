#mvn clean verify -Dcucumber.filter.tags="@GEN_180_SendNotificationDpa" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Dpa_creation
@NotificationDpa
@GEN_180_SendNotificationDpa

Feature:  Permissions - 180 - Notifications - Send

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can send notification
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Sent Items"
    And I send Notification to "<actionUser>" on Sent Items Notification Page
    Then I assert that Notification is sent on Sent Items Notification Page
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    Then I assert that Notification is sent on Inbox Notification Page

    Examples:
      | user                 | actionUser           |
      # Positive - date > 10 years
      | admin                | System User          |
      # Negative - date < 10 years
      | admin                | System User          |