#mvn clean verify -Dtags="@10" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@10
@WLM
@SendTestMessage

Feature: 10 Send files from SVN via Send Test Message

  Background:
    Given I open NetReveal Environment

  @10-1
  @NetReveal
  @P2
  @MessagesFromSvn
  Scenario: 10-1 Send files from SVN via Send Test Message
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I assert that The Action completed successfully message is displayed for all files from the SVN directory
    And I am on Main Menu
    And I log out