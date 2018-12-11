#mvn clean verify -Dtags="@RealTimeTransactions_7.6" -DNRversion="7.6"

@NetReveal_7.6
@NetRevealNonSanity_7.6
@RealTimeTransactions_7.6
@MessageSending_7.6
Feature: NetReveal real time transactions message sending tests for version 7.6

  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal real time transactions message sending
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I am choosing Send Test Message Section
    And on the page Send Real-Time Message I am filling Message Text field with message
    And I am clicking Send on Send Real-Time Message page
    Then I am checking success message on Send Real-Time Message page