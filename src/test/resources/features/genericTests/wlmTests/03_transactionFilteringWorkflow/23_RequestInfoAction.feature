#mvn clean verify -Dcucumber.filter.tags="@23_RequestInfoAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@23_RequestInfoAction
@TESTAUTOAI-648

Feature: WLM - TF - 023 - Case - Request Info action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Perform Request Info action on Case with Under Investigation status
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
    When I click key action type: "Request Info" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Awaiting Information" on Case Details Page

    Examples:
      | user  |
      | admin |