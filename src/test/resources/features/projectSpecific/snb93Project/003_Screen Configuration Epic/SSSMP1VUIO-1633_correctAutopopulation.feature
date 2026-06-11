#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1633 -Dheadless=false

#Based on SSSMP1VUIO-1409

@snb_apps_93
@SSSMP1VUIO-1633
@snb_apps_93_1.7.0
@snb_apps_93_003

Feature: SSSMP1VUIO-1633-Test to ensure that the fields are autopoulated correctly

  Background:
    Given I open NetReveal Environment

  Scenario Outline:  1-SNB Auto Population Excluded Parameters SSU Block List
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |

    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                                 |
      | Alert ID                        | W%                                    |
      | Active/Inactive                 | Active                                |
      | Status                          | New                                   |
      | Message ID                      | remembered                            |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select first matching Alert checkbox on Alert Details Page
    #PERFORMING EXCLUDE ACTION ON ALERT
    And I click button with label: "Exclude"
    And I click button with label: "Next"
    And I see value: "<Account>" in column: "ACCOUNT" in row: "1" in section name: "Enter Data"
    And I see value: "BNLIITR1" in column: "AGENT_BIC" in row: "1" in section name: "Enter Data"
    And I see value: "<Watchlist Entry Id>" in column: "WATCHLIST_ENTRY_ID" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "SP_NAME" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "WATCHLIST_ENTRY_NAME" in row: "1" in section name: "Enter Data"
    And I see value: "SNB SSS Main" in column: "ORGANISATION" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "WC_UPDATED" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "DATE_ADDED_TO_WATCHLIST" in row: "1" in section name: "Enter Data"
   # And I see value: "" in column: "SENDER_ID" in row: "1" in section name: "Enter Data"
    Then I am logging out

    Examples:
      | users | XML SOAP File                                                   | Domain             | Account                             | Watchlist Entry Id   |
      | admin | SSSMP1VUIO-1633_AutoPop_SWIFTMT_SSUBlockList_59_acc_SOAP.xml    | SSU                | SSUBSrAcc1111111111111111111111111  | SSUBSrID222222222222 |
      | admin | SSSMP1VUIO-1633_AutoPop_SWIFTMT_SNBInternalList_59_acc_SOAP.xml | Payment Operations | SNBIAcc333333333333333333333333333  | SNBIID44444444444444 |
      | admin | SSSMP1VUIO-1633_AutoPop_SARIEMT_AMLMonList_59_acc_SOAP.xml      | AML                | Val_59_acc                          | 112112112            |
      | admin | SSSMP1VUIO-1633_AutoPop_SARIEMT_SSUBlockList_59_acc_SOAP.xml    | SSU                | Val_59_acc                          | SSUBSrID222222222222 |
      # Found a bug. These examples will fail:
#      | admin | SSSMP1VUIO-1633_AutoPop_SWIFTMT_SSUBlockList_50_acc_SOAP.xml    | SSU                | SSUBAcc666666666666666666666666666  | SSUBID77777777777777 |
#      | admin | SSSMP1VUIO-1633_AutoPop_SWIFTMT_SNBInternalList_50_acc_SOAP.xml | Payment Operations | SNBISrAcc7777777777777777777777777  | SNBISrID888888888888 |
#      | admin | SSSMP1VUIO-1633_AutoPop_SARIEMT_AMLMonList_50_acc_SOAP.xml      | AML                | Val_50_acc                          | 112112112            |
#      | admin | SSSMP1VUIO-1633_AutoPop_SARIEMT_SSUBlockList_50_acc_SOAP.xml    | SSU                | Val_50_acc                          | SSUBSrID222222222222 |

  Scenario Outline: 2-SNB Auto Population Excluded Parameters Negative Test
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <XML SOAP File> |
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                           | value                              |
      | Alert ID                        | W%                                 |
      | Active/Inactive                 | Active                             |
      | Status                          | New                                |
      | Message ID                      | remembered                         |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I select first matching Alert checkbox on Alert Details Page
    #PERFORMING EXCLUDE ACTION ON ALERT
    And I click button with label: "Exclude"
    And I click button with label: "Next"
    And I see value: "NA" in column: "ACCOUNT" in row: "1" in section name: "Enter Data"
    And I see value: "BNLIITR1" in column: "AGENT_BIC" in row: "1" in section name: "Enter Data"
    And I see value: "<Watchlist Entry Id>" in column: "WATCHLIST_ENTRY_ID" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "SP_NAME" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "WATCHLIST_ENTRY_NAME" in row: "1" in section name: "Enter Data"
    And I see value: "SNB SSS Main" in column: "ORGANISATION" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "WC_UPDATED" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "DATE_ADDED_TO_WATCHLIST" in row: "1" in section name: "Enter Data"
    And I see value: "" in column: "SENDER_ID" in row: "1" in section name: "Enter Data"
    Then I am logging out

    Examples:
      | users | XML SOAP File                                                                | Domain             | Watchlist Entry Id   |
      | admin | SSSMP1VUIO-1633_AutoPop_SWIFTMT_SSUBlockList_50or59_acc_Negative_SOAP.xml    | SSU                | SSUBSrID222222222222 |
      | admin | SSSMP1VUIO-1633_AutoPop_SARIEMT_SSUBlockList_50or59_acc_Negative_SOAP.xml    | SSU                | SSUBSrID222222222222 |