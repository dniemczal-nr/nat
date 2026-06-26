#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_EIM @Visa_WFA_SINGLE @Visa_EIM @Visa_EIM_Case_Single_Action @Visa_Workflow @RunThis
Feature: Verify single action workflow for EIM case

  Background:
    Given I open NetReveal Environment

  @Outline_EimCaseSingleAssign
  Scenario Outline: <Jira Id> Assign case from All Cases using wildcard user search
    When I log into NetReveal as "<user>"
    And I create a manual case for RTM if "<isCaseCreationReqd>"
      | field             | value                         |
      | Case Name Prefix  | ManualCase                    |
      | Type/Sub-Type     | <typeSubType>                 |
      | Organization Unit | <orgUnit>                     |
      | Risk              | <risk>                        |
      | Case Reason       | Further Investigation on Case |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value      |
      | Organization Unit | <orgUnit>  |
      | Date From         | 01/06/2026 |
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Assign" on Case Details Page
    Then I assert that the title of the page contains: "Search EIM User"
    When I search by wildcard "<userWildcard>" and select any matching user on Search EIM User Page
    And I continue action choosing reason "<reason>" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I verify Assigned To field is populated with remembered selected user on Case Details Page

    Examples:
      | Jira Id    | user               | typeSubType                    | orgUnit | userWildcard      | reason              | risk |
      | VSAML-4760 | test_b2bc_aml_m_01 | AML - Suspicious Activity B2BC | B2BC    | B2BC AML Analyst* | Case Officer Absent | high |

  @Outline_EimCaseSingleAddDocument
  Scenario Outline: <Jira Id> Add document on case and verify latest case audit log entry
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value      |
      | Date From         | 01/06/2000 |
      | Organization Unit | <orgUnit>  |
    And I select the first not locked Case on All Cases Page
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
      | Jira Id    | user               | domain                         | orgUnit | action       | comment      | loggedInUserName         |
      | VSAML-4761 | test_b2bc_aml_a_01 | AML - Suspicious Activity B2BC | B2BC    | Add Document | add document | B2BC AML Analyst 01 Test |

  @Outline_EimCaseSingleRemoveDocument
  Scenario Outline: <Jira Id> Remove document on case and verify latest case audit log entry
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value      |
      | Date From         | 01/06/2000 |
      | Organization Unit | <orgUnit>  |
    And I select the first not locked Case on All Cases Page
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
      | Jira Id    | user               | domain                         | orgUnit | action          | commentPrefix              | loggedInUserName         |
      | VSAML-4762 | test_b2bc_aml_m_01 | AML - Suspicious Activity B2BC | B2BC    | Remove document | Removed Document from Case | B2BC AML Manager 01 Test |

  @Outline_EimCaseSingleLinkCustomer
  Scenario Outline: <Jira Id> Link customer to active case from Subjects tab
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value      |
      | Organization Unit | <orgUnit>  |
      | Date From         | 01/06/2000 |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I Open the first non locked case with status "<caseStatus>" on All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Customers" tab on Case Details Page
    And I link Customer To current Case by clicking person icon in Subjects tab on Case Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    Then I assert that remembered Customer is present on Case Details Page

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus              |
      | VSAML-4764 | test_b2bc_aml_a_01 | B2BC    | Review Case Information |

  @Outline_EimCaseSingleUnlinkCustomer
  Scenario Outline: <Jira Id> Unlink customer from active case in Subjects Customers tab
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value      |
      | Organization Unit | <orgUnit>  |
      | Date From         | 01/06/2000 |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I Open the first non locked case with status "<caseStatus>" on All Cases Page
    And I navigate to "Subjects" tab on Case Details Page
    And I link Customer if there is no Customer linked on Case Details Page
    And I navigate to "Subjects" tab on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Customer is not present on Case Details Page

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus              |
      | VSAML-4765 | test_b2bc_aml_m_01 | B2BC    | Review Case Information |

  @Outline_EimCaseSingleLinkTransaction
  Scenario Outline: <Jira Id> Link transaction to active case from Entities Transactions tab
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value      |
      | Organization Unit | <orgUnit>  |
      | Date From         | 01/06/2000 |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I Open the first non locked case with status "<caseStatus>" on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    And I link Transaction To current Case in Transactions tab on Case Details Page using transaction date
      | field                    | value      |
      | Transaction Date Between | 01/01/2014 |
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    Then I assert that remembered Transaction is present on Case Details Page

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus              |
      | VSAML-4766 | test_b2bc_aml_a_01 | B2BC    | Review Case Information |

  @Outline_EimCaseSingleUnlinkTransaction
  Scenario Outline: <Jira Id> Unlink manually linked transaction from active case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value      |
      | Organization Unit | <orgUnit>  |
      | Date From         | 01/06/2000 |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I Open the first non locked case with status "<caseStatus>" on All Cases Page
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
      | Jira Id    | user               | orgUnit | caseStatus              |
      | VSAML-4767 | test_b2bc_aml_m_01 | B2BC    | Review Case Information |

  @Outline_EimCaseSingleAddNoteValidation
  Scenario Outline: <Jira Id> Add note with mandatory validation on active case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value      |
      | Organization Unit | <orgUnit>  |
      | Date From         | 01/06/2000 |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I Open the first non locked case with status "<caseStatus>" on All Cases Page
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
      | Jira Id    | user               | orgUnit | caseStatus              | validationWarning                                    | mandatoryWarning                   | auditAction |
      | VSAML-4768 | test_b2bc_aml_a_01 | B2BC    | Review Case Information | CFG-10059 - There were validation errors, see below. | CFG-10021 - New Note is mandatory. | Add Note    |