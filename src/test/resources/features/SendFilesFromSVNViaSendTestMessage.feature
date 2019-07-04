#mvn clean verify -Dtags="@MultiMessageSending" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@10
@NetReveal
@P2
@WLM
@SendTestMessage
@MessagesFromSvn

Feature: Send files from SVN via Send Test Message

  Background:
    Given I open NetReveal Environment

  @10-1
  Scenario: A test for NetReveal real time transactions message sending
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I am checking success message for all files in svn message directory
