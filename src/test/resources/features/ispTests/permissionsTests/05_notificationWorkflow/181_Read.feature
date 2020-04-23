#mvn clean verify -Dtags="@ReadNotification" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@ReadNotification

Feature:  Permissions - 181 - Notifications - Read

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can read notification
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I get first available Notification text on Inbox Notification Page
    And I access first available Notification on Inbox Notification Page
    Then I assert that Notification can be read on Inbox Notification Page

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
