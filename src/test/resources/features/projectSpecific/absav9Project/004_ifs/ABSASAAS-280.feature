#mvn clean verify -Dcucumber.filter.tags="@regression_test" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@tz_testing
@regression_test

Feature: NR OOTB UI Screen access

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal OOTB UI Screen access test for user: "<user>"
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
    Then I assert that I can see screen with name: "Configurations"
    And I assert that I can see tab with name: "Production"
    And I assert that I can see tab with name: "Development"
    When I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Shared List Management"
    Then I assert that I can see screen with name: "AML - Suspicious Activity Configurations"
    And I assert that I can see tab with name: "Production"
    And I assert that I can see tab with name: "Development"
    When I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Refresh"
    Then I assert that I can see screen with name: "Refresh AML Configuration"
    And I assert that I can see any element with the following ids
      | EIM_REFRESH_MODELtab                             |
      | EIM_REFRESH_LISTtab                              |
      | EIM_REFRESH_MODELEIM_ModelRefresh_ConfirmPopUp10 |
      | EIM_REFRESH_LISTEIM_Refresh_List2                |
    And I logout

    Examples:
      | user  |
      | admin |