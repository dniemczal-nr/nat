#mvn clean verify -Dcucumber.filter.tags="@SNBV8_statusflip" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PsBackground
@SNBV8_workflowactions
@SNBV8_statusflip

Feature: SNBV8 SNB Workflow Actions to move alerts into required status in QA

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"

  @QAWFA_1
  Scenario Outline: Switching Alerts from Status New to Match Requested of domains OPS_SANC_WLM and WLM&GenericView
    When I click on link with text: "<view>"
    And I click element by id: "<suppl>"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    And I enter value: "sys*" to text field: "USER_NAME"
    And I select value: "System Administration Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "System User"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "New" on Alert Details Page
    When I hove over Key Actions button
    And I click button with label: "Request to Match"
    Then I assert that Alert status is "Match Requested" on Alert Details Page

    Examples:
      | view               | domain         | source        | suppl                                     |
      | Watch List Manager | Operations WLM | Real Time     | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Watch List Manager | Operations WLM | Single Lookup | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Generic            | Operations WLM | Real Time     | EIM__AllAlerts_SupplementaryAttributes    |
      | Generic            | Operations WLM | Single Lookup | EIM__AllAlerts_SupplementaryAttributes    |
      | Watch List Manager | Sanctions WLM  | Real Time     | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Watch List Manager | Sanctions WLM  | Single Lookup | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Generic            | Sanctions WLM  | Real Time     | EIM__AllAlerts_SupplementaryAttributes    |
      | Generic            | Sanctions WLM  | Single Lookup | EIM__AllAlerts_SupplementaryAttributes    |
      | Watch List Manager | Operations WLM | Real Time     | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Watch List Manager | Operations WLM | Single Lookup | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Generic            | Operations WLM | Real Time     | EIM__AllAlerts_SupplementaryAttributes    |
      | Generic            | Operations WLM | Single Lookup | EIM__AllAlerts_SupplementaryAttributes    |
      | Watch List Manager | Sanctions WLM  | Real Time     | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Watch List Manager | Sanctions WLM  | Single Lookup | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Generic            | Sanctions WLM  | Real Time     | EIM__AllAlerts_SupplementaryAttributes    |
      | Generic            | Sanctions WLM  | Single Lookup | EIM__AllAlerts_SupplementaryAttributes    |
      | Watch List Manager | Operations WLM | Batch         | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Watch List Manager | Operations WLM | Batch         | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Generic            | Operations WLM | Batch         | EIM__AllAlerts_SupplementaryAttributes    |
      | Generic            | Operations WLM | Batch         | EIM__AllAlerts_SupplementaryAttributes    |
      | Watch List Manager | Operations WLM | Batch         | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Watch List Manager | Operations WLM | Batch         | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Generic            | Operations WLM | Batch         | EIM__AllAlerts_SupplementaryAttributes    |
      | Generic            | Operations WLM | Batch         | EIM__AllAlerts_SupplementaryAttributes    |

  @QAWFA_2
  Scenario Outline: Switching Alerts from Status New to Close Requested of domains OPS_SANC_WLM and WLM&GenericView
    When I click on link with text: "<view>"
    And I click element by id: "<suppl>"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    Then I enter value: "sys*" to text field: "USER_NAME"
    And I select value: "System Administration Group" from dropdown list with name: "GROUP_ID"
    When I click element by id: "Search"
    And I click on link with text: "System User"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "New" on Alert Details Page
    When I hove over Key Actions button
    And I click button with label: "Request to Close"
    And I enter value: "sys*" to text field: "USER_NAME"
    And I select value: "System Administration Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "System User"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Close Requested" on Alert Details Page

    Examples:
      | view               | domain         | source        | suppl                                     |
      | Watch List Manager | Operations WLM | Real Time     | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Watch List Manager | Operations WLM | Single Lookup | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Generic            | Operations WLM | Real Time     | EIM__AllAlerts_SupplementaryAttributes    |
      | Generic            | Operations WLM | Single Lookup | EIM__AllAlerts_SupplementaryAttributes    |
      | Watch List Manager | Operations WLM | Real Time     | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Watch List Manager | Operations WLM | Single Lookup | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Generic            | Operations WLM | Real Time     | EIM__AllAlerts_SupplementaryAttributes    |
      | Generic            | Operations WLM | Single Lookup | EIM__AllAlerts_SupplementaryAttributes    |
      | Watch List Manager | Operations WLM | Real Time     | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Watch List Manager | Operations WLM | Single Lookup | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Generic            | Operations WLM | Real Time     | EIM__AllAlerts_SupplementaryAttributes    |
      | Generic            | Operations WLM | Single Lookup | EIM__AllAlerts_SupplementaryAttributes    |
      | Watch List Manager | Sanctions WLM  | Real Time     | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Watch List Manager | Sanctions WLM  | Single Lookup | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Generic            | Sanctions WLM  | Real Time     | EIM__AllAlerts_SupplementaryAttributes    |
      | Generic            | Sanctions WLM  | Single Lookup | EIM__AllAlerts_SupplementaryAttributes    |
      | Watch List Manager | SSU WLM        | Real Time     | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Watch List Manager | SSU WLM        | Single Lookup | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Generic            | SSU WLM        | Real Time     | EIM__AllAlerts_SupplementaryAttributes    |
      | Generic            | SSU WLM        | Single Lookup | EIM__AllAlerts_SupplementaryAttributes    |
      | Watch List Manager | Operations WLM | Batch         | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Watch List Manager | Operations WLM | Batch         | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Generic            | Operations WLM | Batch         | EIM__AllAlerts_SupplementaryAttributes    |
      | Generic            | Operations WLM | Batch         | EIM__AllAlerts_SupplementaryAttributes    |
      | Watch List Manager | Operations WLM | Batch         | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Watch List Manager | Operations WLM | Batch         | WLM_AlertsSearch_SupplementaryAttr_Static |
      | Generic            | Operations WLM | Batch         | EIM__AllAlerts_SupplementaryAttributes    |
      | Generic            | Operations WLM | Batch         | EIM__AllAlerts_SupplementaryAttributes    |

  @QAWFA_3
  Scenario Outline: Switching Alerts from Status New to Reported of domains OPS_WLM and GenericView
    When I click on link with text: "<view>"
    And I click element by id: "EIM__AllAlerts_SupplementaryAttributes"
    And I select value: "<flag>" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    Then I enter value: "sys*" to text field: "USER_NAME"
    And I select value: "System Administration Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    When I click on link with text: "System User"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "New" on Alert Details Page
    When I hove over Key Actions button
    And I click button with label: "Request to Match"
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    When I hove over Key Actions button
    And I click button with label: "Report"
    And I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I assert that Alert status is "Reported" on Alert Details Page

    Examples:
      | view    | flag   | domain         | source        |
      | Generic | Active | Operations WLM | Real Time     |
      | Generic | Active | Operations WLM | Single Lookup |
      | Generic | Active | Operations WLM | Real Time     |
      | Generic | Active | Operations WLM | Single Lookup |
      | Generic | Active | Operations WLM | Batch         |
      | Generic | Active | Operations WLM | Batch         |

  @QAWFA_4
  Scenario Outline: Switching Alerts from Status New to Reopened of domains Sanction_WLM and WLMView
    When I click on link with text: "<view>"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "<flag>" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<source>" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I enter value: "Sanctions WLM" to filter select field with title: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Assign"
    And I enter value: "sys*" to text field: "USER_NAME"
    And I select value: "System Administration Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "System User"
    And I enter value: "Assign Comment" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "New" on Alert Details Page
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    And I hove over Key Actions button
    And I wait here for: "5" seconds
    And I select key action type: "Request to Match"
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    When I click button with label: "Match"
    And I enter value: "test" to text field with Id: "WLM__ReasonCommentFlags__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    Then I assert that Alert status is "Matched" on Alert Details Page
    When I hove over Key Actions button
    And I click button with label: "Reopen"
    And I click button with label: "Save"
    Then I assert that Alert status is "Reopened" on Alert Details Page

    Examples:
      | view               | flag   | domain         | source        |
      | Watch List Manager | Active | Sanctions WLM  | Real Time     |
      | Watch List Manager | Active | Sanctions WLM  | Single Lookup |
      | Watch List Manager | Active | Sanctions WLM  | Batch         |
      | Watch List Manager | Active | Sanctions WLM  | Batch         |
      | Watch List Manager | Active | Sanctions WLM  | Real Time     |
      | Watch List Manager | Active | Sanctions WLM  | Single Lookup |