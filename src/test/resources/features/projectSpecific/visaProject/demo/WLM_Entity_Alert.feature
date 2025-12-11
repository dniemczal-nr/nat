@Visa_Sanity
Feature: Verify Alert workflow

  Background:
    Given I open NetReveal Environment


  Scenario Outline: Verify Alert workflow from "<From Status>" to "<To Status>"
    Given I log into NetReveal as "<user>"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field             | value     |
      | delta_record_flag | Y         |
      | subject_name      | Yahya Abu |
      | organization      | B2BC      |
      | subject_type      | P         |
    Then I use the alert ID
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    When I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action if "<outcome action>" is true
    And I navigate and attach document on Alert Details Page if "<document attached>" is true
    Then I assert that remembered document is present on Alert Details Page if "<document attached>" is true
    And I select key action "<To Status>" on Alert Details Page
    When I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    When I navigate to "Audit Logs" tab on TF Alert Details Page
    And I assert that following reason: "<reason>" is present on Alert Audit Log page

    Examples:
      | user  | From Status      | To Status               | reason                                     | outcome action | document attached |
      | admin | Ready            | 2nd Level Review        | Sanction List Name Match - Alert Escalated | false          | false             |
      | admin | 2nd Level Review | Under Compliance Review | Compliance Review needed                   | false          | true              |