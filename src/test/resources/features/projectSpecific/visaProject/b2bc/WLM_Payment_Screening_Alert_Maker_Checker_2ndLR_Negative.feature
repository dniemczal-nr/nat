#mvn clean verify -Dtags="@Negative_Scenario" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@b2bc @Negative_Scenario @WFA_SINGLE @WFA_S&P&AM @JIRA-VSAML-39 @JIRA-VSAML-900 @Visa_Regression

Feature: Verify maker checker  test case for payment screening alert workflow from  2nd level Review to Payment Blocked

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_admin_wfa_all_01"
    And I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field            | value                |
      | Processing Group | WLM Processing Group |
      | Data Source      | SWIFT                |
      | 39_text          | Syrien               |
      | organisation     | B2BC                 |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    And I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I select key action "2nd Level Review" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page
    And I fill the comment, reason and hit save on "Potential match to hits on “XXXX” and “XXXX” in the message field. Escalated for further review and disposition." and Comment screen

  Scenario: Verify maker checker Notification error msg come when same user mover alert from  2nd level Review to Payment Blocked
    When I perform an outcome action with outcome value "TM - Potential match to hits in the message field" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "true"
    And I select key action "Payment Blocked" on Alert Details Page
    Then I assert that maker checker notification is coming on Alert Details Page
