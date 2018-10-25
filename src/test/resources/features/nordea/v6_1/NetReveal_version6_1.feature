#mvn clean test -Dtags="@6.1" -Denv="http://vml-0649:7001/norkom/login.do"

@NetReveal @6.1
Feature: Test
    Background:
      Given I open NetReveal 6.1 Environment

    Scenario: A test for NetReveal Login and Logout
      Given I am on the NetReveal 6.1 LoginPage
      When I log into NetReveal 6.1 application by login: "admin" and password: "password"
      And I click on NetReveal 6.1 Logout
      Then I am on the NetReveal 6.1 LoginPage

