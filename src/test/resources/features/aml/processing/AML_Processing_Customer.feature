@all
@aml
@P2
@Customer
Feature: [AML][P2] Processing - check all new functionality on Customer

  Background:
    Given I open environment

    # Preparing data

  @DNBPLATMIG-1766
    @DNBPLATMIG-3118
    @DNBPLATMIG-3117
    @DNBPLATMIG-2875
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-1766][DNBPLATMIG-3118][DNBPLATMIG-3117][DNBPLATMIG-2875] I check Holistic Customer View - creating alerts and linking them
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "<alertDescription>", type: "<type>", organizationUnit: "<orgUnit>", score: "99"
    And I link Alert to New Customer as Main Subject with customerId: "<custID>"
    And I logout from application

    Examples:
      | custID      | alertDescription      | type                      | orgUnit                 |
      | 0101076079B | Test Holistic Alert 1 | AML - Suspicious Activity | Norway Eiendom          |
      | 0101076079B | Test Holistic Alert 2 | AML - Suspicious Activity | Denmark PB              |
      | 123456789   | Test                  | AML - Suspicious Activity | UK LC                   |
      | 123456789   | Test                  | AML - Suspicious Activity | Norway Asset Management |
      | 123456789   | Test                  | AML - Employee            | Norway Asset Management |
      | 123456789   | Test                  | AML - Employee            | Norway Asset Management |

  @DNBPLATMIG-1766
    @DNBPLATMIG-3118
    @DNBPLATMIG-3117
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-1766][DNBPLATMIG-3118][DNBPLATMIG-3117] I check Holistic Customer View - creating case and linking it
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "<narrativeCase>", type: "<type>", organizationUnit: "<orgUnit>"
    And I link Case to New Customer as Main Subject with customerId: "<custID>"
    And I logout from application

    Examples:
      | custID      | narrativeCase | type                      | orgUnit        |
      | 0101076079B | test          | AML - Suspicious Activity | Norway Eiendom |

    # Validation

  @DNBPLATMIG-1766
    @DNBPLATMIG-3118
    @DNBPLATMIG-3117
    @DNBPLATMIG-2603
    @DNBPLATMIG-2875
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-1766][DNBPLATMIG-3118][DNBPLATMIG-3117][DNBPLATMIG-2605][DNBPLATMIG-2875] I check Holistic Customer View - validating Alerts tab
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Customer with id: "<custID>"
    And I click on tab with part of label: "<mainTab>"
    And I click on tab with part of label: "<tab>"
    And I clear filters on interactive section
    Then I see following values in table
      | VALUE     | FIELD NAME  | ROW NUMBER | SECTION NAME |
      | <type>    | DOMAIN_CODE | <rowNo>    | <tab>        |
      | <orgUnit> | ORGUNIT     | <rowNo>    | <tab>        |
    And I logout from application

    Examples:
      | user                | password  | custID      | mainTab           | tab                 | type                      | orgUnit                 | rowNo |
      | admin               | password  | 0101076079B | Alerts            | All Alerts          | AML - Suspicious Activity | Norway Eiendom          | 1     |
      | admin               | password  | 0101076079B | Alerts            | All Alerts          | AML - Suspicious Activity | Denmark PB              | 2     |
      | admin               | password  | 0101076079B | Alerts            | All Alerts          | CDD - Customer Acceptance | Denmark PB              | 3     |
      | admin               | password  | 0101076079B | Alerts            | All Alerts          | WLM - Sanctions & PEP     | Denmark PB              | 4     |
      | admin               | password  | 0101076079B | Alerts            | Open AML Alerts     | AML - Suspicious Activity | Norway Eiendom          | 1     |
      | admin               | password  | 0101076079B | Alerts            | Open AML Alerts     | AML - Suspicious Activity | Denmark PB              | 2     |
      | admin               | password  | 0101076079B | Alerts            | Open CDD/KYC Alerts | CDD - Customer Acceptance | Denmark PB              | 1     |
      | admin               | password  | 0101076079B | Alerts            | Open WLM Alerts     | WLM - Sanctions & PEP     | Denmark PB              | 1     |
      | holistic_customer   | Password1 | 0101076079B | Alerts            | All Alerts          | AML - Suspicious Activity | Norway Eiendom          | 1     |
      | holistic_customer   | Password1 | 0101076079B | Alerts            | Open AML Alerts     | AML - Suspicious Activity | Norway Eiendom          | 1     |
      | holistic_customer   | Password1 | 0101076079B | Alerts - All Orgs | AML - All Orgs      | AML - Suspicious Activity | Denmark PB              | 1     |
      | holistic_customer   | Password1 | 0101076079B | Alerts - All Orgs | CDD - All Orgs      | CDD - Customer Acceptance | Denmark PB              | 1     |
      | holistic_customer   | Password1 | 0101076079B | Alerts - All Orgs | WLM - All Orgs      | WLM - Sanctions & PEP     | Denmark PB              | 1     |
      | holistic_customer   | Password1 | 0101076079B | Alerts - All Orgs | Open AML Alerts     | AML - Suspicious Activity | Denmark PB              | 1     |
      | holistic_customer   | Password1 | 0101076079B | Alerts - All Orgs | Open CDD/KYC Alerts | CDD - Customer Acceptance | Denmark PB              | 1     |
      | holistic_customer   | Password1 | 0101076079B | Alerts - All Orgs | Open CDD/KYC Alerts | CDD - Customer Acceptance | Denmark PB              | 1     |
      | holistic_customer   | Password1 | 0101076079B | Alerts - All Orgs | Open WLM Alerts     | WLM - Sanctions & PEP     | Denmark PB              | 1     |
      | holistic_customer_2 | Password1 | 123456789   | Alerts            | All Alerts          | AML - Suspicious Activity | Norway Asset Management | 1     |
      | holistic_customer_2 | Password1 | 123456789   | Alerts            | Open AML Alerts     | AML - Suspicious Activity | Norway Asset Management | 1     |
      | holistic_customer_2 | Password1 | 123456789   | Alerts - All Orgs | AML - All Orgs      | AML - Suspicious Activity | UK LC                   | 1     |

  @DNBPLATMIG-1766
    @DNBPLATMIG-3118
    @DNBPLATMIG-3117
    @DNBPLATMIG-2603
    @DNBPLATMIG-2816
    @DNBPLATMIG-2875
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-1766][DNBPLATMIG-3118][DNBPLATMIG-3117][DNBPLATMIG-2603][DNBPLATMIG-2816][DNBPLATMIG-2875] I check Holistic Customer View - validating Alerts with no rows expected
    When I log into application by login: "<user>" and password: "<password>"
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "<mainTab>"
    And I click on tab with label: "<tab>"
    Then I see text: "No records found" in section: "<tab>"
    And I logout from application

    Examples:
      | user                | password  | custID      | mainTab           | tab                 |
      | admin               | password  | 0101076079B | Alerts - All Orgs | AML - All Orgs      |
      | admin               | password  | 0101076079B | Alerts - All Orgs | CDD - All Orgs      |
      | admin               | password  | 0101076079B | Alerts - All Orgs | ODD - All Orgs      |
      | admin               | password  | 0101076079B | Alerts - All Orgs | WLM - All Orgs      |
      | admin               | password  | 0101076079B | Alerts - All Orgs | Open AML Alerts     |
      | admin               | password  | 0101076079B | Alerts - All Orgs | Open CDD/KYC Alerts |
      | admin               | password  | 0101076079B | Alerts - All Orgs | Open WLM Alerts     |
      | holistic_customer   | Password1 | 0101076079B | Alerts            | Open CDD/KYC Alerts |
      | holistic_customer   | Password1 | 0101076079B | Alerts            | Open WLM Alerts     |
      | holistic_customer   | Password1 | 0101076079B | Alerts - All Orgs | ODD - All Orgs      |
      | admin               | password  | 123456789   | Alerts - All Orgs | AML - All Orgs      |
      | admin               | password  | 123456789   | Alerts - All Orgs | CDD - All Orgs      |
      | admin               | password  | 123456789   | Alerts - All Orgs | ODD - All Orgs      |
      | admin               | password  | 123456789   | Alerts - All Orgs | WLM - All Orgs      |
      | admin               | password  | 123456789   | Alerts - All Orgs | Open AML Alerts     |
      | admin               | password  | 123456789   | Alerts - All Orgs | Open CDD/KYC Alerts |
      | admin               | password  | 123456789   | Alerts - All Orgs | Open WLM Alerts     |
      | holistic_customer_2 | Password1 | 123456789   | Alerts            | Open CDD/KYC Alerts |
      | holistic_customer_2 | Password1 | 123456789   | Alerts            | Open WLM Alerts     |
      | holistic_customer_2 | Password1 | 123456789   | Alerts - All Orgs | ODD - All Orgs      |

  @DNBPLATMIG-1766
    @DNBPLATMIG-3118
    @DNBPLATMIG-3117
    @DNBPLATMIG-2603
    @DNBPLATMIG-2816
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-1766][DNBPLATMIG-3118][DNBPLATMIG-3117][DNBPLATMIG-2603][DNBPLATMIG-2816] I check Holistic Customer View - validating Alerts with no rows expected
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "<custID>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    Then I see following columns in section
      | COLUMN NAME | SECTION NAME       |
      | No. Alerts  | Matching Customers |
      | No. Cases   | Matching Customers |
