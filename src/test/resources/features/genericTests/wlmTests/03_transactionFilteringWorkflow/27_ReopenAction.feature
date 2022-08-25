#mvn clean verify -Dcucumber.filter.tags="@27_ReopenAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@27_ReopenAction
@TESTAUTOAI-653

Feature: WLM - TF - 027 - Case - Reopen action on Closed Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Perform Reopen action on Closed Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | <status>              |
      | Date From     | 01/05/2009            |
      | Risk          | <risk>                |
    And I select the first not locked Case on All Cases Page
    Then I assert that Case status is "<status>" on Case Details Page
    When I click key action type: "Re-Open" on Case Details Page
    And I continue action choosing reason "<reason>" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Under Investigation" on Case Details Page

    Examples:
      | user  | reason                                            | status  | risk   |
      | admin | Additional Information Received From Other Source | Closed  | Medium |
      | admin | Additional Information Received From Business     | Closed  | Medium |
      | admin | Additional Alert                                  | Closed  | Medium |
      | admin | Other                                             | Closed  | Medium |
      | admin | Additional Information Received From Other Source | Case QA | High   |
      | admin | Additional Information Received From Business     | Case QA | High   |
      | admin | Additional Alert                                  | Case QA | High   |
      | admin | Other                                             | Case QA | High   |