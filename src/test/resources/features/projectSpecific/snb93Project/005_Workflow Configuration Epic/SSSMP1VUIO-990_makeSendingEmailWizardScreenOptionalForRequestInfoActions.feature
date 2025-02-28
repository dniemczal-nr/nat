#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-924 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-990
@snb_apps_93_1.3.0

Feature: SSSMP1VUIO-990-Make sending email wizard screen as optional in all Request Information actions

  Background:
    Given I open NetReveal Environment

  Scenario Outline:  Test Customized Wizard Screen for all Request Information actions
    When I log into NetReveal as "<users>"
    #Request Information from Under Investigation - Email sent
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                  | value               |
      | Date From              | 01/05/2009          |
      | Active/Inactive        | Active              |
      | Status                 | Under Investigation |
      | Information Requested? | No                  |
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I select key action type: "Request Information"
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | Yes   | SEND_EMAIL_FLAG     |
      | No    | SEND_EMAIL_FLAG     |
    And I select value: "Yes" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that Alert is assigned to user "System User" on Alert Details Page
    #Check audit log
    When I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    Then I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
    #Email
    And I click element by id: "WLM_AddEmail_EimInttab"
    And I assert that I can see the element in email preview "From: System UserTo:"
    #Request Information from Under Investigation - No Email sent
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                  | value               |
      | Date From              | 01/05/2009          |
      | Active/Inactive        | Active              |
      | Status                 | Under Investigation |
      | Information Requested? | No                  |
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I select key action type: "Request Information"
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | Yes   | SEND_EMAIL_FLAG     |
      | No    | SEND_EMAIL_FLAG     |
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that Alert is assigned to user "System User" on Alert Details Page
    #Check audit log
    When I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    Then I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
    #Email
    And I click element by id: "WLM_AddEmail_EimInttab"
    And I assert that I can see any element with text "no rows found"
    #Request Information from No Response
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                  | value               |
      | Date From              | 01/05/2009          |
      | Active/Inactive        | Active              |
      | Status                 | No Response         |
      | Information Requested? | No                  |
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I select key action type: "Request Information"
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | Yes   | SEND_EMAIL_FLAG     |
      | No    | SEND_EMAIL_FLAG     |
    And I select value: "Yes" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that Alert is assigned to user "System User" on Alert Details Page
    #Check audit log
    When I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    Then I assert that following from status: "No Response" is present on Alert Audit Log page
    Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
    #Email
    And I click element by id: "WLM_AddEmail_EimInttab"
    And I assert that I can see the element in email preview "From: System UserTo:"
    #Request Information from No Response - No Email sent
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                  | value               |
      | Date From              | 01/05/2009          |
      | Active/Inactive        | Active              |
      | Status                 | No Response         |
      | Information Requested? | No                  |
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I select key action type: "Request Information"
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | Yes   | SEND_EMAIL_FLAG     |
      | No    | SEND_EMAIL_FLAG     |
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that Alert is assigned to user "System User" on Alert Details Page
    #Check audit log
    When I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    Then I assert that following from status: "No Response" is present on Alert Audit Log page
    Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
    #Email
    And I click element by id: "WLM_AddEmail_EimInttab"
    And I assert that I can see any element with text "no rows found"
    #Compliance Request Information from Compliance Confirmation - Email sent
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                  | value                   |
      | Date From              | 01/05/2009              |
      | Active/Inactive        | Active                  |
      | Status                 | Compliance Confirmation |
      | Information Requested? | No                      |
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I select key action type: "Compliance Request Information"
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | Yes   | SEND_EMAIL_FLAG     |
      | No    | SEND_EMAIL_FLAG     |
    And I select value: "Yes" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter test file: "testFiles/templates/test2000.txt" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that Alert is assigned to user "System User" on Alert Details Page
    #Check audit log
    When I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Compliance Request Information" is present on Alert Audit Log page
    Then I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
    #Email
    And I click element by id: "WLM_AddEmail_EimInttab"
    And I assert that I can see the element in email preview "From: System UserTo:"
    #Request Information from Compliance Confirmation - No Email sent
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                  | value                   |
      | Date From              | 01/05/2009              |
      | Active/Inactive        | Active                  |
      | Status                 | Compliance Confirmation |
      | Information Requested? | No                      |
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I select key action type: "Compliance Request Information"
    And I see following values in dropdown field
      | VALUE | DROPDOWN FIELD NAME |
      | Yes   | SEND_EMAIL_FLAG     |
      | No    | SEND_EMAIL_FLAG     |
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that Alert is assigned to user "System User" on Alert Details Page
    #Check audit log
    When I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Compliance Request Information" is present on Alert Audit Log page
    Then I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
    #Email
    And I click element by id: "WLM_AddEmail_EimInttab"
    And I assert that I can see the element in email preview "no rows found"

    Examples:
      | users |
      | admin |

