@all
@cdd_odd
@P2
@CDDAddCountryCodeToSC107
Feature: [DNBPLATMIG-6625][CCRR] Add country code to SC107 Industry

  Background:
    Given I open environment

  Scenario Outline: Send test messages
    When I log into application by login: "<login>" and password: "<password>"
    And I send "1" number of messages with name: "<message>"
    Then I logout from application

    Examples:
      | login | password | message                               |
      | admin | password | DNBPLATMIG-6625_SC107_NO_customer.xml |
      | admin | password | DNBPLATMIG-6625_SC107_NO_Music.xml    |
      | admin | password | DNBPLATMIG-6625_SC107_NO_Empty.xml    |

  Scenario Outline: Initial test with valid business type
    When I log into application by login: "<login>" and password: "<password>"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "<customerId>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section id: "EIM_ListCustomersMatching"
    And I click on tab with label: "CDD Risk"
    When I click on tab with label: "Customer (X)"
    Then I see value: "SC107 Industry" in field: "CDD_ContributionCheckName_1" in the table
    And I see value: "<score>" in field: "cell_DNB_CRR_OriginalScore" in the table
    And I see value: "<value>" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "<first_value>" and rowNo: "1"

    Examples:
      | login | password | customerId  | score | value                      | first_value                      |
      | admin | password | 65X00000XY1 | 85    | Country: ANY (Any Country) | The customer is registered with: |

  Scenario Outline: Initial test with in-valid and missing business type
    When I log into application by login: "<login>" and password: "<password>"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "<customerId>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section id: "EIM_ListCustomersMatching"
    And I click on tab with label: "CDD Risk"
    When I click on tab with label: "Customer (X)"
    Then I see value: "SC107 Industry" in field: "CDD_ContributionCheckName_1" in the table
    And I see value: "<score>" in field: "cell_DNB_CRR_OriginalScore" in the table
    And I see value: "<value>" in field: "cell_CDD_ContributionInfo_1" in the table

    Examples:
      | login | password | customerId  | score | value                                           |
      | admin | password | 77X00000XY1 | 85    | Nace CODE: MUSIC not defined in the Shared List |
      | admin | password | 88X00000XY1 | 85    | Missing data field input                        |

  Scenario: DB update and list refresh
    When I run DB update: "insert into DNB_CRR_ECONOMIC_ACTIVITIES_LIST(CODE,DESCRIPTION,RISK_INDUSTRIES,SEGMENT,ORGUNIT_CODE,CUSTOMER_PROSPECT,RISK_LEVEL,RISK_SCORE,DELETED,COUNTRY_CODE) values ('24530','Casting of light metals','Manufacturing excluding manufacturing of weapons and ammunition','Manufacturing','SHA','P','INCREASED',50,'N','NO')"
    And I run DB update: "insert into DNB_CRR_ECONOMIC_ACTIVITIES_LIST(CODE,DESCRIPTION,RISK_INDUSTRIES,SEGMENT,ORGUNIT_CODE,CUSTOMER_PROSPECT,RISK_LEVEL,RISK_SCORE,DELETED,COUNTRY_CODE) values ('24530','Casting of light metals','Manufacturing excluding manufacturing of weapons and ammunition','Manufacturing','SHA','C','INCREASED',60,'N','NO')"
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Scenario Manager - CDD->Refresh" to call screen
    And I click button with label: "List Refresh"
    And I wait here for: "30" seconds
    Then I logout from application

  Scenario Outline: Secondary test with valid business type
    When I log into application by login: "<login>" and password: "<password>"
    And I unlock all entities
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "<customerId>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section id: "EIM_ListCustomersMatching"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-6625"
    And I wait and refresh after rescore, check value with name: "DNBPLATMIG-6625"
    When I click on tab with label: "Customer (X)"
    Then I see value: "SC107 Industry" in field: "CDD_ContributionCheckName_1" in the table
    And I see value: "<score>" in field: "cell_DNB_CRR_OriginalScore" in the table
    And I see value: "<value>" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "<first_value>" and rowNo: "1"

    Examples:
      | login | password | customerId  | score | value                | first_value                      |
      | admin | password | 65X00000XY1 | 85    | Country: NO (Norway) | The customer is registered with: |

  Scenario Outline: Secondary test with in-valid and missing business type
    When I log into application by login: "<login>" and password: "<password>"
    And I unlock all entities
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "<customerId>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section id: "EIM_ListCustomersMatching"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer with specified comment: "DNBPLATMIG-6625"
    And I wait and refresh after rescore, check value with name: "DNBPLATMIG-6625"
    When I click on tab with label: "Customer (X)"
    Then I see value: "SC107 Industry" in field: "CDD_ContributionCheckName_1" in the table
    And I see value: "<score>" in field: "cell_DNB_CRR_OriginalScore" in the table
    And I see value: "<value>" in field: "cell_CDD_ContributionInfo_1" in the table

    Examples:
      | login | password | customerId  | score | value                                           |
      | admin | password | 77X00000XY1 | 85    | Nace CODE: MUSIC not defined in the Shared List |
      | admin | password | 88X00000XY1 | 85    | Missing data field input                        |