#mvn clean verify -Dcucumber.filter.tags="@05_OddRequestInfoCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Odd
@OddCase
@05_OddRequestInfoCase
@OOTB_CDD

Feature: ODD - 05 - Case - Request Info Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: ODD - 05 - User can request info for the ODD Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I am providing and submitting a search criteria on All Cases:
      | field                | value                |
      | Date From            | 01/01/2020           |
      | Status               | Under Investigation  |
      | Type/Sub-Type        | CDD - ODD            |
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Request Info" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Awaiting Information" on Case Details Page
    When I click on Audit button on Case Details Page
    And I select date from on Case Audit Page
    Then I assert that entry with action "Request Info" is present in Case Audit Log
    
    Examples:
      | user  |
      | admin |
