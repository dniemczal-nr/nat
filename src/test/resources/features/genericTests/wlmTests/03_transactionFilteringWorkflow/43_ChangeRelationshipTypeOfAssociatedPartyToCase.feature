#mvn clean verify -Dcucumber.filter.tags="@43_ChangeRelationshipTypeOfAssociatedPartyToCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@43_ChangeRelationshipTypeOfAssociatedPartyToCase
@TESTAUTOAI-642
@JenkinsBG

Feature: WLM - TF - 043 - Case - Change Relationship Type Of Associated Party to Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Change Relationship Type Of Associated Party to Case on Case Details Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Date From     | 01/05/2009            |
      | Status        | Under Investigation   |
    And I select the first available case on All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Case Details Page
    And I unlink all listed entities from Case on Case Details Page
    Then I assert that no entity is linked to case on the current entity view on Case Details Page
    When I link Associated Party to current Case on Case Details Page
    And I change relationship type on Case Details Page
    Then I assert that remembered relationship type is present on Case Details Page

    Examples:
      | user  |
      | admin |