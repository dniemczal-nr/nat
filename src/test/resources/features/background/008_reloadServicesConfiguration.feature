#mvn clean verify -Dcucumber.filter.tags="@ReloadServicesConfiguration" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# Author: Bartosz Galazka (Poznan Office)

@Background
@ReloadServicesConfiguration

Feature: Reload Services Configuration in Services Manager

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Reload Services Configuration in Services Manager
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Reload Configuration"
    Then I see success notification

    Examples:
      | user  |
      | admin |