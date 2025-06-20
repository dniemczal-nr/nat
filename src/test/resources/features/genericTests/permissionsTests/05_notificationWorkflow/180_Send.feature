#mvn clean verify -Dcucumber.filter.tags="@GEN_180_SendNotification" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsNotification
@All
@GEN_180_SendNotification
@NetRevealOOTB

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
      | admin                | System User          |
      | test-wlminvestigator | test wlminvestigator |
      | test-wlmsupervisor   | test wlmsupervisor   |
      | test-cddinvestigator | test cddinvestigator |
      | test-cddsupervisor   | test cddsupervisor   |