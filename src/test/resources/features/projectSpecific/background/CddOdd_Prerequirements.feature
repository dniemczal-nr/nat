@all
@cddOdd_Prerequirements

  # Feature file dedicated for sending messages related to package CddOdd. Sometimes there is a test fail,
  # because application doesn't process message before next scenario starts. This feature file's goal is preventing
  # such situations

Feature: CDD ODD - prerequirements

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @cddOdd_dbUpdate
  Scenario Outline: Running db update
    When I run DB update from file: "<fileName>"

    Examples:
      | fileName                                      |
      | DNBPLATMIG-5668.sql                           |
      | DNBPLATMIG-5990_CRR_KYCCountries.sql          |
      | DNBPLATMIG-5990_CRREconomicActivitiesList.sql |
      | DNBPLATMIG-5990_CRRLegalEntities.sql          |

  @DNBPLATMIG-5590_Prerequirements
  Scenario Outline: Validation if list added properly - Database
    When I select all values from "<tableName>" where "<condition>"

    Examples:
      | tableName                        | condition                     |
      #VZ: DNBPLATMIG-5668_Prerequirements and DNBPLATMIG-5593_Prerequirements
      | DNB_CRR_KYC_COUNTRIES            | CODE='VZ'                     |
      | DNB_CRR_ECONOMIC_ACTIVITIES_LIST | RTRIM(LTRIM(CODE)) ='Unknown' |
      | DNB_CRR_LEGAL_ENTITIES           | CODE='UNKNOWN'                |

  @DNBPLATMIG-5590_Prerequirements
  Scenario Outline: Validation if list added properly - GUI - <list>
    When I select menu option: "Scenario Manager - CDD->Shared List Management" to call screen
    And I click on tab with label: "Production"
    And I click on link in row: "1" in field "cell_sys_sm_field_configuration_id" in section name: "Production"
    # + btn to develop list with lists
    And I click element by id: "bInfoListsParentNode"
    And I click element by text: "<list>"
    # reset + btn for the next test
    And I click element by id: "bInfoListsParentNode"
    And I click button with label: "Manage Data"
    And I wait here for several seconds
    Then I see value: "<value>" in field: "shared-list-data-display"
    And I logout from application

    Examples:
      | list                       | value   |
      # VZ: DNBPLATMIG-5668_Prerequirements and DNBPLATMIG-5593_Prerequirements
      | CRR_KYCCountries           | VZ      |
      | CRR_EconomicActivitiesList | Unknown |
      | CRR_LegalEntities          | UNKNOWN |

  @DNBPLATMIG-5517_Prerequirements
  Scenario Outline: Inserting queries into DB - DNB_CRR_SBANKEN_SAR_LIST
    When I run DB update: "INSERT INTO DNB_CRR_SBANKEN_SAR_LIST (CUSTOMER_SOURCE_REF_ID,REPORT_DATE) VALUES ('<CUSTOMER_SOURCE_REF_ID>',TO_DATE('<REPORT_DATE>','<DATE_FORMAT>'))"

    Examples:
      | CUSTOMER_SOURCE_REF_ID | REPORT_DATE | DATE_FORMAT |
      | 650000000X1            | 08-OCT-21   | DD-MON-RR   |
      | 650000000X1            | 01-SEP-20   | DD-MON-RR   |
      | 650000000X1            | 01-01-2015  | DD-MM-YYYY  |
      | 650000000X2            | 01-OCT-22   | DD-MON-RR   |
      | 650000000X2            | 01-OCT-23   | DD-MON-RR   |
      | 123456789XX            | 20-OCT-21   | DD-MON-RR   |

  @DNBPLATMIG-5517_Prerequirements
  Scenario Outline: Inserting queries into DB - DNB_CRR_CONTRIBUTION_WEIGHTS
    When I run DB update: "INSERT INTO DNB_CRR_CONTRIBUTION_WEIGHTS (CHECK_CODE,CHECK_NAME,ORGUNIT_CODE,CUSTOMER_TYPE_CODE,RISK_WEIGHT) VALUES ('<CHECK_CODE>','<CHECK_NAME>','<ORGUNIT_CODE>','<CUSTOMER_TYPE_CODE>',<RISK_WEIGHT>)"

    Examples:
      | CHECK_CODE | CHECK_NAME                        | ORGUNIT_CODE | CUSTOMER_TYPE_CODE | RISK_WEIGHT |
      | SC030      | SC030 Sbanken SAR                 | SHA          | C                  | 1           |
      | SC030      | SC030 Sbanken SAR                 | SHA          | P                  | 1           |
      | SC031      | SC031 Connected Party Sbanken SAR | SHA          | C                  | 1           |
      | SC031      | SC031 Connected Party Sbanken SAR | SHA          | P                  | 1           |

  @DNBPLATMIG-5517_Prerequirements
  Scenario Outline: Inserting queries into DB - DNB_CRR_SBANKEN_SAR_HIT_LIST
    When I run DB update: "Insert into DNB_CRR_SBANKEN_SAR_HIT_LIST (CODE,DESCRIPTION,ORGUNIT_CODE,CUSTOMER_TYPE,RISK_SCORE) values ('<CODE>','<DESCRIPTION>','<ORGUNIT_CODE>','<CUSTOMER_TYPE>',<RISK_SCORE>)"

    Examples:
      | CODE | DESCRIPTION | ORGUNIT_CODE | CUSTOMER_TYPE | RISK_SCORE |
      | Y    | Yes         | SHA          | C             | 50         |
      | Y    | Yes         | SHA          | P             | 70         |
      | N    | No          | SHA          | C             | 0          |
      | N    | No          | SHA          | P             | 0          |

  @DNBPLATMIG-5517_Prerequirements
  Scenario: Refreshing lists
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Scenario Manager - CDD->Refresh" to call screen
    And I click button with label: "List Refresh"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

  @cddOdd_sendMessage
  Scenario Outline: Sending messages
    When I send "<number>" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | number | fileName                                    |
      # CustId: 4716KVH
      | 1      | DNBPLATMIG-4716_CustomerKVH.xml             |
      # CustId: 111048042781
      | 1      | DNBPLATMIG-5211_Basic.xml                   |
      # CustId: 111048042782
      | 1      | DNBPLATMIG-5211_LCGB.xml                    |
      # CustId: 111048042783
      | 1      | DNBPLATMIG-5211_PBGB.xml                    |
      | 1      | DNBPLATMIG-5211_SMGB.xml                    |
      # here only Data Source is relevant
      | 1      | DNBPLATMIG-4463_LCGB.xml                    |
      | 1      | DNBPLATMIG-4463_MAXX.xml                    |
      | 1      | DNBPLATMIG-4463_AMNO.xml                    |
      | 1      | DNBPLATMIG-4463_OTHR.xml                    |
      | 1      | DNBPLATMIG-4463_SMFI.xml                    |
      | 1      | DNBPLATMIG-4463_SMGB.xml                    |
      # CustId: 123456789XX with connected parties
      | 1      | DNBPLATMIG-5517_Customer.xml                |
      # CustId: TESTMAINXX with connected parties
      | 1      | DNBPLATMIG-5668_customerWithConnParties.xml |