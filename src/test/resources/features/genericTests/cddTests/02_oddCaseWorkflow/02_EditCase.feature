#mvn clean verify -Dcucumber.filter.tags="@02_OddEditCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Odd
@OddCase
@02_OddEditCase
@OOTB_ODD

Feature: ODD - 02 - Case - Edit Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: ODD - 02 - User can edit the ODD Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I am providing and submitting a search criteria on All Cases:
      | field                | value                |
      | Date From            | 01/01/2020           |
      | Status               | Under Investigation  |
      | Type/Sub-Type        | CDD - ODD            |
    When I select the first not locked Case on All Cases Page
    And I am updating description area with text on Case Details Page
    And I assert that Workflow completion success message is visible on Case Details Page
    Then I assert that description area contains text entered during the edition on Case Details Page
    When I click on Audit button on Case Details Page
    And I select date from on Case Audit Page
    Then I assert that case edition record is present in the Audit Log on Case Log page

    Examples:
      | user  |
      | admin |