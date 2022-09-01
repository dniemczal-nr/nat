#mvn clean verify -Dcucumber.filter.tags="@24_CloseAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@24_CloseAction
@TESTAUTOAI-649

Feature: WLM - TF - 024 - Case - Close action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Perform Close action on Case with Under Investigation status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Under Investigation   |
      | Date From     | 01/05/2009            |
    And I select the first not locked Case on All Cases Page
    Then I assert that Case status is "Under Investigation" on Case Details Page
    When I click key action type: "Close" on Case Details Page
    And I continue action choosing reason "<reason>" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Closed" on Case Details Page

    Examples:
      | user  | reason                              |
      | admin | Recipient not Identified            |
      | admin | Client Not Identified               |
      | admin | Origin of funds not identified      |
      | admin | Destination of funds not identified |
      | admin | No economic justification           |
      | admin | Schema Not Identified               |
      | admin | Recipient Identified                |
      | admin | Client Identified                   |
      | admin | Origin of Funds Identified          |
      | admin | Destination of Funds Identified     |
      | admin | Economic Justification              |
      | admin | Schema Identified                   |
      | admin | Other                               |