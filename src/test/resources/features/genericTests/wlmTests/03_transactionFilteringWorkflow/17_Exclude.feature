#mvn clean verify -Dcucumber.filter.tags="17_Exclude" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@17_Exclude
@TESTAUTOAI-624
@JenkinsTest
Feature: WLM - TF - 017 - Alert - Exclude

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Adds Alert to exclusion list
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Active/Inactive | Active                |
    And I select the first not locked alert on All Alerts Page
    And I select first matching Alert checkbox on SL Alert Details Page
    And I confirm by pressing exclude button on Alert Details Page
    Then I assert that Alert is Excluded on Alert Details Page

    Examples:
      | user  |
      | admin |
