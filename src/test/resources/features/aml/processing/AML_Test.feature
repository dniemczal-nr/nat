@ignore
@common
@P2
@Test13

  ##### DRAFT FOR CREATING FEATURE FILES. READY FEATURES ARE MIGRATED FROM HERE ####

Feature: [BASE][P1][DNBPLATMIG-34] Login verification

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-34
  @DNBPLATMIG-test
  Scenario: A test for NetReveal Login
    When I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I maximize Search My Alerts section

  @alamakota
    #DNBPLATMIG-5265
  Scenario Outline: CDD Risk Tab
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer
    And I click on tab with label: "Override (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Geography"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Customer (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Channel (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Product"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Transactions"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Other (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"

    Examples:
      | custID      |
      | 0101075079A |


  Scenario Outline: CDD Alert
    When I go to Alert with id: "CDD" relating customerId: "<custID>" with view: "Generic"
    And I click on tab with label: "CDD Score History"
    And I click button with label: "Rescore"
    And I enter value: "Test" to text field: "COMMENTS" in popup section
    And I click button with label: "Submit" in popup section
    And I click on tab with label: "Override (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Geography"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Customer (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Channel (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Product"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Transactions"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"
    When I click on tab with label: "Other (X)"
    Then I am validating Weighted Score column
    And I do not see warning containing message: "CBP-10200 - System Error! A general error occurred while trying to perform the requested action"


    Examples:
      | custID      |
      | 0101075079A |