#mvn clean verify -Dtags="@11" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@11
@BasePlat
@SendTestMessage

Feature: 11 Send value hardcoded in test via Send Test Message

  Background:
    Given I open NetReveal Environment

  @11-1
  @NetReveal
  @P2
  @HardcodedValue
  Scenario: 11-1 Send value hardcoded in test via Send Test Message
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    When I provide any value for Message Text field
    When I send the test message
    Then The Action completed successfully message is displayed
    And I am on Main Menu
    And I log out