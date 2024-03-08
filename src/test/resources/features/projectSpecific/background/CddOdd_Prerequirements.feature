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
  Scenario: Refreshing list
    When I select menu option: "Scenario Manager - CDD->Refresh" to call screen
    And I click button with label: "List Refresh"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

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
      | 1      | DNBPLATMIG-4463_PBDE.xml                    |
      | 1      | DNBPLATMIG-4463_PBSE.xml                    |
      | 1      | DNBPLATMIG-4463_SMDE.xml                    |
      | 1      | DNBPLATMIG-4463_SMSE.xml                    |
      | 1      | DNBPLATMIG-4463_AMNO.xml                    |
      | 1      | DNBPLATMIG-4463_OTHR.xml                    |
      | 1      | DNBPLATMIG-4463_PBFI.xml                    |
      | 1      | DNBPLATMIG-4463_SMFI.xml                    |
      | 1      | DNBPLATMIG-4463_SMGB.xml                    |
      # CustId: 123456789XX with connected parties
      | 1      | DNBPLATMIG-5517_Customer.xml                |
      # CustId: TESTMAINXX with connected parties
      | 1      | DNBPLATMIG-5668_customerWithConnParties.xml |