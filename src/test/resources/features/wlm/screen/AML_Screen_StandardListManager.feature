@ignore
@REVIEW_ME
@common
@P2
@StandardListManager
Feature: [AML][P2] Screen - Standard List Manager

  Background:
    Given I open environment

  @DNBPLATMIG-685
  Scenario:  Standard List Manager
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
    And I type a value: "Customer Worldcheck Exclusion list Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "EU Country list Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "EU list Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "Generic Transaction EU Exclusion List Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "Generic Transaction HMT Exclusion List Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "Generic Transaction OFAC Exclusion List Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "Generic Transaction UN Exclusion List Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "HM Treasury list Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "HMT Country List Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "OFAC Country list Generic List " to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "OFAC list Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "SWIFT EU Exclusion list Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "SWIFT OFAC Exclusion list Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "Subject UN Exclusion list Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "Subject Worldcheck Exclusion list Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "Subjects_DS Table List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "UN Country List Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "UN List Generic List" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
    And I type a value: "Test" to filter field with id: "wlm_field_listName_filterCell"
    And I do not see any value in column name: "List Name" in section: "Lists"
#    DNBPLATMIG-668 I do not see manu "Historical Alerts Screen"
    When I run test for following jira stories: "DNBPLATMIG-668"
#    And I select menu option: "Group Work" to call screen
#    And I do not see any value in column name: "<string>" in section: "<string>"
#    And I see te
    And I select menu option: "Logout" to call screen
    Then I am on login page

    