#    Then I select value: "NUM_ALERTS" from "SELECT_NUM_ALERTS" where "customer_source_ref_id='0101076079B'"
#    Then I select value: "NUM_CASES" from "SELECT_NUM_CASES" where "customer_source_ref_id='0101076079B'"
    And I see value: "1" in field: "NUM_CASES" in row: "1" in section name: "Matching Customers"
    When I click icon button with hint: "Related Case"
    Then I see value: "Stoltenberg, Jens" in field: "cell_DNB_AML_CustomerListCaseMayRelatedCases_CaseName" in row: "1" in popup section
    When I click on link in row: "1" in field "cell_DNB_AML_CustomerListCaseMayRelatedCases_CaseName" in section id: "DNB_AML_CustomerListCaseMayRelatedCases"
    And I run test for following jira stories: "DNBPLATMIG-511,DNBPLATMIG-741"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "Customers"
    And I run test for following jira stories: "DNBPLATMIG-870"
    Then I see field with label: "Business Sector:" in section: "Biographical Summary"
    When I run test for following jira stories: "DNBPLATMIG-511,DNBPLATMIG-741"
    And I add new Item for Address with address type: "Visiting Address", address: "Baker Street"
    And I run test for following jira stories: "DNBPLATMIG-1109"
    And I click element with label: "Audit Log"
    And I select value: "Add Associated Information" from dropdown list with name: "DNB_ACTION_ID_SUBJECT"
    And I click button with label: "Search"
    Then I see at least: "1" rows in section: "EIM_CustHistoryAuditLogMatchingList_listTable"
    And I logout from application

    Examples:
      | custID      |
      | 0101076079B |

  @DNBPLATMIG-2765
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-2765] Score is rounded off inside Alerts tab on Customer page
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "Alerts"
    And I enter value: "CDD - Customer Acceptance" to filter field: "Type/Sub-Type"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I store value in field: "FINAL_RISK_SCORE"
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Customers"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Customers"
    And I logout from application
    And I log into application by login: "holistic_customer_2" and password: "Password1"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "Alerts - All Orgs"
    And I click on tab with label: "CDD - All Orgs"
    Then I see value: "[FINAL_RISK_SCORE]" in field: " ALERT_SCORE" in row: "1" in section name: "CDD - All Orgs"
    And I logout from application

    Examples:
      | custID      |
      | 0101076079B |

  @DNBPLATMIG-2875
  Scenario Outline: [AC S3][DNBPLATMIG-2875] Alerts from multiple Org units are not populated under Alerts-All Orgs tab in Customer detail screen
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "<mainTab>"
    And I click on tab with label: "<tab>"
    And I enter value: "<value>" to filter field: "<filterField>"
    Then I am validating filtering for column with fieldname: "<fieldName>" and value: "<value>"
    And I clear filters on interactive section
    And I logout from application

    Examples:
      | user                | password  | mainTab           | custID    | filterField       | fieldName   | value                     | tab                 |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | AML - Suspicious Activity | All Alerts          |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | AML - Employee            | All Alerts          |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | CDD - Employee            | All Alerts          |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | CDD - Customer Acceptance | All Alerts          |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | WLM - Employee            | All Alerts          |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | WLM - Sanctions & PEP     | All Alerts          |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | AML - Suspicious Activity | Open AML Alerts     |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | AML - Employee            | Open AML Alerts     |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | CDD - Employee            | Open CDD/KYC Alerts |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | CDD - Customer Acceptance | Open CDD/KYC Alerts |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | WLM - Employee            | Open WLM Alerts     |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | WLM - Sanctions & PEP     | Open WLM Alerts     |
      | holistic_customer_2 | Password1 | Alerts - All Orgs | 123456789 | Organization Unit | ORGUNIT     | Finland PB                | CDD - All Orgs      |
      | holistic_customer_2 | Password1 | Alerts - All Orgs | 123456789 | Organization Unit | ORGUNIT     | Denmark LC                | CDD - All Orgs      |
      | holistic_customer_2 | Password1 | Alerts - All Orgs | 123456789 | Organization Unit | ORGUNIT     | Denmark LC                | WLM - All Orgs      |
      | holistic_customer_2 | Password1 | Alerts - All Orgs | 123456789 | Organization Unit | ORGUNIT     | Finland PB                | WLM - All Orgs      |
      | holistic_customer_2 | Password1 | Alerts - All Orgs | 123456789 | Organization Unit | ORGUNIT     | UK LC                     | Open AML Alerts     |
      | holistic_customer_2 | Password1 | Alerts - All Orgs | 123456789 | Organization Unit | ORGUNIT     | Denmark LC                | Open CDD/KYC Alerts |
      | holistic_customer_2 | Password1 | Alerts - All Orgs | 123456789 | Organization Unit | ORGUNIT     | Finland PB                | Open CDD/KYC Alerts |
      | holistic_customer_2 | Password1 | Alerts - All Orgs | 123456789 | Organization Unit | ORGUNIT     | Denmark LC                | Open WLM Alerts     |
      | holistic_customer_2 | Password1 | Alerts - All Orgs | 123456789 | Organization Unit | ORGUNIT     | Finland PB                | Open WLM Alerts     |