#mvn clean verify -Dcucumber.filter.tags="@41_UpdateAssociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@41_UpdateAssociatedParty
@TESTAUTOAI-663

Feature: WLM - TF - 040 - Case - Update Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Specified user can Update Associated Party on Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Date From     | 01/05/2009            |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Case Details Page
    And I select the first available Associated Party on Associated Parties Page
    And I update Associated Information about Occupation Details on Associated Party Details Page
    Then I assert that Associated Party Occupation is updated on Associated Party Details Page

    Examples:
      | user  |
      | admin |