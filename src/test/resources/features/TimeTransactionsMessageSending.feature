#mvn clean verify -Dtags="@RealTimeTransactions" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@RealTimeTransactions
@MessageSending
@P2
Feature: NetReveal real time transactions message sending tests

  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal real time transactions message sending
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    When I am choosing Send Test Message Section
    When on the page Send Real-Time Message I am filling Message Text field with message
    When I am clicking Send on Send Real-Time Message page
    Then I am checking success message on Send Real-Time Message page