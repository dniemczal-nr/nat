#mvn clean verify -Dtags="@SendNotification" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@SendNotification

Feature:  Permissions - 180 - Notifications - Send

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can send notification
    When I open NetReveal Environment
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Sent Items"
    And I send Notification to "<user>" on Sent Items Notification Page
    Then I assert that Notification is sent on Sent Items Notification Page
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    Then I assert that Notification is sent on Inbox Notification Page

    Examples:
      | user                           |
      | admin                          |
      | aml_analyst                    |
      | aml_officer                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |
      | quality_assurance              |
      | quality_assurance_local        |
