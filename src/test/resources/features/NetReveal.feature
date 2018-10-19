#mvn clean test -Dtags="@NetReveal" -Denv="http://iedc1nkmdevv0531:9090/netreveal/login.do"

@NetReveal
Feature: Test
    Background:
      Given I open NetReveal Environment

    Scenario: A test for NetReveal Login and Logout
      Given I am on the NetReveal LoginPage
      When I log into NetReveal application by login: "admin" and password: "password"
      And I click on Main Menu
      And I wait "5" seconds
      And I click on Logout
      Then I am on the NetReveal LoginPage

    @draft
    Scenario: A test for NetReveal Login and make some searching
      Given I am on the NetReveal LoginPage
      When I log into NetReveal application by login: "admin" and password: "password"
      And I click on Main Menu
      And I wait "2" seconds
      And I click on Group Work menu Item
      And I click on All Alerts menu Item