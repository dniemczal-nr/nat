#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_EIM @Visa_WFA_SINGLE @Visa_EIM @Visa_EIM_Case_Single_Action @Visa_Workflow
Feature: Verify single action workflow for EIM case

  Background:
    Given I open NetReveal Environment

  @Outline_EimCaseSingleAssign
  Scenario Outline: <Jira Id> Assign case from All Cases using wildcard user search
    When I log into NetReveal as "<user>"
    And I create a manual case for RTM and remember it for further steps if "<isCaseCreationReqd>"
      | field             | value                         |
      | Case Name Prefix  | ManualCase                    |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <orgUnit>                     |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value     |
      | Date From         | Today     |
      | Organization Unit | <orgUnit> |
    And I open remembered manually created Case from All Cases Page
    And I click key action type: "Assign" on Case Details Page
    Then I assert that the title of the page contains: "Search EIM User"
    When I search by wildcard "<userWildcard>" and select any matching user on Search EIM User Page
    And I continue action choosing reason "<reason>" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I verify Assigned To field is populated with remembered selected user on Case Details Page

    Examples:
      | Jira Id    | user               | typeSubType                    | orgUnit | userWildcard      | reason              | risk | isCaseCreationReqd |
      | VSAML-4760 | test_b2bc_aml_m_01 | AML - Suspicious Activity B2BC | B2BC    | B2BC AML Analyst* | Case Officer Absent | High | true               |

  @Outline_EimCaseSingleAddDocument
  Scenario Outline: <Jira Id> Add document on case and verify latest case audit log entry
    When I log into NetReveal as "<user>"
    And I create a manual case for RTM and remember it for further steps if "<isCaseCreationReqd>"
      | field             | value                         |
      | Case Name Prefix  | ManualCase                    |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <orgUnit>                     |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value     |
      | Date From         | Today     |
      | Organization Unit | <orgUnit> |
    And I open remembered manually created Case from All Cases Page
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Attached Files" Tab in Content Tab on Case Details Page
    And I attach document on Case Details Page
    Then I assert that remembered document is present on Case Details Page
    When I click on Audit button on Case Details Page
    And I sort the case audit log by date in descending order
    Then I verify latest case audit log entry for document upload has values:
      | field        | value              |
      | Date         | Latest Timestamp   |
      | Action       | <action>           |
      | Comment      | <comment>          |
      | Performed By | <loggedInUserName> |

    Examples:
      | Jira Id    | user               | risk | orgUnit | action       | comment      | loggedInUserName         | isCaseCreationReqd | typeSubType                    |
      | VSAML-4761 | test_b2bc_aml_a_01 | High | B2BC    | Add Document | add document | B2BC AML Analyst 01 Test | true               | AML - Suspicious Activity B2BC |

  @Outline_EimCaseSingleRemoveDocument
  Scenario Outline: <Jira Id> Remove document on case and verify latest case audit log entry
    When I log into NetReveal as "<user>"
    And I create a manual case for RTM and remember it for further steps if "<isCaseCreationReqd>"
      | field             | value                         |
      | Case Name Prefix  | ManualCase                    |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <orgUnit>                     |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value     |
      | Date From         | Today     |
      | Organization Unit | <orgUnit> |
    And I open remembered manually created Case from All Cases Page
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Attached Files" Tab in Content Tab on Case Details Page
    And I attach document if there is no documents attached on Case Details Page
    And I delete first attached document using trash icon on Case Details Page
    Then I assert that remembered document is deleted on Case Details Page
    When I click on Audit button on Case Details Page
    And I sort the case audit log by date in descending order
    Then I verify latest case audit log entry for document removal has values:
      | field        | value              |
      | Date         | Latest Timestamp   |
      | Action       | <action>           |
      | Comment      | <commentPrefix>    |
      | Performed By | <loggedInUserName> |

    Examples:
      | Jira Id    | user               | orgUnit | action          | commentPrefix              | loggedInUserName         | typeSubType                    | risk | isCaseCreationReqd |
      | VSAML-4762 | test_b2bc_aml_m_01 | B2BC    | Remove document | Removed Document from Case | B2BC AML Manager 01 Test | AML - Suspicious Activity B2BC | High | true               |

  @Outline_EimCaseSingleLinkCustomer
  Scenario Outline: <Jira Id> Link customer to active case from Subjects tab
    When I log into NetReveal as "<user>"
    And I create a manual case for RTM and remember it for further steps if "<isCaseCreationReqd>"
      | field             | value                         |
      | Case Name Prefix  | ManualCase                    |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <orgUnit>                     |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value     |
      | Organization Unit | <orgUnit> |
      | Date From         | Today     |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I open remembered manually created Case from All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I link Customer To current Case by clicking person icon in Subjects tab on Case Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    Then I assert that remembered Customer is present on Case Details Page

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus | typeSubType                    | risk | isCaseCreationReqd |
      | VSAML-4764 | test_b2bc_aml_a_01 | B2BC    | Ready      | AML - Suspicious Activity B2BC | High | true               |

  @Outline_EimCaseSingleUnlinkCustomer
  Scenario Outline: <Jira Id> Unlink customer from active case in Subjects Customers tab
    When I log into NetReveal as "<user>"
    And I create a manual case for RTM and remember it for further steps if "<isCaseCreationReqd>"
      | field             | value                         |
      | Case Name Prefix  | ManualCase                    |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <orgUnit>                     |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value     |
      | Organization Unit | <orgUnit> |
      | Date From         | Today     |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I open remembered manually created Case from All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I link Customer if there is no Customer linked on Case Details Page
    And I navigate to "Subjects" tab on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Customer is not present on Case Details Page

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus | typeSubType                    | risk | isCaseCreationReqd |
      | VSAML-4765 | test_b2bc_aml_m_01 | B2BC    | Ready      | AML - Suspicious Activity B2BC | High | true               |

  @Outline_EimCaseSingleLinkTransaction
  Scenario Outline: <Jira Id> Link transaction to active case from Entities Transactions tab
    When I log into NetReveal as "<user>"
    And I create a manual case for RTM and remember it for further steps if "<isCaseCreationReqd>"
      | field             | value                         |
      | Case Name Prefix  | ManualCase                    |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <orgUnit>                     |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value     |
      | Organization Unit | <orgUnit> |
      | Date From         | Today     |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I open remembered manually created Case from All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    And I link Transaction To current Case in Transactions tab on Case Details Page using transaction date
      | field                    | value      |
      | Transaction Date Between | 01/01/2014 |
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    Then I assert that remembered Transaction is present on Case Details Page

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus | typeSubType                    | risk | isCaseCreationReqd |
      | VSAML-4766 | test_b2bc_aml_a_01 | B2BC    | Ready      | AML - Suspicious Activity B2BC | High | true               |

  @Outline_EimCaseSingleUnlinkTransaction
  Scenario Outline: <Jira Id> Unlink manually linked transaction from active case
    When I log into NetReveal as "<user>"
    And I create a manual case for RTM and remember it for further steps if "<isCaseCreationReqd>"
      | field             | value                         |
      | Case Name Prefix  | ManualCase                    |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <orgUnit>                     |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value     |
      | Organization Unit | <orgUnit> |
      | Date From         | Today     |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I open remembered manually created Case from All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    And I link Transaction To current Case in Transactions tab on Case Details Page using transaction date
      | field                    | value      |
      | Transaction Date Between | 01/01/2014 |
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Transaction is not present on Case Details Page

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus | typeSubType                    | risk | isCaseCreationReqd |
      | VSAML-4767 | test_b2bc_aml_m_01 | B2BC    | Ready      | AML - Suspicious Activity B2BC | High | true               |

  @Outline_EimCaseSingleAddNoteValidation
  Scenario Outline: <Jira Id> Add note with mandatory validation on active case
    When I log into NetReveal as "<user>"
    And I create a manual case for RTM and remember it for further steps if "<isCaseCreationReqd>"
      | field             | value                         |
      | Case Name Prefix  | ManualCase                    |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <orgUnit>                     |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value     |
      | Organization Unit | <orgUnit> |
      | Date From         | Today     |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I open remembered manually created Case from All Cases Page
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Notes" Tab in Content Tab on Case Details Page
    And I click element with label: "Add a New Note to the Case"
    And I click element with label: "Save"
    Then I see warning containing message: "<validationWarning>"
    And I see warning containing message: "<mandatoryWarning>"
    When I add a note on Case Details Page
    Then I assert that correct note is present on Case Details Page
    When I click on Audit button on Case Details Page
    And I select date from on Case Audit Page
    Then I assert that entry with action "<auditAction>" is present in Case Audit Log

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus | validationWarning                                    | mandatoryWarning                   | auditAction | typeSubType                    | risk | isCaseCreationReqd |
      | VSAML-4768 | test_b2bc_aml_a_01 | B2BC    | Ready      | CFG-10059 - There were validation errors, see below. | CFG-10021 - New Note is mandatory. | Add Note    | AML - Suspicious Activity B2BC | High | true               |