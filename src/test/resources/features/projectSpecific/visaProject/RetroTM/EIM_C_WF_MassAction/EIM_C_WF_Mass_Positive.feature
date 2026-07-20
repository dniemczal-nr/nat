#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_EIM @Visa_WFA_MASS @Visa_EIM @Visa_EIM_Case_Mass_Action @Visa_Workflow
Feature: Verify Mass action workflow for EIM case

  Background:
    Given I open NetReveal Environment

  @Outline_EimCaseMassAssign
  Scenario Outline: <Jira Id> Assign multiple cases from All Cases using wildcard user search
    When I log into NetReveal as "<user>"
    And I create "<noOfCases>" manual cases for RTM, remember them and open each from All Cases Page if "<isCaseCreationReqd>"
      | field             | value         |
      | Case Name Prefix  | ManualCase    |
      | Type/Sub-Type     | <typeSubType> |
      | Organization Unit | <orgUnit>     |
      | Risk              | <risk>        |
      | Case Reason       | Case created  |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value     |
      | Organization Unit | <orgUnit> |
      | Date From         | TODAY     |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I select multiple cases for mass action on All Cases Page
    And I click on Assign mass action on All Cases Page
    When I search by wildcard "<userWildcard>" and select any matching user on Search EIM User Page
    When I continue action choosing reason "<reason>" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I validate workflow action completion message is displayed
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I verify selected cases are assigned to remembered EIM user on All Cases Page

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus | noOfCases | userWildcard      | reason              | isCaseCreationReqd | searchName               | typeSubType                    | risk |
      | VSAML-4773 | test_b2bc_aml_m_01 | B2BC    | Ready      | 2         | B2BC AML Analyst* | Case Officer Absent | true               | B2BC AML Analyst 02 Test | AML - Suspicious Activity B2BC | High |

  @Outline_EimCaseMassAddNote
  Scenario Outline: <Jira Id> Add note to multiple selected cases and verify note plus audit
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value     |
      | Organization Unit | <orgUnit> |
      | Date From         | TODAY     |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I Select "<noOfCases>" non locked cases with status "<caseStatus>" on All Cases Page
    And I add a note on All Cases Page (mass action)
    Then I verify remembered Note and Add Note audit entry log has entry with action "<auditAction>" is present in Case Audit Log

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus | noOfCases | auditAction |
      | VSAML-4774 | test_b2bc_aml_a_01 | B2BC    | Ready      | 2         | Add Note    |

  @Outline_EimCaseMassLinkCustomer
  Scenario Outline: <Jira Id> Link customer to multiple selected cases and verify customer plus audit
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value     |
      | Organization Unit | <orgUnit> |
      | Date From         | TODAY     |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I Open the first non locked case with status "<caseStatus>" on All Cases Page
    And I am getting Case ID from main content on Case Details Page
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I select <customerCount> available Customer checkboxes on Customers Page for current case link
    And I link selected Customers to current Case on Customers Page mass action
    Then I verify remembered Customers tab and Link Customer audit entry on current case with action "<auditAction>"

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus | customerCount | auditAction                                    |
      | VSAML-4775 | test_b2bc_aml_a_01 | B2BC    | Ready      | 2             | link customer(s) to current case (mass action) |

  @Outline_EimCaseMassUnlinkCustomer
  Scenario Outline: <Jira Id> Unlink customer from active case and verify customer removal plus audit
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value     |
      | Organization Unit | <orgUnit> |
      | Date From         | TODAY     |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I Open the first non locked case with status "<caseStatus>" on All Cases Page
    And I am getting Case ID from main content on Case Details Page
    And I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer if there is no Customer linked on Case Details Page
    And I get first Customer name on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I verify remembered Customers tab and Unlink Customer audit entry on current case with action "<auditAction>"

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus | auditAction       |
      | VSAML-4776 | test_b2bc_aml_a_01 | B2BC    | Ready      | Unlink a Customer |

  @Outline_EimCaseMassLinkTransaction @VSAML-4777
  Scenario Outline: <Jira Id> Link transaction to multiple selected cases and verify transaction plus audit
    When I log into NetReveal as "<user>"
    And I create a manual case for RTM and remember it for further steps if "<isCaseCreationReqd>"
      | field             | value         |
      | Case Name Prefix  | ManualCase    |
      | Type/Sub-Type     | <typeSubType> |
      | Organization Unit | <orgUnit>     |
      | Risk              | <risk>        |
      | Case Reason       | Case created  |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value     |
      | Organization Unit | <orgUnit> |
      | Date From         | TODAY     |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I Open the first non locked case with status "<caseStatus>" on All Cases Page
    And I am getting Case ID from main content on Case Details Page
    When I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I link <transactionCount> Transactions To current Case in Transactions tab on Case Details Page using transaction date
      | field                    | value      |
      | Transaction Date Between | 01/01/2014 |
    Then I verify remembered Transactions tab and Link Transaction audit entry on current case with action "<auditAction>"

    Examples:
      | Jira Id    | user                | orgUnit | caseStatus | transactionCount | auditAction                                       | typeSubType                    | risk |
      | VSAML-4777 | test_b2bc_aml_co_01 | B2BC    | Ready      | 2                | link transaction(s) to current case (mass action) | AML - Suspicious Activity B2BC | High |

  @Outline_EimCaseMassUnlinkTransaction
  Scenario Outline: <Jira Id> Unlink transaction from active case and verify transaction removal plus audit
    When I log into NetReveal as "<user>"
    And I create a manual case for RTM and remember it for further steps if "<isCaseCreationReqd>"
      | field             | value         |
      | Case Name Prefix  | ManualCase    |
      | Type/Sub-Type     | <typeSubType> |
      | Organization Unit | <orgUnit>     |
      | Risk              | <risk>        |
      | Case Reason       | Case created  |
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value     |
      | Organization Unit | <orgUnit> |
      | Date From         | TODAY     |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I Open the first non locked case with status "<caseStatus>" on All Cases Page
    And I am getting Case ID from main content on Case Details Page
    When I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I link <transactionCount> Transactions To current Case in Transactions tab on Case Details Page using transaction date
      | field                    | value      |
      | Transaction Date Between | 01/01/2014 |
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Case Details Page
    And I unlink <transactionCount> desired Transactions on Case Details Page
    Then I verify remembered Transactions tab and Unlink Transaction audit entry on current case with action "<auditAction>"

    Examples:
      | Jira Id    | user                | orgUnit | caseStatus | auditAction          | transactionCount |typeSubType                    | risk |
      | VSAML-4778 | test_b2bc_aml_co_01 | B2BC    | Ready      | Unlink a Transaction | 2                | AML - Suspicious Activity B2BC | High |