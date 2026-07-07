#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@Permission-OOTB -Dheadless=false



@snb_apps_93
@Permission-OOTB
@snb_apps_93_2.04.0
@snb_apps_93_003
#@snb_apps_93_002 - moved for time-saving purpose

Feature:  OOTB - Notes and Files - Add Note

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Add Note
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Alert ID        | W%         |
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
#    And I am searching for alert with ID "W%" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I click element by id: "WLM_AlertNotes_EimInt_v46tab"
    And I add a note on Alert Details Page
    And I assert that new Note is created on Alert Details Page
    Then I am logging out

    Examples:
      | user                       | Domain             |
      | aml_investigator           | AML                |
      | aml_supervisor             | AML                |
      | payment_ops_investigator   | Payment Operations |
      | payment_ops_supervisor     | Payment Operations |
      | compliance_investigator    | Compliance         |
      | compliance_supervisor      | Compliance         |
      | ssu_investigator           | SSU                |
      | ssu_supervisor             | SSU                |
      | legal_supervisor           | Legal              |
      | legal_investigator         | Legal              |
      | outgoing_coll_investigator | Outgoing Coll      |
      | outgoing_coll_supervisor   | Outgoing Coll      |
      | inward_lg_investigator     | Inward LG          |
      | inward_lg_supervisor       | Inward LG          |
      | incoming_coll_investigator | Incoming Coll      |
      | incoming_coll_supervisor   | Incoming Coll      |
      | import_lc_investigator     | Import LC          |
      | outward_lg_investigator    | Outward LG         |
      | outward_lg_supervisor      | Outward LG         |
      | import_lc_supervisor       | Import LC          |
      | export_lc_investigator     | Export LC          |
      | export_lc_supervisor       | Export LC          |
      | prescreening_investigator  | PreScreening       |
      | prescreening_supervisor    | PreScreening       |
      | fraud_investigator         | Fraud              |
      | fraud_supervisor           | Fraud              |