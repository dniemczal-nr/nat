#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-970 -Dheadless=false

@VMNRUPGRX-933
@ncadisclosures_regression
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
    
# Due date
# Case Reason
# Closure Code
# KYC Refresh
# Glossary Code (read only)
# Code C Applied
# Next Task Due (read only)
# Priority (read only)
# Case Age (read only)
    * Case Management (section)
# Assigned To (read only)
# Created On (read only)
# Assigned By (read only)
# Closed On (read only)
# QA Flag (read only)
# QA Outcome (read only)
# No of Customers (read only)
# No of Alerts (read only)
# Linked to Minor Group (read only)

  *Buttons:*
# Cancel
# Change Case Type
# Update Case Details
    And I assert that I can see any element with text "Alternative Identifier"
    And I assert that I can see any element with text "Description"
    And I assert that I can see any element with text "Type/Sub-Type"
    And I assert that I can see any element with text "Organization Unit"
    And I assert that I can see any element with text "Risk"

    And I assert that I can see any element with text "Disclosure Status"
    And I assert that I can see any element with text "Type /SubType"
    And I assert that I can see any element with text "Org Unit"
    And I assert that I can see any element with text "Subject Name"
    And I assert that I can see any element with text "Subject ID"
    And I assert that I can see any element with text "Subject Tax Number"
    And I assert that I can see any element with text "Account ID"
    And I assert that I can see any element with text "SAR ID"
    And I assert that I can see any element with text "Filed Between"
    And I assert that I can see any element with text "Created By"
    And I assert that I can see any element with text "Last Updated by"
    And I assert that I can see any element with text "Assigned to"
    And I assert that I can see any element with text "Glossary Code"
    And I assert that I can see any element with text "Defence Requested"
    When I click button with label: "Search"
    Then I assert that I can see any element with text "Disclosure ID"
    And I assert that I can see any element with text "Date Created"
    And I assert that I can see any element with text "Created By"
    And I assert that I can see any element with text "Date Last Updated"
    And I assert that I can see any element with text "Case ID"
    And I assert that I can see any element with text "Case Name"
    And I assert that I can see any element with text "Disclosure Status"
    And I assert that I can see any element with text "SAR ID"
    And I assert that I can see any element with text "Assigned To"
    And I assert that I can see any element with text "Filing Type"
    And I assert that I can see any element with text "Disclosure Type"
    And I assert that I can see any element with text "Action"
    And I assert that I can see any element with text "View"
    And I assert that I can see any element with text "Defence Due Date"
    And I assert that I can see any element with text "DAML Response"
    And I assert that I can see any element with text "DAML Received Date"
    And I assert that I can see any element with text "Moratorium Due Date"
    And I assert that I can see any element with text "Moratorium Response"
    And I assert that I can see any element with text "Moratorium Received Date"
    And I logout

    Examples:
      | user                 |
      | test_live_inv        |
      | test_live_snrinv     |
      | test_live_supr       |
      | test_live_mgr        |
      | test_live_risksysmgr |