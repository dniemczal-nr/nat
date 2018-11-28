#mvn clean test -Dtags="@NetRevealSanity_7.6" -Denv="http://iedc1nkmdevv0511:9090/netreveal/login.do" -DNRversion="7.6"

@NetReveal_7.6
@NetRevealSanity_7.6
Feature: NetReveal sanity tests for version 7.6

  Background:
    Given I open NetReveal Environment

  Scenario: A test for NetReveal Login and Logout
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I am logging out
    Then I am on the NetReveal LoginPage