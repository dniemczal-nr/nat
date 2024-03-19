@all
@screen
@P2
@StandardListManager
Feature: [WLM][P2][DNBPLATMIG-685] Screen WLM - Standard List Manager

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen

  @DNBPLATMIG-685
  Scenario: Standard List Manager - Generic
    When I enter value: "Generic Transaction EU Exclusion List Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "Generic Transaction HMT Exclusion List Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "Generic Transaction OFAC Exclusion List Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "Generic Transaction UN Exclusion List Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    And I logout from application

  @DNBPLATMIG-685
  Scenario: Standard List Manager - Subject
    When I enter value: "Subject UN Exclusion list Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "Subject Worldcheck Exclusion list Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "Subject Dow Jones PFA Exclusion List Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "Subject EU Exclusion list Generic List " to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "Subject OFAC Exclusion list Generic List " to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "Subject HM Treasury Exclusion list Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "Subjects_DS Table List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    And I logout from application

  @DNBPLATMIG-685
  Scenario: Standard List Manager - Other
    # EU
    When I enter value: "EU Country list Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "EU list Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    # HM(T)
    When I enter value: "HM Treasury list Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "HMT Country List Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    # OFAC
    When I enter value: "OFAC Country list Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "OFAC list Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    # SWIFT
    When I enter value: "SWIFT EU Exclusion list Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "SWIFT OFAC Exclusion list Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    # UN
    When I enter value: "UN Country List Generic List" to filter field: "List Name"
    And I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "UN List Generic List" to filter field: "List Name"
    And I do not see any value in column name: "List Name" in section: "Lists"
    # Other
    When I enter value: "Customer Worldcheck Exclusion list Generic List" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    When I enter value: "Test" to filter field: "List Name"
    Then I do not see any value in column name: "List Name" in section: "Lists"
    And I logout from application
