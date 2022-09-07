#mvn clean verify -Dcucumber.filter.tags="@38_UnlinkTransactionFromCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@38_UnlinkTransactionFromCase
@TESTAUTOAI-638
@JenkinsBG

Feature: WLM - TF - 038 - Case - Unlink Transaction from Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Unlink Transaction from Case on Entities->Transactions tab on Case Details Page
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
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    And I click link Another Transaction to the Case in Transactions tab on Transactions Page
    And I search all Transactions on Transactions Page
    And I get first available Transactions Id on Transactions Page
    And I select first available Transactions checkbox on Transactions Page
    And I link Transaction to current Case on Transactions Page (Mass Action)
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    Then I assert that remembered Transaction is present on Case Details Page
    When I unlink all listed entities from Case on Case Details Page
    Then I assert that no entity is linked to case on the current entity view on Case Details Page

    Examples:
      | user  |
      | admin |