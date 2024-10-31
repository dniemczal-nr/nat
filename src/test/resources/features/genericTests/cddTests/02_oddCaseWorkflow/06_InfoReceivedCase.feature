#mvn clean verify -Dcucumber.filter.tags="@06_OddInfoReceivedCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Odd
@OddCase
@06_OddInfoReceivedCase
@OOTB_CDD

Feature: ODD - 06 - Case - Info Received Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: ODD - 06 - User can receive info for the ODD Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I am providing and submitting a search criteria on All Cases:
      | field                | value                |
      | Date From            | 01/01/2020           |
      | Status               | Awaiting Information |
      | Type/Sub-Type        | CDD - ODD            |
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Info Received" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Under Investigation" on Case Details Page
    When I click on Audit button on Case Details Page
    And I select date from on Case Audit Page
    Then I assert that entry with action "Info Received" is present in Case Audit Log
    
    Examples:
      | user  |
      | admin |
