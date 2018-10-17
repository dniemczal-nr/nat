
Feature: Test
  @NetReveal
  Scenario: A test for NetReveal Login
    Given I am on the NetReveal LoginPage
    When I log into NetReveal application by login: "admin" and password: "password"
    Then I click on Main Menu