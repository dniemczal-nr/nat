#mvn clean verify -Dtags="@NetRevealSanity"

@NetReveal
@NetRevealSanity
@P1
Feature: NetReveal Menu Items test

  Background:
    Given I open NetReveal Environment

  Scenario: A test for asserting that all of the menu items are displayed correctly
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    Then I assert that the following the menu items are in the system
      | item                  |
      | Home Page             |
      | Change Password       |
      | Logout                |
      | My Work               |
      | Group Work            |
      | Back Office           |
      | Dashboards            |
      | Administration        |
      | Application Builder   |
      | Workflow Configurator |
      | ..........            |