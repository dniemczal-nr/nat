#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-970 -Dheadless=false

@VMNRUPGRX-940
@ncadisclosures_regression2
@ncadisclosures_regression_set_02
@full_regression

Feature: [VMNRUPGRX-940] - Group Work Menu Delta Spec

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed on Group Work Screens
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Tasks->Daily View"
    Then I assert that the title of the page contains: "All Tasks - Daily View"
    When I am on Main Menu
    And I open menu item: "Group Work->All Tasks->Weekly View"
    Then I assert that the title of the page contains: "All Tasks - Weekly View"
    When I am on Main Menu
    And I open menu item: "Group Work->All Tasks->Overdue"
    Then I assert that the title of the page contains: "All Tasks - Overdue View"
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosure"
    Then I assert that I can see any element with text "Case Name"
    And I assert that I can see any element with text "Case ID"
    And I assert that I can see any element with text "Created Between"
    And I assert that I can see any element with text "Last Updated Between"
    And I assert that I can see any element with text "Disclosure ID"
    When I expand section with id: "DISC_SearchDiscSupplementaryRegion_1"
    Then I assert that I can see any element with text "Disclosure Type"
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
      | test_live_fraudtech  |
