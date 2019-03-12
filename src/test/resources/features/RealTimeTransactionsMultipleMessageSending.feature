#mvn clean verify -Dtags="@MultiMessageSending" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@RealTimeTransactions
@MessageSending
@MultiMessageSending
@P2
Feature: NetReveal real time transactions multi message sending tests

  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal real time transactions message sending
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I am checking success message for all files in svn message directory
