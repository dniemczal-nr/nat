#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_EIM @Visa_WFA_SINGLE @Visa_EIM @Visa_EIM_Alert_SingleAction @Visa_Workflow
Feature: Verify single action workflow for EIM alert

  Background:
    Given I open NetReveal Environment

  @Outline_EIMSingleA
  Scenario Outline: Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Assign To Me (Single Action)
    Given I log into NetReveal as "test_b2bc_aml_m_01"
    And I create a manual alert for RTM if "<isAlertCreationReqd>"
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Description       | Manual Alert       |
      | Organization Unit | <organizationUnit> |
      | Score             | 100                |
      | Alert Reason      | TM Alert created   |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | 01/07/2026         |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
    And I filter the results by "Status" column with "<fromStatus>" value
    Then I assign first not locked alert to me using hyperlink on All Alerts Page
    Examples:
    And I create a manual alert for RTM if "<isAlertCreationReqd>"
      | Jira Id    | fromStatus | typeSubType                    | organizationUnit | isAlertCreationReqd |
      | VSAML-4740 | Ready      | AML - Suspicious Activity B2BC | B2BC             | true                |

  @Outline_EIMSingleK
  Scenario Outline: <Jira Id> Verify user can assign AML B2BC alert from Key Actions using wildcard user search
    Given I log into NetReveal as "<user>"
    And I create a manual alert for RTM if "<isAlertCreationReqd>"
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Description       | Manual Alert       |
      | Organization Unit | <organizationUnit> |
      | Score             | 100                |
      | Alert Reason      | TM Alert created   |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | TODAY              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I filter the results by "Status" column with "<fromStatus>" value
    And I open remembered manually created Alert from All Alerts Page
    When I select key action "Assign" on 'AML - Suspicious Activity B2BC' Alert Details Page
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I search and select for "<searchName>" user in "<groupName>" group on the Search EIM User Page
    Then I validate workflow action completion message is displayed
    And I validate on alert details - alert status is "<toStatus>", assigned to is "<assignedTo>", closed by is "<closedBy>"
    Examples:
      | Jira Id    | user               | fromStatus | toStatus | typeSubType                    | organizationUnit | searchName               | groupName        | reason                      | assignedTo               | isAlertCreationReqd | toStatus | closedBy |
      | VSAML-4741 | test_b2bc_aml_m_01 | Ready      | Ready    | AML - Suspicious Activity B2BC | B2BC             | B2BC AML Analyst 01 Test | B2BC AML Analyst | Alert requires reallocation | B2BC AML Analyst 01 Test | true                | Assigned |          |

  @Outline_EIMSingleB
  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Add Document (Single Action)
    Given I log into NetReveal as "<user>"
    And I create a manual alert for RTM if "<isAlertCreationReqd>"
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Description       | Manual Alert       |
      | Organization Unit | <organizationUnit> |
      | Score             | 100                |
      | Alert Reason      | TM Alert created   |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | TODAY              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I filter the results by "Status" column with "<fromStatus>" value
    And I open remembered manually created Alert from All Alerts Page
    And I Navigate to content tab and then to attached files subtab on Alert Details Page
    And I attach document on Alert Details Page
    Then I assert that remembered document is present on Alert Details Page

    Examples:
      | Jira Id    | user               | fromStatus | typeSubType                    | organizationUnit | isAlertCreationReqd |
      | VSAML-4742 | test_b2bc_aml_a_01 | Ready      | AML - Suspicious Activity B2BC | B2BC             | true                |

  @Outline_EIMSingleC
  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Remove Document (Single Action)
    Given I log into NetReveal as "<user>"
    And I create a manual alert for RTM if "<isAlertCreationReqd>"
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Description       | Manual Alert       |
      | Organization Unit | <organizationUnit> |
      | Score             | 100                |
      | Alert Reason      | TM Alert created   |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | TODAY              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I filter the results by "Status" column with "<fromStatus>" value
    And I open remembered manually created Alert from All Alerts Page
    And I Navigate to content tab and then to attached files subtab on Alert Details Page
    And I attach document on Alert Details Page
    And I delete first attached document using trash icon on Alert Details Page
    Then I assert that removed document is not present on Alert Details Page

    Examples:
      | Jira Id    | user               | fromStatus | typeSubType                    | organizationUnit | isAlertCreationReqd | documentAttached |
      | VSAML-4743 | test_b2bc_aml_m_01 | Ready      | AML - Suspicious Activity B2BC | B2BC             | true                | false            |

  @Outline_EIMSingleD
  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Link Customer To Alert (Single Action)
    Given I log into NetReveal as "<user>"
    And I create a manual alert for RTM if "<isAlertCreationReqd>"
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Description       | Manual Alert       |
      | Organization Unit | <organizationUnit> |
      | Score             | 100                |
      | Alert Reason      | TM Alert created   |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | TODAY              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I filter the results by "Status" column with "<fromStatus>" value
    And I open remembered manually created Alert from All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I link Customer To current Alert in Customers tab on Alert Details Page
    Then I validate that linked Customer is displayed in Customers Tab on Alert Details Page

    Examples:
      | Jira Id    | user               | fromStatus | typeSubType                    | organizationUnit | isAlertCreationReqd |
      | VSAML-4744 | test_b2bc_aml_a_01 | Ready      | AML - Suspicious Activity B2BC | B2BC             | true                |

  @Outline_EIMSingleE @VSAML-4748
  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Unlink Customer From Alert (Single Action)
    Given I log into NetReveal as "<user>"
    And I create a manual alert for RTM if "<isAlertCreationReqd>"
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Description       | Manual Alert       |
      | Organization Unit | <organizationUnit> |
      | Score             | 100                |
      | Alert Reason      | TM Alert created   |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | TODAY              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I filter the results by "Status" column with "<fromStatus>" value
    And I open remembered manually created Alert from All Alerts Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Alert Details Page
    And I link Customer To current Alert in Customers tab on Alert Details Page
    And I unlink first available record on Alert Details Page
    Then I validate that linked Customer is not displayed in Customers Tab on Alert Details Page

    Examples:
      | Jira Id    | user               | fromStatus | typeSubType                    | organizationUnit | isAlertCreationReqd |
      | VSAML-4745 | test_b2bc_aml_m_01 | Ready      | AML - Suspicious Activity B2BC | B2BC             | true                |

  @Outline_EIMSingleF
  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Link Transaction To Alert (Single Action)
    Given I log into NetReveal as "<user>"
    And I create a manual alert for RTM if "<isAlertCreationReqd>"
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Description       | Manual Alert       |
      | Organization Unit | <organizationUnit> |
      | Score             | 100                |
      | Alert Reason      | TM Alert created   |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | TODAY              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I filter the results by "Status" column with "<fromStatus>" value
    And I open remembered manually created Alert from All Alerts Page
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Alert Details Page
    And I link Transaction To current Alert in Transactions tab on Alert Details Page using transaction date
      | field                    | value      |
      | Transaction Date Between | 01/01/2014 |
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Alert Details Page
    Then I assert that remembered Transaction is present on Alert Details Page

    Examples:
      | Jira Id    | user               | fromStatus | typeSubType                    | organizationUnit | isAlertCreationReqd |
      | VSAML-4747 | test_b2bc_aml_a_01 | Ready      | AML - Suspicious Activity B2BC | B2BC             | true                |

  @Outline_EIMSingleG @VSAML-4748
  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Unlink Transaction From Alert (Single Action)
    Given I log into NetReveal as "<user>"
    And I create a manual alert for RTM if "<isAlertCreationReqd>"
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Description       | Manual Alert       |
      | Organization Unit | <organizationUnit> |
      | Score             | 100                |
      | Alert Reason      | TM Alert created   |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | TODAY              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I filter the results by "Status" column with "<fromStatus>" value
    And I open remembered manually created Alert from All Alerts Page
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Alert Details Page
    And I link Transaction To current Alert in Transactions tab on Alert Details Page using transaction date
      | field                    | value      |
      | Transaction Date Between | 01/01/2014 |
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Alert Details Page
    And I unlink first available record on Alert Details Page
    Then I assert that remembered Transaction is not present in Transactions Tab on Alert Details Page

    Examples:
      | Jira Id    | user               | fromStatus | typeSubType                    | organizationUnit | isAlertCreationReqd |
      | VSAML-4748 | test_b2bc_aml_m_01 | Ready      | AML - Suspicious Activity B2BC | B2BC             | true                |

