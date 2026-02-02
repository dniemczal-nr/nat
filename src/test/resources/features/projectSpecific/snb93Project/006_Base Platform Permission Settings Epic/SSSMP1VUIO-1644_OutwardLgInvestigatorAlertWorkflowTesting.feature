#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1644 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-1644
@snb_apps_93_2.02.0
@snb_apps_93_006


Feature: SSSMP1VUIO-1644-Outward LG Investigator Alert Workflow permissions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if Outward LG Investigator can perform Request Release and Request Reject from Under Investigation and No Response.
    When I log into NetReveal as "<users>"
    #Request Reject from Under Investigation
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | <GroupName>                           | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%<Domain>%" user in "Outward LG Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    And I hove over Key Actions button
    And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
    And I assert that Key Action "Reject" is not present on Alert Details Page
    And I assert that Key Action "Investigation Required" is not present on Alert Details Page
    #Request Reject from No Response
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | <GroupName>                           | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME              |
      | Query Team Group              | GROUP_ID                         |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I wait here for: "5" seconds
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    And I hove over Key Actions button
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%<Domain>%" user in "Outward LG Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Reject Requested"
    And I hove over Key Actions button
    And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
    And I assert that Key Action "Reject" is not present on Alert Details Page
    And I assert that Key Action "Investigation Required" is not present on Alert Details Page
    #Request Release from Under Investigation
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | <GroupName>                           | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I wait here for: "5" seconds
    And I select key action type: "Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%<Domain>%" user in "Outward LG Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Release Requested"
    And I hove over Key Actions button
    And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
    And I assert that Key Action "Release" is not present on Alert Details Page
    And I assert that Key Action "Investigation Required" is not present on Alert Details Page
    #Request Release from No Response
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | <GroupName>                           | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME              |
      | Query Team Group              | GROUP_ID                         |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I wait here for: "5" seconds
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    And I hove over Key Actions button
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
    And I select key action type: "Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%<Domain>%" user in "Outward LG Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Release Requested"
    And I hove over Key Actions button
    And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
    And I assert that Key Action "Release" is not present on Alert Details Page
    And I assert that Key Action "Investigation Required" is not present on Alert Details Page

    Examples:
      | alerts | users                      | GroupName                             | Domain             | DataSource  |
      | W%     | outward_lg_investigator    | Outward LG Investigator Group         | Outward LG         | BankTrade   |
    #  | W%     | payment_ops_investigator   | Payment Operations Investigator Group | Payment Operations | SarieMX     |
    #  | W%     | payment_ops_investigator   | Payment Operations Investigator Group | Payment Operations | SWIFT       |
    #  | W%     | payment_ops_investigator   | Payment Operations Investigator Group | Payment Operations | SARIE       |
    #  | W%     | payment_ops_investigator   | Payment Operations Investigator Group | Payment Operations | MoneyGram   |
    #  | W%     | payment_ops_investigator   | Payment Operations Investigator Group | Payment Operations | QuickPay    |
  Scenario Outline: Verify if Outward LG Investigator can perform Request Information from Under Investigation and No Response, and No response from Information Received.
    When I log into NetReveal as "<users>"
    #Request Information from Under Investigation
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | <GroupName>                           | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME              |
      | Query Team Group              | GROUP_ID                         |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I wait here for: "5" seconds
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    And I hove over Key Actions button
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
    #No Response from Information Requested
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
    #Request Information from No Response
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | <GroupName>                           | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME              |
      | Query Team Group              | GROUP_ID                         |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I wait here for: "5" seconds
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    And I hove over Key Actions button
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME              |
      | Query Team Group              | GROUP_ID                         |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I wait here for: "5" seconds
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    And I hove over Key Actions button
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page

    Examples:
      | alerts | users                      |  Domain             | GroupName                             | DataSource  |
      | W%     | outward_lg_investigator    | Outward LG          | Outward LG Investigator Group         | BankTrade   |
    #  | W%     | payment_ops_investigator   |  Payment Operations | Payment Operations Investigator Group | SarieMX     |
    #  | W%     | payment_ops_investigator   |  Payment Operations | Payment Operations Investigator Group | SWIFT       |
    #  | W%     | payment_ops_investigator   |  Payment Operations | Payment Operations Investigator Group | SARIE       |
    #  | W%     | payment_ops_investigator   |  Payment Operations | Payment Operations Investigator Group | MoneyGram   |
    #  | W%     | payment_ops_investigator   |  Payment Operations | Payment Operations Investigator Group | QuickPay    |


  Scenario Outline: Verify if Outward LG Investigator can perform Request Escalation from Under Investigation and No Response.
    When I log into NetReveal as "<users>"
    #Request Escalation from Under Investigation
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | <GroupName>                           | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%<Domain>%" user in "Outward LG Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Escalation Requested"
    And I hove over Key Actions button
    And I assert that Key Action "Escalate to Compliance" is not present on Alert Details Page
    And I assert that Key Action "Investigation Required" is not present on Alert Details Page
    #Request Escalation from No Response
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Alert ID        | <alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | <GroupName>                           | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME              |
      | Query Team Group              | GROUP_ID                         |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I wait here for: "5" seconds
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    And I hove over Key Actions button
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%<Domain>%" user in "Outward LG Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
    And I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%<Domain>%" user in "Outward LG Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Escalation Requested"
    And I hove over Key Actions button
    And I assert that Key Action "Escalate to Compliance" is not present on Alert Details Page
    And I assert that Key Action "Investigation Required" is not present on Alert Details Page


    Examples:
      | alerts | users                      |  Domain             | GroupName                             | DataSource  |
      | W%     | outward_lg_investigator    | Outward LG          | Outward LG Investigator Group         | BankTrade   |
    #  | W%     | payment_ops_investigator   |  Payment Operations | Payment Operations Investigator Group | SarieMX     |
    #  | W%     | payment_ops_investigator   |  Payment Operations | Payment Operations Investigator Group | SWIFT       |
    #  | W%     | payment_ops_investigator   |  Payment Operations | Payment Operations Investigator Group | SARIE       |
    #  | W%     | payment_ops_investigator   |  Payment Operations | Payment Operations Investigator Group | MoneyGram   |
    #  | W%     | payment_ops_investigator   |  Payment Operations | Payment Operations Investigator Group | QuickPay    |