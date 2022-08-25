#mvn clean verify -Dcucumber.filter.tags="@28_CloseAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@28_CloseAction
@TESTAUTOAI-654

Feature: WLM - TF - 028 - Case - Close action on Case with Case QA status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Perform Close action on Case with Case QA status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Case QA               |
      | Date From     | 01/05/2009            |
      | Risk          | High                  |
    And I select the first not locked Case on All Cases Page
    Then I assert that Case status is "Case QA" on Case Details Page
    When I click key action type: "Close" on Case Details Page
    And I continue action choosing reason "<reason>" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Closed" on Case Details Page

    Examples:
      | user  | reason                 |
      | admin | Investigation Complete |
      | admin | Other                  |