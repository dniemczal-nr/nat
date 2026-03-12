#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-103 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-103
@snb_apps_93_1.6.0
@snb_apps_93_003
@myalertsanity

Feature: SSSMP1VUIO-103-Test functionality of Follow-up flag field.

    Background:
        Given I open NetReveal Environment

    Scenario Outline: Check if the Follow-up flag is working and is reset when Request Information from No Response status is performed
        When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
            | <XML SOAP File> |
        Then I log into NetReveal as "admin"
        When I am on Main Menu
        And I open menu item: "Group Work->Query Team Alert Search"
        And I am providing and submitting a search criteria on Query Team Alerts:
            | field     | value      |
            | Date From | 01/05/2009 |
        And I search for the remembered transaction ID in the Message Id field on Query Team Alerts Page
#    And I filter results by "Status" column with "New" value
        And I open first Alert on Query Team Alerts Page
        And I wait for end of the processing
    #Execute Assign action
        And I select key action type: "Assign"
        And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
    #Execute Request Information action
        And I select key action type: "Request Information"
        And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Information Requested"
    #Change the Follow-up Flag value to "Y"
        And I click element by id: "popup_null__SNB_WLM_AlertDetails_FollowUpFlag__SNB_WLM_FollowUp_Popup"
        And I select value: "Yes" from dropdown list name: "SNB_FOLLOW_UP_FLAG" in the popup with id: "SNB_WLM_FollowUp_Popup"
        And I input text: "Inf_Req_FollowUp_Y" into comment field with id: "SNB_WLM_FollowUp_Popup__SNB_WLM_FollowUp_Comment" in popup with id: "SNB_WLM_FollowUp_Popup"
        And I click element by id: "SNB_WLM_FollowUp_PopupSNB_WLM_FollowUp_Popup_Save0"
        And I go to audit log on WLM alert
        Then I assert that following action: "Set Follow-up Flag" is present on Alert Audit Log page
        Then I assert that following reason: "Require follow-up with the customer" is present on Alert Audit Log page
        Then I assert that following comment: "Inf_Req_FollowUp_Y" is present on Alert Audit Log page
        Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
        Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
        And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute No Response action to have access to the Request Information action again
        And I click button with label: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I assert that Alert status is "No Response"
        And I see value: "Yes" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_FollowUpFlag "
    #Execute Request Information action again to see if the flag will reset
        And I select key action type: "Request Information"
        And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Information Requested"
        And I see value: "No" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_FollowUpFlag "
        Then I assert that following action: "Request Information" is present on Alert Audit Log page
        Then I assert that following reason: "Follow-up flag auto reset" is present on Alert Audit Log page
        Then I assert that following comment: "Follow-up flag auto reset" is present on Alert Audit Log page
        Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
        Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
        And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
        Then I am logging out

        Examples:
            | XML SOAP File                     |
            | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml |

    Scenario Outline: Check if the Follow-up flag is working and is reset when Request Information from Under Investigation status is performed
        When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
            | <XML SOAP File> |
        Then I log into NetReveal as "admin"
        When I am on Main Menu
        And I open menu item: "Group Work->Query Team Alert Search"
        And I am providing and submitting a search criteria on Query Team Alerts:
            | field     | value      |
            | Date From | 01/05/2009 |
        And I search for the remembered transaction ID in the Message Id field on Query Team Alerts Page
#    And I filter results by "Status" column with "New" value
        And I open first Alert on Query Team Alerts Page
        And I wait for end of the processing
    #Execute Assign action
        And I select key action type: "Assign"
        And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
    #Execute Request Information action
        And I select key action type: "Request Information"
        And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Information Requested"
    #Change the Follow-up Flag value to "Y"
        And I click element by id: "popup_null__SNB_WLM_AlertDetails_FollowUpFlag__SNB_WLM_FollowUp_Popup"
        And I select value: "Yes" from dropdown list name: "SNB_FOLLOW_UP_FLAG" in the popup with id: "SNB_WLM_FollowUp_Popup"
        And I input text: "Inf_Req_FollowUp_Y" into comment field with id: "SNB_WLM_FollowUp_Popup__SNB_WLM_FollowUp_Comment" in popup with id: "SNB_WLM_FollowUp_Popup"
        And I click element by id: "SNB_WLM_FollowUp_PopupSNB_WLM_FollowUp_Popup_Save0"
        And I go to audit log on WLM alert
        Then I assert that following action: "Set Follow-up Flag" is present on Alert Audit Log page
        Then I assert that following reason: "Require follow-up with the customer" is present on Alert Audit Log page
        Then I assert that following comment: "Inf_Req_FollowUp_Y" is present on Alert Audit Log page
        Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
        Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
        And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute Information Received action to have access to the Request Information action again
        And I click button with label: "Information Received"
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I assert that Alert status is "Under Investigation"
        And I see value: "Yes" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_FollowUpFlag "
    #Execute Request Information action again to see if the flag will reset
        And I select key action type: "Request Information"
        And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Information Requested"
        And I see value: "No" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_FollowUpFlag "
        Then I assert that following action: "Request Information" is present on Alert Audit Log page
        Then I assert that following reason: "Follow-up flag auto reset" is present on Alert Audit Log page
        Then I assert that following comment: "Follow-up flag auto reset" is present on Alert Audit Log page
        Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
        Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
        And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
        Then I am logging out

        Examples:
            | XML SOAP File                     |
            | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml |

    Scenario Outline: Check if the Follow-up flag is working and is reset when Request Information from Compliance Confirmation status is performed
        When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
            | <XML SOAP File> |
        Then I log into NetReveal as "admin"
        When I am on Main Menu
        And I open menu item: "Group Work->Query Team Alert Search"
        And I am providing and submitting a search criteria on Query Team Alerts:
            | field     | value      |
            | Date From | 01/05/2009 |
        And I search for the remembered transaction ID in the Message Id field on Query Team Alerts Page
