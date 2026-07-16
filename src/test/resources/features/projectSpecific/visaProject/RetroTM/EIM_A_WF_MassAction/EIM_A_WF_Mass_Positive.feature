#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_EIM @Visa_WFA_MASS @Visa_EIM @Visa_EIM_Alert_MassAction @Visa_Workflow
Feature: Verify Mass action workflow for EIM alert

  Background:
    Given I open NetReveal Environment

#  @Outline_EIMMassLinkAccount
#  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Link Account To Multiple Alerts (Mass Action)
#    Given I log into NetReveal as "<user>"
#    And I create <alertCount> manual EIM alerts in Ready status for "<typeSubType>" type and "<organizationUnit>" organization unit
#    When I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
#      | field             | value              |
#      | Date From         | TODAY              |
#      | Type/Sub-Type     | <typeSubType>      |
#      | Organization Unit | <organizationUnit> |
#      | Alert Source      | MANUAL             |
#    And I filter the results by "Status" column with "<fromStatus>" value
#    And I select multiple alerts for mass action on All Alerts Page
#    And I link first available Account to selected alerts using All Alerts mass action
#    Then I verify remembered Account tab and Link Account audit entry on each selected alert
#
#    Examples:
#      | Jira Id    | user               | alertCount | fromStatus | typeSubType                    | organizationUnit |
#      | VSAML-4757 | test_b2bc_aml_m_01 | 2          | Ready      | AML - Suspicious Activity B2BC | B2BC             |

  @Outline_EIMMassLinkTransaction
  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Link Multiple Transactions To an Alerts (Mass Action)
    Given I log into NetReveal as "<user>"
    And I create <alertCount> manual EIM alerts in Ready status for "<typeSubType>" type and "<organizationUnit>" organization unit
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | TODAY              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I filter the results by "Status" column with "<fromStatus>" value
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    When I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I link <transactionCount> Transactions To current Alert in Transactions tab on Alert Details Page using transaction date
      | field                    | value      |
      | Transaction Date Between | 01/01/2014 |
    Then I verify remembered Transactions tab and Link Transaction audit entry on current alert

    Examples:
      | Jira Id    | user                | alertCount | fromStatus | typeSubType                    | organizationUnit | transactionCount |
      | VSAML-4758 | test_b2bc_aml_co_01 | 2          | Ready      | AML - Suspicious Activity B2BC | B2BC             | 2                |

  @Outline_EIMMassUnlinkTransaction
  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Unlink Transaction From Alert
    Given I log into NetReveal as "<user>"
    And I create <alertCount> manual EIM alerts in Ready status for "<typeSubType>" type and "<organizationUnit>" organization unit
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | TODAY              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I filter the results by "Status" column with "<fromStatus>" value
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    When I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I link <transactionCount> Transactions To current Alert in Transactions tab on Alert Details Page using transaction date
      | field                    | value      |
      | Transaction Date Between | 01/01/2014 |
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Alert Details Page
    #And I get first available Transaction Id in Transactions Tab on Alert Details Page
    And I unlink first available record on Alert Details Page
    Then I verify remembered Transactions tab and Unlink Transaction audit entry on current alert

    Examples:
      | Jira Id    | user                | alertCount | fromStatus | typeSubType                    | organizationUnit |transactionCount|
      | VSAML-4759 | test_b2bc_aml_co_01 | 1          | Ready      | AML - Suspicious Activity B2BC | B2BC             |2               |

  @Outline_EIMMassAttachNewNote
  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Attach New Note To Multiple Alerts (Mass Action)
    Given I log into NetReveal as "<user>"
    And I create <alertCount> manual EIM alerts in Ready status for "<typeSubType>" type and "<organizationUnit>" organization unit
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | TODAY              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I filter the results by "Status" column with "<fromStatus>" value
    And I select multiple alerts for mass action on All Alerts Page
    And I click on Attach new Notes to Selected Alerts
    Then I verify remembered Note and Add Note audit entry on each selected alert

    Examples:
      | Jira Id    | user               | alertCount | fromStatus | typeSubType                    | organizationUnit |
      | VSAML-4755 | test_b2bc_aml_a_01 | 2          | Ready      | AML - Suspicious Activity B2BC | B2BC             |

  @Outline_EIMMassLinkCustomer
  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Link Multiple Customers To an Alerts (Mass Action)
    Given I log into NetReveal as "<user>"
    And I create <alertCount> manual EIM alerts in Ready status for "<typeSubType>" type and "<organizationUnit>" organization unit
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | TODAY              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I filter the results by "Status" column with "<fromStatus>" value
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I select <customerCount> available Customer checkboxes on Customers Page for current alert link
    And I link selected Customers to current Alert on Customers Page mass action
    Then I verify remembered Customers tab and Link Customer audit entry on current alert

    Examples:
      | Jira Id    | user               | alertCount | fromStatus | typeSubType                    | organizationUnit | customerCount |
      | VSAML-4756 | test_b2bc_aml_a_01 | 2          | Ready      | AML - Suspicious Activity B2BC | B2BC             | 2             |

  @Outline_EIMMassUnlinkCustomer
  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Unlink Customer From Alert
    Given I log into NetReveal as "<user>"
    And I create <alertCount> manual EIM alerts in Ready status for "<typeSubType>" type and "<organizationUnit>" organization unit
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | TODAY              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I filter the results by "Status" column with "<fromStatus>" value
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Alert Details Page
    And I link Customer if there is no Customer linked in Customers Tab on Alert Details Page
    And I get first available Customer Name in Customers Tab on Alert Details Page
    And I unlink first available record on Alert Details Page
    Then I verify remembered Customers tab and Unlink Customer audit entry on current alert

    Examples:
      | Jira Id    | user               | alertCount | fromStatus | typeSubType                    | organizationUnit |
      | VSAML-4760 | test_b2bc_aml_a_01 | 1          | Ready      | AML - Suspicious Activity B2BC | B2BC             |

  @Outline_EIMMassAssignAlerts
  Scenario Outline: <Jira Id> Verify EIM B2BC RTM Alert | Assign Multiple Alerts (Mass Action)
    Given I log into NetReveal as "<user>"
    And I create <alertCount> manual EIM alerts in Ready status for "<typeSubType>" type and "<organizationUnit>" organization unit
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts for RTM Alerts:
      | field             | value              |
      | Date From         | TODAY              |
      | Type/Sub-Type     | <typeSubType>      |
      | Organization Unit | <organizationUnit> |
      | Alert Source      | MANUAL             |
    And I filter the results by "Status" column with "<fromStatus>" value
    And I select multiple alerts for mass action on All Alerts Page
    And I assign selected alerts to first matching EIM user by wildcard "<assigneeWildcard>" using All Alerts mass action
    Then I validate workflow action completion message is displayed
    And I verify selected alerts are assigned to remembered EIM user using remembered alert ids

    Examples:
      | Jira Id    | user               | alertCount | fromStatus | typeSubType                    | organizationUnit | assigneeWildcard |
      | VSAML-4754 | test_b2bc_aml_m_01 | 2          | Ready      | AML - Suspicious Activity B2BC | B2BC             | B2BC AML Analyst |
