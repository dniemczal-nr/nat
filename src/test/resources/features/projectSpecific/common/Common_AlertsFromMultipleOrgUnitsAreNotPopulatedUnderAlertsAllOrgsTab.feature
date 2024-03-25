@all
@common
@P2
@Common_AlertsFromMultipleOrgUnits

Feature: [COMMON][P2][DNBPLATMIG-2875] Alerts from multiple Org units are not populated under Alerts-All Orgs tab in Customer detail screen

  Background:
    Given I open environment

  @DNBPLATMIG-2875
  Scenario Outline: [AC S3] Filtering <fieldName> and validating its presence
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
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | CDD - Employee            | All Alerts          |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | WLM - Sanctions & PEP     | All Alerts          |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | AML - Employee            | Open AML Alerts     |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | CDD - Customer Acceptance | Open CDD/KYC Alerts |
      | admin               | password  | Alerts            | 123456789 | Type/Sub-Type     | DOMAIN_CODE | WLM - Employee            | Open WLM Alerts     |
      | holistic_customer_2 | Password1 | Alerts - All Orgs | 123456789 | Organization Unit | ORGUNIT     | Finland PB                | CDD - All Orgs      |
      | holistic_customer_2 | Password1 | Alerts - All Orgs | 123456789 | Organization Unit | ORGUNIT     | Denmark LC                | WLM - All Orgs      |
      | holistic_customer_2 | Password1 | Alerts - All Orgs | 123456789 | Organization Unit | ORGUNIT     | UK LC                     | Open AML Alerts     |
      | holistic_customer_2 | Password1 | Alerts - All Orgs | 123456789 | Organization Unit | ORGUNIT     | Denmark LC                | Open CDD/KYC Alerts |
      | holistic_customer_2 | Password1 | Alerts - All Orgs | 123456789 | Organization Unit | ORGUNIT     | Finland PB                | Open WLM Alerts     |