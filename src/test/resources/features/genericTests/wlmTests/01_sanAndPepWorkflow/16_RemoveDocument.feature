#mvn clean verify -Dcucumber.filter.tags="16_RemoveDocument" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmSanAndPep
@16_RemoveDocument
@TESTAUTOAI-621
@JenkinsTest
Feature: WLM - S&P - 016 - Alert -Remove Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Remove Document from WLM Alert action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Active/Inactive | Active          |
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Documents" tab on WLM Batch Alert Details Page
    And I attach document if there is no attachment added on WLM Batch Alert Details Page
    And I delete first attached document using trash icon on WLM Batch Alert Details Page
    Then I assert that remembered document is deleted on WLM Batch Alert Details Page

    Examples:
      | user  |
      | admin |