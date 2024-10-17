#mvn clean verify -Dcucumber.filter.tags="@24_ChangeRelationshipTypeOfCustomerToCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmCases
@WlmSanAndPep
@24_ChangeRelationshipTypeOfCustomerToCase
@TESTAUTOAI-701

Feature: WLM - S&P - 024 - Case - Change Relationship Type of Customer to Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Change Relationship Type of Customer to Case on Case Details Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                  |
      | Name              | TF Case Test timestamp |
      | Description       | Test Create TF Case    |
      | Type/Sub-Type     | Sanctions & PEP        |
      | Organization Unit | Group                  |
    Then I see successfully created Case on case Details Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    Then I assert that remembered Customer is present on Case Details Page
    When I change Customer relationship type to "Suspect" on Case Details Page
    Then I assert that relationship type is changed on Case Details Page

    Examples:
      | user  |
      | admin |