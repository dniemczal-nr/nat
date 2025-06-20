#mvn clean verify -Dcucumber.filter.tags="@GEN_181_ReadNotification" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsNotification
@All
@Smoke
@GEN_181_ReadNotification
@NetRevealOOTB

Feature:  Permissions - 181 - Notifications - Read

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can read notification
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I get first available Notification text on Inbox Notification Page
    And I access first available Notification on Inbox Notification Page
    Then I assert that Notification can be read on Inbox Notification Page

    Examples:
      | user                 |
      | admin                |
      | test-wlminvestigator |
      | test-wlmsupervisor   |
      | test-cddinvestigator |
      | test-cddsupervisor   |