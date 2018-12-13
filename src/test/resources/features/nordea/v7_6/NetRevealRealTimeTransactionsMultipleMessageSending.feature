#mvn clean verify -Dtags="@MultiMessageSending_7.6" -DNRversion="7.6"

@NetReveal_7.6
@NetRevealNonSanity_7.6
@RealTimeTransactions_7.6
@MessageSending_7.6
@MultiMessageSending_7.6
Feature: NetReveal real time transactions multi message sending tests for version 7.6

  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal real time transactions message sending
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    When I am choosing Send Test Message Section
    Then I am checking success message for all files in directory "X:\\YYY\\ZZZ"