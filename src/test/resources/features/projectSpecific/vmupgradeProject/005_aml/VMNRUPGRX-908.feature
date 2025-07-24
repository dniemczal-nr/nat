#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-908" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-908
@aml_regression
@full_regression

Feature: [VMNRUPGRX-908] WFA AML SA - Case : Verify "Assign" Mass Action is available for any Active Status

  Background: Check if "Assign" Mass Action is available for any Active Status
    Given I open NetReveal Environment

  Scenario Outline: Check if "Assign" Mass Action is available for Under Investigation Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Status        | Under Investigation       |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Under Investigation                    |
      | To Status   | Under Investigation                    |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_supr   |
      | test_lpe_snrinv |

  Scenario Outline: Check if "Assign" Mass Action is available for Awaiting Information Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Status        | Awaiting Information      |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Awaiting Information                   |
      | To Status   | Awaiting Information                   |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_supr   |
      | test_lpe_snrinv |

  Scenario Outline: Check if "Assign" Mass Action is available for Referred Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Status        | Referred                  |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Referred                               |
      | To Status   | Referred                               |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_supr   |
      | test_lpe_snrinv |

  Scenario Outline: Check if "Assign" Mass Action is available for Disclosure in Progress Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Status        | Disclosure in progress    |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Disclosure in progress                 |
      | To Status   | Disclosure in progress                 |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_supr   |
      | test_lpe_snrinv |

  Scenario Outline: Check if "Assign" Mass Action is available for Disclosure in DAML Declined Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Status        | DAML Declined             |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | DAML Declined                          |
      | To Status   | DAML Declined                          |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_supr   |
      | test_lpe_snrinv |

  Scenario Outline: Check if "Assign" Mass Action is available for Disclosure in DAML Declined Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Status        | Moratorium                |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Moratorium                             |
      | To Status   | Moratorium                             |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_supr   |
      | test_lpe_snrinv |

  Scenario Outline: Check if "Assign" Mass Action is available for Under Investigation Status, AML - DAML Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Type/Sub-Type | AML - DAML          |
      | Status        | Under Investigation |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Under Investigation                    |
      | To Status   | Under Investigation                    |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_supr   |
      | test_lpe_snrinv |

  Scenario Outline: Check if "Assign" Mass Action is available for Under Investigation Status, AML - Legal Order Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Type/Sub-Type | AML - Legal Order   |
      | Status        | Under Investigation |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Under Investigation                    |
      | To Status   | Under Investigation                    |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_supr   |
      | test_lpe_snrinv |

  Scenario Outline: Check if "Assign" Mass Action is available for Under Investigation Status, AML - Manual SAR Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "%C%" to text field with Id: "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Type/Sub-Type | AML - Manual SAR    |
      | Status        | Under Investigation |
    And I click on checkbox with id: "checkedRow4041_listRow0"
    And I extract data from table "VM_EIM_ListCaseSearchResults_2_interactiveListTable" for row XPath "//table[@id='VM_EIM_ListCaseSearchResults_2_interactiveListTable']//tbody//tr[1]" and column class "CASE_IDENTIFIER" and store it
    And I click button with label: "VM_EIM_ListCaseSearchResults_2EIM_MyCases_MassAssign_28"
    And I enter value: "*" to text field with Id: "EIM_searchEIMUser_7__EIM_searchEIMUser_userName_5"
    And I click button with label: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I select value: "Case Officer Absent" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I enter remembered case id into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                    |
      | Assigned To | VM LPE Investigator Test |
    When I select the first available case on All Cases Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6"
    And I enter current date value to text field with id: "EIM_SearchAuditLog__EIM_CaseSearchAuditLog_PerformedBetween__FROM"
    And I click button with label: "Search"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                                  |
      | Action      | Assign (Mass Action)                   |
      | Comment     | Mass assign cases. Users Comments:test |
      | From Status | Under Investigation                    |
      | To Status   | Under Investigation                    |
      | Reason      | Case Officer Absent                    |

    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_supr   |
      | test_lpe_snrinv |