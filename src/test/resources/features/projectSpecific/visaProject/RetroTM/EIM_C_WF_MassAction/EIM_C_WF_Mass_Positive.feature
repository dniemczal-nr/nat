#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_EIM @Visa_WFA_MASS @Visa_EIM @Visa_EIM_Case_Mass_Action @Visa_Workflow
Feature: Verify Mass action workflow for EIM case

  Background:
    Given I open NetReveal Environment

  @Outline_EimCaseMassAssign
  Scenario Outline: <Jira Id> Assign multiple cases from All Cases using wildcard user search
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value      |
      | Organization Unit | <orgUnit>  |
      | Date From         | 01/06/2000 |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I Select "<noOfCases>" non locked cases with status "<caseStatus>" on All Cases Page
    And I click on Assign mass action on All Cases Page
    When I search by wildcard "<userWildcard>" and select any matching user on Search EIM User Page
    When I continue action choosing reason "<reason>" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I validate workflow action completion message is displayed
    And I verify selected cases are assigned to remembered EIM user on All Cases Page

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus | noOfCases | userWildcard      | action               | reason              |
      | VSAML-4773 | test_b2bc_aml_m_01 | B2BC    | Ready      | 2         | B2BC AML Analyst* | Assign (Mass Action)| Case Officer Absent |

  @Outline_EimCaseMassAddNote
  Scenario Outline: <Jira Id> Add note to multiple selected cases and verify note plus audit
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value      |
      | Organization Unit | <orgUnit>  |
      | Date From         | 01/06/2000 |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I Select "<noOfCases>" non locked cases with status "<caseStatus>" on All Cases Page
    And I add a note on All Cases Page (mass action)
    Then I verify remembered Note and Add Note audit entry on each selected case

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus              | noOfCases |
      | VSAML-4774 | test_b2bc_aml_a_01 | B2BC    | Review Case Information | 2         |

  @Outline_EimCaseMassLinkCustomer
  Scenario Outline: <Jira Id> Link customer to multiple selected cases and verify customer plus audit
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value      |
      | Organization Unit | <orgUnit>  |
      | Date From         | 01/06/2000 |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I Select "<noOfCases>" non locked cases with status "<caseStatus>" on All Cases Page
    And I click on Link Customer mass action on All Cases Page
    And I select <customerCount> available Customer checkboxes on Customers Page for current alert link
    And I link Customer To current Case on Customers Page (Mass Action)
    Then I verify remembered Customers tab and Link Customer audit entry on each selected case

    Examples:
      | Jira Id    | user               | orgUnit | caseStatus              | noOfCases | customerCount |
      | VSAML-4775 | test_b2bc_aml_a_01 | B2BC    | Review Case Information | 2         | 1             |

  @Outline_EimCaseMassLinkTransaction
  Scenario Outline: <Jira Id> Link transaction to multiple selected cases and verify transaction plus audit
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field             | value      |
      | Organization Unit | <orgUnit>  |
      | Date From         | 01/06/2000 |
    And I filter case results by "Status" column with "<caseStatus>" value
    And I Select "<noOfCases>" non locked cases with status "<caseStatus>" on All Cases Page
    And I click on Link Transaction mass action on All Cases Page
    And I select <transactionCount> available Transactions checkboxes on Transactions Page for current case link
    And I link Transaction to current Case on Transactions Page (Mass Action)
    Then I verify remembered Transactions tab and Link Transaction audit entry on each selected case

    Examples:
      | Jira Id    | user                | orgUnit | caseStatus              | noOfCases | transactionCount |
      | VSAML-4777 | test_b2bc_aml_co_01 | B2BC    | Review Case Information | 2         | 1                |
