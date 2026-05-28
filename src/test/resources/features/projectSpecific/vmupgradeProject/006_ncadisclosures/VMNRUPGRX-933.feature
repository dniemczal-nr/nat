#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-970 -Dheadless=false

@VMNRUPGRX-933
@ncadisclosures_regression2
@ncadisclosures_regression_set_02
@full_regression

Feature: [VMNRUPGRX-933] - Viewing AML Suspicious Activity Case Details

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed on AML Suspicious Activity Case Details
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field       | value                   |
      | Date From   | 01/01/2015              |
      | Case Type   | AML Suspicious Activity |
    And I select the first available case on All Cases Page
    Then I assert that I can see any element with text "Name"
    And I assert that I can see any element with text "Alternative Identifier"
    And I assert that I can see any element with text "Description"
    And I assert that I can see any element with text "Type/Sub-Type"
    And I assert that I can see any element with text "Organization Unit"
    And I assert that I can see any element with text "Risk"
    And I assert that I can see any element with text "Due Date"
    And I assert that I can see any element with text "Case Reason"
    And I assert that I can see any element with text "Closure Code"
    And I assert that I can see any element with text "KYC Refresh"
    And I assert that I can see any element with text "Glossary Code"
    And I assert that I can see any element with text "Code C Applied"
    And I assert that I can see any element with text "Next Task Due"
    And I assert that I can see any element with text "Priority"
    And I assert that I can see any element with text "Case Age"
    And I assert that I can see any element with text "Assigned To"
    And I assert that I can see any element with text "Created On"
    And I assert that I can see any element with text "Assigned By"
    And I assert that I can see any element with text "Closed On"
    And I assert that I can see any element with text "QA Flag"
    And I assert that I can see any element with text "QA Outcome"
    And I assert that I can see any element with text "No of Customers"
    And I assert that I can see any element with text "No of Alerts"
    And I assert that I can see any element with text "Linked to Minor Group"
    And I assert that I can see any element with text "Cancel"
    And I assert that I can see any element with text "Change Case Type"
    And I assert that I can see any element with text "Update Case Details"
    And I logout

    Examples:
      | user                 |
      | test_live_inv        |
      | test_live_snrinv     |
      | test_live_supr       |
      | test_live_mgr        |
      | test_live_risksysmgr |
