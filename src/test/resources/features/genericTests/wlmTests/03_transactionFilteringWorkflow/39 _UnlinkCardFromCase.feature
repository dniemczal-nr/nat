#mvn clean verify -Dcucumber.filter.tags="@39_UnlinkCardFromCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@39_UnlinkCardFromCase
@TESTAUTOAI-680
@JenkinsBG

Feature: WLM - TF - 039 - Case - Unlink Card from Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Unlink Card from Case from Entities->Cards tab on Case Details Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Date From     | 01/05/2009            |
      | Status        | Under Investigation   |
    And I select the first available case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Cards" Tab in Entities Tab on Case Details Page
    And I link Card To Case in Cards tab on Case Details Page
    Then I assert that Card is linked to Case in Cards Tab on Case Details Page
    When I unlink all listed entities from Case on Case Details Page
    Then I assert that no entity is linked to case on the current entity view on Case Details Page

    Examples:
      | user  |
      | admin |