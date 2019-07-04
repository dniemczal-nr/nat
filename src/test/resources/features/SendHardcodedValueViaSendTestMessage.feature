#mvn clean verify -Dtags="@RealTimeTransactions" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@11
@NetReveal
@P2
@WLM
@SendTestMessage
@HardcodedValue

Feature: Send value hardcoded in test via Send Test Message

  Background:
    Given I open NetReveal Environment

  @11-1
  Scenario: A test for NetReveal real time transactions message sending
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    When on the page Send Real-Time Message I am filling Message Text field with message
    When I am clicking Send on Send Real-Time Message page
    Then I am checking success message on Send Real-Time Message page