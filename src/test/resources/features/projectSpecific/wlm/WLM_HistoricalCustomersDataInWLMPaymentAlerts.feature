@all
@screen
@P2
@WLM_HistoricalCustomersDataInWLMPaymentAlerts
Feature: [DNBPLATMIG-4777][WLM] Historical Customers data in WLM Payment Alerts

  Background:
    Given I open environment

  @DNBPLATMIG-4777
  Scenario Outline: Send test messages
    When I log into application by login: "<login>" and password: "<password>"
    And I send "1" number of messages with name: "<messageName>"
    And I logout from application

    Examples:
      | login | password | messageName                       |
      | admin | password | DNBPLATMIG-4777_TestCustomer1.xml |
      | admin | password | DNBPLATMIG-4777_TestCustomer2.xml |
      | admin | password | DNBPLATMIG-4777_TestCustomer3.xml |

  @DNBPLATMIG-4777
  Scenario Outline: Database updates 1
    When I run DB update: "INSERT INTO ACCOUNTS (ACCOUNT_ID, ACCOUNT_SOURCE_UNIQUE_ID, ACCOUNT_SOURCE_REF_ID, ACCOUNT_NAME, PRIMARY_CUSTOMER_ID, ACCOUNT_STATUS_CODE, CURRENCY_CODE,BRANCH_ID,RELATIONSHIP_MGR_ID,PRODUCT_SOURCE_TYPE_CODE,ORG_UNIT_CODE, ORG_UNIT_ID) VALUES (<ACCOUNT_ID>, <ACCOUNT_SOURCE_UNIQUE_ID>, <ACCOUNT_SOURCE_REF_ID>, <ACCOUNT_NAME>, <PRIMARY_CUSTOMER_ID>, <ACCOUNT_STATUS_CODE>, <CURRENCY_CODE>,<BRANCH_ID>,<RELATIONSHIP_MGR_ID>,<PRODUCT_SOURCE_TYPE_CODE>,<ORG_UNIT_CODE>, <ORG_UNIT_ID>)"
    Examples:
      | ACCOUNT_ID            | ACCOUNT_SOURCE_UNIQUE_ID | ACCOUNT_SOURCE_REF_ID | ACCOUNT_NAME          | PRIMARY_CUSTOMER_ID | ACCOUNT_STATUS_CODE | CURRENCY_CODE | BRANCH_ID | RELATIONSHIP_MGR_ID | PRODUCT_SOURCE_TYPE_CODE | ORG_UNIT_CODE | ORG_UNIT_ID                                                     |
      | 'ACCTEST-DNGB-34567'  | 'ACCTEST-DNGB-34567'     | 'REFACCTESTDNGB34567' | 'Midoriya Izuku DNGB' | 'DNGB34567'         | 'ACTIVE'            | 'USD'         | '11'      | '4'                 | '13'                     | 'DNGB'        | (SELECT ID FROM ORGANIZATION_UNITS WHERE ORGUNIT_CODE = 'DNGB') |
      | 'ACCTEST-DNGB2-34567' | 'ACCTEST-DNGB2-34567'    | 'REFACCTESTDNGB34567' | 'Midoriya Izuku DNNO' | 'DNNO34567'         | 'ACTIVE'            | 'USD'         | '11'      | '4'                 | '13'                     | 'DNNO'        | (SELECT ID FROM ORGANIZATION_UNITS WHERE ORGUNIT_CODE = 'DNNO') |
      | 'ACCTEST-DNGB3-34567' | 'ACCTEST-DNGB3-34567'    | 'REFACCTESTDNGB34567' | 'Midoriya Izuku PBNO' | 'PBNO34567'         | 'ACTIVE'            | 'USD'         | '11'      | '4'                 | '13'                     | 'PBNO'        | (SELECT ID FROM ORGANIZATION_UNITS WHERE ORGUNIT_CODE = 'PBNO') |

  @DNBPLATMIG-4777
  Scenario Outline: Database updates 2
    When I run DB update: "INSERT INTO CUSTOMER_ACCOUNT_LINK (ACCOUNT_ID, CUSTOMER_ID, CUSTOMER_ROLE) VALUES (<ACCOUNT_ID>, <CUSTOMER_ID>, <CUSTOMER_ROLE>)"

    Examples:
      | ACCOUNT_ID           | CUSTOMER_ID | CUSTOMER_ROLE |
      | 'ACCTEST-DNGB-34567' | 'DNGB34567' | 'MAIN'        |
      | 'ACCTEST-DNGB-34567' | 'DNNO34567' | 'MAIN'        |
      | 'ACCTEST-DNGB-34567' | 'PBNO34567' | 'MAIN'        |

  @DNBPLATMIG-4777
  Scenario Outline: Send test messages
    When I log into application by login: "<login>" and password: "<password>"
    And I send "3" number of messages with name: "<messageName>"
    And I logout from application

    Examples:
      | login | password | messageName                   |
      | admin | password | DNBPLATMIG-4777_TestAlert.xml |

  @DNBPLATMIG-4777
  Scenario: Generic View
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "34567" to text field: "Alerts.CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    Then I see "6" rows in table with ID: "EIM_AlertsSearchResults_interactiveListTable_wrapper"
    When I enter value: "midoriya izuku%" to text field: "AllAlerts.CUSTOMER_NAME"
    Then I see "6" rows in table with ID: "EIM_AlertsSearchResults_interactiveListTable_wrapper"

  @DNBPLATMIG-4777
  Scenario: Watch List Manager View
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "34567" to text field: "allWlmAlerts.SUBJECT_ID"
    And I click button with label: "Search"
    Then I see "5" rows in table with ID: "WLM_AlertsSearchResults_interactiveListTable"
    When I am clearing search criteria on All Alerts Page
    And I select current date to
    And I enter value: "midoriya izuku%" to text field: "allWlmAlerts.SUBJECT_NAME"
    And I click button with label: "Search"
    Then I see "5" rows in table with ID: "WLM_AlertsSearchResults_interactiveListTable"

  @DNBPLATMIG-4777
  Scenario: Alert Details
    When I log into application by login: "admin" and password: "password"
    And I search for alert details related to message "DS_MJ"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    Then I see value: "Multiple customers have been detected, please check a Customer Details column" in field: "cell_WLM_DNB_MessageDetailsCustNo" in the table

  @DNBPLATMIG-4777
    Scenario: Customer Details
      When I log into application by login: "admin" and password: "password"
      And I go to Customer with id: "34567"
      And I click on tab with label: "Alerts"
      And I enter value: "WLM - Filtering Transactions" to filter field: "Type/Sub-Type"
      Then I see "3" rows in table with ID: "EIM_CustomerAlerts_AllAlerts_interactiveListTable_wrapper"
      When I click on tab with label: "Open WLM Alerts"
      And I enter value: "WLM - Filtering Transactions" to filter field: "Type/Sub-Type"
      Then I see "3" rows in table with ID: "WLM_CustomerAlerts_EinInt_v46_interactiveListTable_wrapper"