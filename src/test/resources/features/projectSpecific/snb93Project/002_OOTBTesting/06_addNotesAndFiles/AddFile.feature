#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-263 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080


@snb_apps_93
@Permission-OOTB
@snb_apps_93_1.3.0
#Moving to 003 for execution time saving
@snb_apps_93_003


Feature:  OOTB - Notes and Files - Add and delete files

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can Add and Delete a File
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value  |
      | Alert ID        | W%     |
      | Active/Inactive | Active |
      | Status          | New    |
#    And I am searching for alert with ID "W%" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I click element by id: "WLM_AttachedFiles_EimInt_v46tab"
    And I click browse button with id: "WLM_AttachedFiles_EimInt_v46__WLM_AttachedFile_Url-file-input" and upload file: "testFiles/templates/addFileTest.txt"
    And I enter value: "Test Comment For Adding File" to text field with Id: "WLM_AttachedFiles_EimInt_v46__WLM_AttachedFile_Comment"
    And I click save on Alert Details Page
    And I assert that I can see any element with text "Test Comment For Adding File"
    And I delete first attached document using trash icon on Alert Details Page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I wait here for: "5" seconds
    And I assert that I cannot see any element with the following texts
      | Test Comment For Adding File |
    Then I am logging out

    Examples:
      | user                        | Domain              |
      | aml_investigator            | AML                 |
      | aml_supervisor              | AML                 |
      | payment_ops_investigator    | Payment Operations  |
      | payment_ops_supervisor      | Payment Operations  |
      | compliance_investigator     | Compliance          |
      | compliance_supervisor       | Compliance          |
      | ssu_investigator            | SSU                 |
      | ssu_supervisor              | SSU                 |
#      | legal_supervisor            | Legal               | - disabled for next sprint
      | outgoing_coll_investigator  | Outgoing Coll       |
      | outgoing_coll_supervisor    | Outgoing Coll       |
      | inward_lg_investigator      | Inward LG           |
      | inward_lg_supervisor        | Inward LG           |
      | incoming_coll_investigator  | Incoming Coll       |
      | incoming_coll_supervisor    | Incoming Coll       |
      | import_lc_investigator      | Import LC           |
      | outward_lg_investigator     | Outward LG          |
      | outward_lg_supervisor       | Outward LG          |
      | import_lc_supervisor        | Import LC           |
      | export_lc_investigator      | Export LC           |
      | export_lc_supervisor        | Export LC           |