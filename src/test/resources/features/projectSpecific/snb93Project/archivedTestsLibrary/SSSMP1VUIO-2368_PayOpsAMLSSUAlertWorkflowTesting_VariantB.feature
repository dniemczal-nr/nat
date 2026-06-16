@SSSMP1VUIO-2368_VARIANT_B

Feature: SSSMP1VUIO-2368-PayOpsAMLSSU Alert Workflow permissions (Variant B - session per DataSource)

    Background:
        Given I open NetReveal Environment

    ################################################################################################
    # DATA PREPARATION (as in the original) - generate alerts for the tests
    ################################################################################################
    Scenario: Sending an MX message using MQ, and checking the WLM response for test data purposes
        When I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-739_Pain001.xml"
        And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_PAYOPS_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_SSU_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_AML_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_AML_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_AML_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_SSU_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_PAYOPS_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"

    Scenario: Sending an MT message using SOAP, and checking the WLM response
        When I send messages via SOAP API from files 15 times and return with "HIT"
            | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml |

    ################################################################################################
    # PAYMENT OPERATIONS - full positive cycle in a SINGLE user session (after batch admin setup)
    ################################################################################################
    Scenario Outline: (PayOps) Variant B - batch admin setup + single user session
   # ==================== ADMIN SESSION: batch-prepare the alert pool ====================
        When I log into NetReveal as "admin"

   # --- Prep 1/6: alert -> Information Requested (for positive No Response) ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value  |
            | Alert ID        | W%     |
            | Active/Inactive | Active |
            | Status          | New    |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "Payment Operations, AML, SSU Query Team Group" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"

   # --- Prep 2/6: alert -> Information Requested (for positive Information Received) ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value  |
            | Alert ID        | W%     |
            | Active/Inactive | Active |
            | Status          | New    |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "Payment Operations, AML, SSU Query Team Group" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"

   # --- Prep 3-6/6: 4 alerts -> Under Investigation (Reject, Release, Request Information, Escalation) ---
   # (repeatable Assign block; in the target implementation it is worth replacing it with a dedicated step
   #  "I prepare <N> alerts in status Under Investigation for DataSource <DataSource>")
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value  |
            | Alert ID        | W%     |
            | Active/Inactive | Active |
            | Status          | New    |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "Payment Operations, AML, SSU Query Team Group" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"

        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value  |
            | Alert ID        | W%     |
            | Active/Inactive | Active |
            | Status          | New    |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "Payment Operations, AML, SSU Query Team Group" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"

        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value  |
            | Alert ID        | W%     |
            | Active/Inactive | Active |
            | Status          | New    |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "Payment Operations, AML, SSU Query Team Group" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"

        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value  |
            | Alert ID        | W%     |
            | Active/Inactive | Active |
            | Status          | New    |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "Payment Operations, AML, SSU Query Team Group" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"

   # release locks before handing the session over to the user
        And I am on Main Menu
        And I open menu item: "Administration->Operations->Lock Manager"
        And I click on checkbox with name: "Select All"
        And I click button with label: "Delete Lock"
        Then I am logging out

   # ==================== USER SESSION: all positive actions, without logging out ====================
        And I log into NetReveal as "payment_operations_aml_ssu_query_user"

   # --- Action 1: No Response from Information Requested ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value                 |
            | Alert ID        | W%                    |
            | Active/Inactive | Active                |
            | Status          | Information Requested |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "<GroupName>" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "No Response"

   # --- Action 2: Information Received from Information Requested ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value                 |
            | Alert ID        | W%                    |
            | Active/Inactive | Active                |
            | Status          | Information Requested |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Information Received"
        And I search and select for "%_%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I assert that Workflow completion success message is visible on Confirmation page
        And I assert that Alert status is "Under Investigation"

   # --- Action 3: Request Reject from Under Investigation ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | W%                  |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Reject"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Reject Requested"

   # --- Action 4: Request Release from Under Investigation ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | W%                  |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Release"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%<Domain>%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Release Requested"

   # --- Action 5: Request Information from Under Investigation ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | W%                  |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"

   # --- Action 6: Request Escalation from Under Investigation ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | W%                  |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Escalation"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Escalation Requested"

        Then I am logging out

        Examples:
            | DataSource | Domain             | GroupName                             |
            | SarieMX    | Payment Operations | Payment Operations Investigator Group |
            | SWIFT      | Payment Operations | Payment Operations Investigator Group |
            | SARIE      | Payment Operations | Payment Operations Investigator Group |
            | MoneyGram  | Payment Operations | Payment Operations Investigator Group |
            | QuickPay   | Payment Operations | Payment Operations Investigator Group |

    ################################################################################################
    # AML / SSU - admin prepares the pool, the user in a SINGLE session performs:
    #   - 2 positive actions (No Response, Information Received - allowed)
    #   - NEGATIVE actions (no permission) in statuses: New, Under Investigation, No Response
    ################################################################################################
    Scenario Outline: (AML/SSU) Variant B - batch admin setup + single user session
   # ==================== ADMIN SESSION ====================
        When I log into NetReveal as "admin"

   # --- Prep A: alert -> Information Requested (user's positive No Response) ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value  |
            | Alert ID        | W%     |
            | Active/Inactive | Active |
            | Status          | New    |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"

   # --- Prep B: alert -> Information Requested (user's positive Information Received) ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value  |
            | Alert ID        | W%     |
            | Active/Inactive | Active |
            | Status          | New    |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"

   # --- Prep C: alert -> Under Investigation (reused: negative checks in Under Investigation status) ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value  |
            | Alert ID        | W%     |
            | Active/Inactive | Active |
            | Status          | New    |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"

   # --- Prep D: alert -> No Response (reused: negative checks in No Response status) ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value  |
            | Alert ID        | W%     |
            | Active/Inactive | Active |
            | Status          | New    |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "<GroupName>" group on the Search EIM User Page
        And I assert that Alert status is "No Response"

   # release locks before handing the session over to the user
        And I am on Main Menu
        And I open menu item: "Administration->Operations->Lock Manager"
        And I click on checkbox with name: "Select All"
        And I click button with label: "Delete Lock"
        Then I am logging out

   # ==================== USER SESSION ====================
        And I log into NetReveal as "payment_operations_aml_ssu_query_user"

   # --- Positive 1: No Response from Information Requested (ALLOWED) ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value                 |
            | Alert ID        | W%                    |
            | Active/Inactive | Active                |
            | Status          | Information Requested |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "<GroupName>" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "No Response"

   # --- Positive 2: Information Received from Information Requested (ALLOWED) ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value                 |
            | Alert ID        | W%                    |
            | Active/Inactive | Active                |
            | Status          | Information Requested |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Information Received"
        And I search and select for "%_%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I assert that Workflow completion success message is visible on Confirmation page
        And I assert that Alert status is "Under Investigation"

   # --- Negative: no permission to Assign (status New) ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value  |
            | Alert ID        | W%     |
            | Active/Inactive | Active |
            | Status          | New    |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |

   # --- Negative checks in Under Investigation status (reusing the alert from Prep C) ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | W%                  |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Escalation"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |

        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | W%                  |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Information"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |

        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | W%                  |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Reject"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |

        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | W%                  |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Release"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |

   # --- Negative: no permission to Mass Assign (status Under Investigation) ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | W%                  |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select first checkbox on Alert Details Page
        And I click button with label: "Assign"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |

   # --- Negative checks in No Response status (reusing the alert from Prep D) ---
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value       |
            | Alert ID        | W%          |
            | Active/Inactive | Active      |
            | Status          | No Response |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Escalation"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |

        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value       |
            | Alert ID        | W%          |
            | Active/Inactive | Active      |
            | Status          | No Response |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Information"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |

        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value       |
            | Alert ID        | W%          |
            | Active/Inactive | Active      |
            | Status          | No Response |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Reject"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |

        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value       |
            | Alert ID        | W%          |
            | Active/Inactive | Active      |
            | Status          | No Response |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Release"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |

        Then I am logging out

        Examples:
            | DataSource | Domain | GroupName              |
            | SarieMX    | AML    | AML Investigator Group |
            | SWIFT      | SSU    | SSU Investigator Group |






















