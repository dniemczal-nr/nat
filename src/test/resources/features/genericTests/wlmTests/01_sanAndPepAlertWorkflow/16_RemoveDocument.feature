#mvn clean verify -Dcucumber.filter.tags="16_RemoveDocument" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmAlerts
@WlmSanAndPep
@WlmSanAndPepAlerts
@16_RemoveDocument
@TESTAUTOAI-621

Feature: WLM - S&P - 016 - Alert - Remove Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Remove Document from WLM Alert action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Active/Inactive | Active          |
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Documents" tab on S&P Alert Details Page
    And I attach document on Alert Details Page
    Then I assert that remembered document is present on Alert Details Page
    When I delete first attached document using trash icon on Alert Details Page
    Then I assert that remembered document is deleted on Alert Details Page

    Examples:
      | user  |
      | admin |