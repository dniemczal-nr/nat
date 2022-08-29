#mvn clean verify -Dcucumber.filter.tags="18_AddDocument" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@18_AddDocument
@TESTAUTOAI-625
@JenkinsTest
Feature: WLM - TF - 018 - Alert - Add Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Add Document to TL Alert action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Active/Inactive | Active                |
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Attached" tab on WLM SL Alert Details Page
    And I attach document on WLM SL Alert Details Page
    Then I assert that remembered document is present on WLM SL Alert Details Page

    Examples:
      | user  |
      | admin |
