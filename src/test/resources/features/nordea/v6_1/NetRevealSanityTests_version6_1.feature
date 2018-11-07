#mvn clean test -Dtags="@NetReveal_6.1" -Denv="http://vml-0649:7001/norkom/login.do" -DNRversion="6.1"

@NetReveal_6.1
Feature: NetReveal sanity tests for version 6.1
    Background:
      Given I open NetReveal Environment

    Scenario: A test for NetReveal Login and Logout
      When I log into NetReveal application by login: "admin" and password: "password"
      And I am on Main Menu
      And I am logging out
      Then I am on the NetReveal LoginPage


