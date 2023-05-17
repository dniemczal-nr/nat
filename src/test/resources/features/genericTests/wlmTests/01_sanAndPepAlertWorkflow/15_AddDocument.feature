#mvn clean verify -Dcucumber.filter.tags="15_AddDocument" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmSanAndPep
@WlmSanAndPepAlerts
@15_AddDocument
@TESTAUTOAI-620

Feature: WLM - S&P - 015 - Alert - Add Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Add Document to WLM Alert action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Active/Inactive | Active          |
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Documents" tab on WLM Batch Alert Details Page
    And I attach document on WLM Batch Alert Details Page
    Then I assert that remembered document is present on WLM Batch Alert Details Page

    Examples:
      | user  |
      | admin |