#  @Outline_EIMSingleH @skip
#  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Link Account To Alert (Single Action)
#    Given I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I create a manual alert in Ready status for "<typeSubType>" type and "<organizationUnit>" organization unit
#    When I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
#      | field             | value              |
#      | Date From         | TODAY              |
#      | Type/Sub-Type     | <typeSubType>      |
#      | Organization Unit | <organizationUnit> |
#      | Alert Source      | MANUAL             |
#    And I filter the results by "Status" column with "<fromStatus>" value
#    And I select the first available alert on All Alerts Page
#    And I navigate to "Entities" tab on Alert Details Page
#    And I navigate to "Accounts" Tab in Entities Tab on Alert Details Page
#    And I link Account To current Alert in Account tab on Alert Details Page
#    Then I assert that remembered Account Number is present on Alert Details Page
#
#    Examples:
#      | Jira Id    | user               | fromStatus | typeSubType                    | organizationUnit |
#      | VSAML-4750 | test_b2bc_aml_a_01 | Ready      | AML - Suspicious Activity B2BC | B2BC             |

#  @Outline_EIMSingleI @skip
#  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Unlink Account From Alert (Single Action)
#    Given I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I create a manual alert for RTM if "<isAlertCreationReqd>"
#      | field             | value              |
#      | Type/Sub-Type     | <typeSubType>      |
#      | Description       | Manual Alert       |
#      | Organization Unit | <organizationUnit> |
#      | Score             | 100                |
#      | Alert Reason      | TM Alert created   |
#    When I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
#      | field             | value              |
#      | Date From         | TODAY              |
#      | Type/Sub-Type     | <typeSubType>      |
#      | Organization Unit | <organizationUnit> |
#      | Alert Source      | MANUAL             |
#    And I filter the results by "Status" column with "<fromStatus>" value
#    And I select the first available alert on All Alerts Page
#    And I navigate to "Entities" tab on Alert Details Page
#    And I navigate to "Accounts" Tab in Entities Tab on Alert Details Page
#    And I link Account To current Alert in Account tab on Alert Details Page
#    And I unlink first available record on Alert Details Page
#    Then I assert that remembered Account is not present in Accounts Tab on Alert Details Page
#
#    Examples:
#      | Jira Id    | user               | fromStatus | typeSubType                    | organizationUnit | isAlertCreationReqd |
#      | VSAML-4751 | test_b2bc_aml_m_01 | Ready      | AML - Suspicious Activity B2BC | B2BC             | true                |

  @Outline_EIMSingleJ
  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Add Note With Mandatory Validation (Single Action)
    Given I log into NetReveal as "<user>"
    And I create a manual alert for RTM if "<isAlertCreationReqd>"
      | field             | value              |
      | Type/Sub-Type     | <typeSubType>      |
      | Description       | Manual Alert       |
      | Organization Unit | <organizationUnit> |
      | Score             | 100                |
      | Alert Reason      | TM Alert created   |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | TODAY              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I filter the results by "Status" column with "<fromStatus>" value
    And I open remembered manually created Alert from All Alerts Page
    And I navigate to "Content" tab on Alert Details Page
    And I navigate to "Notes" Tab in Content Tab on Alert Details Page
    And I click save on Alert Details Page
    Then I see warning containing message: "<validationWarning>"
    And I see warning containing message: "<mandatoryWarning>"
    And I navigate to "Content" tab on Alert Details Page
    And I navigate to "Notes" Tab in Content Tab on Alert Details Page
    When I add a note on Alert Details Page
    Then I assert that new Note is created on Alert Details Page

    Examples:
      | Jira Id    | user               | fromStatus | typeSubType                    | organizationUnit | validationWarning                         | mandatoryWarning                          | isAlertCreationReqd |
      | VSAML-4753 | test_b2bc_aml_a_01 | Ready      | AML - Suspicious Activity B2BC | B2BC             | CFG-80068 - Missing extension on filename | CFG-80068 - Missing extension on filename | true                |