#    And I filter results by "Status" column with "New" value
        And I open first Alert on Query Team Alerts Page
        And I wait for end of the processing
    #Execute Assign action
        And I select key action type: "Assign"
        And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
    #Execute Request Escalation action
        And I select key action type: "Request Escalation"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        And I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Escalation Requested"
    #Execute Escalate to Compliance action
        And I select key action type: "Escalate to Compliance"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
        And I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Compliance Confirmation"
   #Execute Compliance Request Information action
        And I select key action type: "Compliance Request Information"
        And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Information Requested"
    #Change the Follow-up Flag value to "Y"
        And I click element by id: "popup_null__SNB_WLM_AlertDetails_FollowUpFlag__SNB_WLM_FollowUp_Popup"
        And I select value: "Yes" from dropdown list name: "SNB_FOLLOW_UP_FLAG" in the popup with id: "SNB_WLM_FollowUp_Popup"
        And I input text: "Inf_Req_FollowUp_Y" into comment field with id: "SNB_WLM_FollowUp_Popup__SNB_WLM_FollowUp_Comment" in popup with id: "SNB_WLM_FollowUp_Popup"
        And I click element by id: "SNB_WLM_FollowUp_PopupSNB_WLM_FollowUp_Popup_Save0"
    #And I click on tab with label: "Audit Log"
        And I go to audit log on WLM alert
        Then I assert that following action: "Set Follow-up Flag" is present on Alert Audit Log page
        Then I assert that following reason: "Require follow-up with the customer" is present on Alert Audit Log page
        Then I assert that following comment: "Inf_Req_FollowUp_Y" is present on Alert Audit Log page
        Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
        Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
        And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute Compliance Information Received action to have access to the Compliance Request Information action again
        And I click button with label: "Compliance Information Received"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
        And I assert that Alert status is "Compliance Confirmation"
        And I see value: "Yes" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_FollowUpFlag "
    #Execute Compliance Request Information action again to see if the flag will reset
        And I select key action type: "Compliance Request Information"
        And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Information Requested"
        And I see value: "No" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_FollowUpFlag "
        Then I assert that following action: "Compliance Request Information" is present on Alert Audit Log page
        Then I assert that following reason: "Follow-up flag auto reset" is present on Alert Audit Log page
        Then I assert that following comment: "Follow-up flag auto reset" is present on Alert Audit Log page
        Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
        Then I assert that following to status: "Information Requested" is present on Alert Audit Log page
        And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Change the Follow-up Flag value back to "Y" so it can be reused in the next Scenario
        And I click element by id: "popup_null__SNB_WLM_AlertDetails_FollowUpFlag__SNB_WLM_FollowUp_Popup"
        And I select value: "Yes" from dropdown list name: "SNB_FOLLOW_UP_FLAG" in the popup with id: "SNB_WLM_FollowUp_Popup"
        And I input text: "Inf_Req_FollowUp_Y" into comment field with id: "SNB_WLM_FollowUp_Popup__SNB_WLM_FollowUp_Comment" in popup with id: "SNB_WLM_FollowUp_Popup"
        And I click element by id: "SNB_WLM_FollowUp_PopupSNB_WLM_FollowUp_Popup_Save0"
        Then I am logging out

        Examples:
            | XML SOAP File                     |
            | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml |

    Scenario: Check the availability of a Follow-up flag on different screens
  #Verify My Active Alerts screen
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "My Work->My Alerts->My Active Alerts"
        And I am providing and submitting a search criteria on My Alerts:
            | field       | value              |
            | Date From   | 01/05/2009         |
            | Alert ID    | %W%                |
            | Data Source | GenericTransaction |
#And I click element by id: "SNB_WLM_SNBSearchAttributes_Static"
        And I see value: "Follow-up" in field: "pairLeft captionspan_SNB_WLM_FollowUp"
  #Verify All Alerts screen
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field     | value      |
            | Date From | 01/05/2009 |
            | Follow-up | Yes        |
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait here for: "5" seconds
  #Verify Alert Details screen
        And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
        And I assert that I can see any element with text "Follow-up?"
  #Verify Query Team Alert Search screen
        And I am on Main Menu
        And I open menu item: "Group Work->Query Team Alert Search"
        And I am providing and submitting a search criteria on Query Team Alerts:
            | field     | value      |
            | Date From | 01/05/2009 |
            | Follow-up | Yes        |
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait here for: "5" seconds
   #Verify Query Team Alert Details screen
        And I assert that I can see any element with text "Follow-up?"
        And I click element by id: "popup_null__SNB_WLM_AlertDetails_FollowUpFlag__SNB_WLM_FollowUp_Popup"
        And I assert that I can see any element with the following texts
            | Follow-up |
            | Comment   |
        And I see following values in dropdown field
            | VALUE | DROPDOWN FIELD NAME |
            | Yes   | SNB_FOLLOW_UP_FLAG  |
            | No    | SNB_FOLLOW_UP_FLAG  |
        And I click CLOSE button
        Then I am logging out
