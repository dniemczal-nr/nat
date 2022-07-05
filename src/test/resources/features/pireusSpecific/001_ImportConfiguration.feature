#mvn clean verify -Dcucumber.filter.tags="@PIR_001_ImportConfiguration" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@PIR_001_ImportConfiguration

Feature: Scenario Manager - 001 - Import Configuration and Risk Model

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user can Import Configuration and Risk Model
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click icon button with title: "Upload configuration"
    Then I upload configuration on Scenario Manager Page
    When I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Risk Model Administration->Import Risk Model"
    And I import risk model on Risk Model Page

    Examples:
      | user  |
      | admin |