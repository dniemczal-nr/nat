#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-55 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-55
@snb_apps_93_1.1.0
@snb_apps_93_005

Feature: SSSMP1VUIO-55-Verify that the domain is in place and corresponds to the type and subtype

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if Domain is visible with certain Alert Workflow Status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value         |
      | Date From       | 01/05/2009    |
      | Active/Inactive | Active        |
      | Status          | <Status>      |
      | Type/Sub-Type   | <TypeSubType> |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    And I wait for end of the processing
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I wait for end of the processing
    And I select key action type: "<Action>"
    And I search and select for "%_%" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that "Workflow action completed" label is present on All Alerts Page
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I see text: "<TypeSubType>" in : "DOMAIN_CODE"
    Then I go to audit log on WLM alert
    And I assert that following domain: "<TypeSubType>" is present on Alert Audit Log page

    Examples:


      | users | Status | TypeSubType        | Action | Group                                 |
      | admin | New    | AML                | Assign | AML Investigator Group                |
      | admin | New    | SSU                | Assign | SSU Investigator Group                |
      | admin | New    | Payment Operations | Assign | Payment Operations Investigator Group |
      | admin | New    | Compliance         | Assign | Compliance Investigator Group         |