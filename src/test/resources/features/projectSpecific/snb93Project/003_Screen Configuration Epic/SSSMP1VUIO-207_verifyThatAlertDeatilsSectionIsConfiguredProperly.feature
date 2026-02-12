#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-207 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080



@snb_apps_93
@snb_apps_93_1.1.0
@SSSMP1VUIO-207
@snb_apps_93_003

Feature: SSSMP1VUIO-207-Verify that Alert Details section is configured properly

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if Domain is visible with certain Alert Workflow Status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I reset result view on All Alerts Page
    When I am providing and submitting a search criteria in WLM view on All Alerts (optimized):

      | field           | value         |
      | Date From       | 01/05/2009    |
      | Alert ID        | %W%           |
      | Active/Inactive | Active        |
      | Status          | <Status>      |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that I can see any element with the following texts
      | Alert ID              |
      | Organization Unit     |
      | Model Name            |
      | Type/Sub-Type         |
      | Status                |
      | Opened For            |
      | Data Source           |
      | Score                 |
      | Detection Check       |
      | Last Updated On       |
      | Created On            |
      | Closed On             |
      | Assigned By           |
      | Assigned To           |
      | Message ID            |
      | Last Updated By       |
      | Linked Flag           |
      | Customer ID           |
      | Currency Cut-Off Time |
    And I assert that I cannot see any element with the following texts
      | Case key |
      | Case ID  |

    Examples:

# Domains used by SNB
      | users | Status | TypeSubType        |
      | admin | New    | AML                |
      | admin | New    | Payment Operations |
      | admin | New    | Compliance         |
      | admin | New    | SSU    |