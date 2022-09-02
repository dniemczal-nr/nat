#mvn clean verify -Dcucumber.filter.tags="@14_LinkToExistingCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

#@Wlm
#@WlmAlerts
#@WlmTf
@14_LinkToExistingCase
@TESTAUTOAI-676
@ignore

Feature: WLM - TF - 014 - Alert - Link Alert to existing Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Specified user can link alert to existing case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Active                |
      | Status          | Released              |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Link To Existing Case" on WLM Alert Details Page
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
    And I select the first available case on All Cases Page
    And I continue linking to existing Case action with action on save "C*" on Alert Details Page
    Then I assert that Alert status is "Linked" on Alert Details Page
    

    Examples:
      | user  |
      | admin |