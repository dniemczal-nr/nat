#mvn clean verify -Dtags="@AML" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SWIFT
@NetReveal
@NetRevealSanity
@NoWLM
@P1
Feature: NetReveal sanity tests - manual 'AML - Susp Activity' Alert can be created

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value            |
      | Type/Sub-Type | Sanctions & PEP  |
    And I enter value: "New" to text filed: "EIM_AlertsSearchResults_interactiveListTable_EIM_AlertStatusResourceKey_filterCell_0"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER sorting_1" in section: "EIM_AlertsSearchResults_interactiveListTable"
    And I 