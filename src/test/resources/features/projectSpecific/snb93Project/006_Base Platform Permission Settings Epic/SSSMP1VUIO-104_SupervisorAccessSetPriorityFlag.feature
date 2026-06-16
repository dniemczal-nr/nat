#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-104Access -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-104Access
@snb_apps_93_2.03.0
@snb_apps_93_006

Feature: SSSMP1VUIO-104-Test Supervisors Permission For Priority Flag. Negative Test For Investigators.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test Supervisors Access to Set Priority Flag
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "<type>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click button with label: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I click popup field by id: "popup_null__SNB_WLM_AlertDetails_PriorityFlag__SNB_WLM_Priority_Popup"
    And I select value: "Yes" from dropdown list name: "SNB_PRIORITY_FLAG" in the popup with id: "SNB_WLM_Priority_Popup"
    And I input text: "Autotest comment" into comment field with id: "SNB_WLM_Priority_Popup__SNB_WLM_Priority_Comment" in popup with id: "SNB_WLM_Priority_Popup"
    And I click element by id: "SNB_WLM_Priority_PopupSNB_WLM_Priority_Popup_Save0"
    #Check audit log
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Set Priority Flag" is present on Alert Audit Log page
    Then I assert that following reason: "This alert will be treated as high-priority" is present on Alert Audit Log page
    Then I assert that following comment: "Autotest comment" is present on Alert Audit Log page
    Then I assert that following from status: "New" is present on Alert Audit Log page
    Then I assert that following to status: "New" is present on Alert Audit Log page
    And I assert that following domain: "<domain>" is present on Alert Audit Log page
    Then I am logging out


    Examples:
      | users                   | domain             | type               |
      | aml_supervisor          | SNB AML            | AML                |
      | ssu_supervisor          | SSU                | SSU                |
      | payment_ops_supervisor  | Payment Operations | Payment Operations |
      | compliance_supervisor   | Compliance         | Compliance         |
      | prescreening_supervisor | PreScreening       | PreScreening       |
      | fraud_supervisor        | Fraud              | Fraud              |


  Scenario Outline: Negative Test Investigators Access.
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Active/Inactive | Active     |
      | Status          | New        |
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I click button with label: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I click popup field by id: "popup_null__SNB_WLM_AlertDetails_PriorityFlag__SNB_WLM_Priority_Popup"
    And I wait for end of the processing
    And I assert that button with name: "Save" is greyed out
    And I click CLOSE button
    Then I am logging out

    Examples:
      | users                     |
      | aml_investigator          |
      | ssu_investigator          |
      | payment_ops_investigator  |
      | compliance_investigator   |
      | prescreening_investigator |
      | fraud_investigator        |
      | legal_investigator        |
    