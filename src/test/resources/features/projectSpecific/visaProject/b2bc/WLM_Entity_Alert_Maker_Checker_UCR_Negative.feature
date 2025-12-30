#mvn clean verify -Dtags="@Negative_Scenario" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Negative_Scenario @Visa_Regression @WFA_SINGLE @JIRA-VSAML-887 @JIRA-VSAML-895 @JIRA-VSAML-889
Feature: Verify maker checker negative test case for Entity alert workflow from RFI Raised to closed and entity rejected

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_admin_wfa_all_02"
    And I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field             | value                |
      | Processing Group  | WLM Processing Group |
      | Data Source       | Subject              |
      | delta_record_flag | Y                    |
      | subject_name      | Yahya Abu            |
      | organization      | B2BC                 |
      | subject_type      | P                    |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    And I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I select key action "2nd Level Review" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page
    And I fill the comment, reason and hit save on "Sanction List Name Match - Alert Escalated" and Comment screen
    And I navigate and attach document on Alert Details Page if document attach is required "true"
    And I select key action "Under Compliance Review" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page
    And I fill the comment, reason and hit save on "Compliance Review needed" and Comment screen

  Scenario: Verify maker checker Notification error msg come when same user mover alert from Under Compliance Review to closed , Closed with issue and entity rejected
    When I select all matches tab on alert detail page
    And I perform an outcome action with outcome value "Close name match and country mismatch" if required
    And  I navigate and attach document on Alert Details Page if document attach is required "true"
    And  I select key action "Close" on Alert Details Page
    Then I assert that maker checker notification is coming on Alert Details Page
    When I select all matches tab on alert detail page
    And I perform an outcome action with outcome value "Close name match and country match" if required
    And  I navigate and attach document on Alert Details Page if document attach is required "true"
    And  I select key action "Closed With Issue" on Alert Details Page
    Then I assert that maker checker notification is coming on Alert Details Page
    When I select all matches tab on alert detail page
    And  I perform an outcome action with outcome value "Name and country match" if required
    And  I select key action "Entity Rejected" on Alert Details Page
    Then I assert that maker checker notification is coming on Alert Details Page
    And I verify all soft asserts