@all
@cdd_odd
@P2
@CddOdd_ImproveHandlingOfMissingValuesSc106Sc107Sc301abSc302abSc308ab

Feature: [CDDODD][P2][DNBPLATMIG-5590] Improve handling of missing values SC106 SC107 SC301a SC301b SC302a SC302b SC308a SC308b

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

    # Prerequirements
    # Procedure adding entry added in the build

  @DNBPLATMIG-5590_Prerequirements
  Scenario Outline: Adding lists
    When I run DB update from file: "<file>"

    Examples:
      | file                                          |
      | DNBPLATMIG-5990_CRR_KYCCountries.sql          |
      | DNBPLATMIG-5990_CRREconomicActivitiesList.sql |
      | DNBPLATMIG-5990_CRRLegalEntities.sql          |

  @DNBPLATMIG-5590_Prerequirements
  Scenario Outline: Validation if list added properly - Database
    When I select all values from "<tableName>" where "<condition>"

    Examples:
      | tableName                        | condition                     |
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
      | CRR_KYCCountries           | VZ      |
      | CRR_EconomicActivitiesList | Unknown |
      | CRR_LegalEntities          | UNKNOWN |

  @DNBPLATMIG-5590_Prerequirements
  Scenario: Refreshing list
    When I select menu option: "Scenario Manager - CDD->Refresh" to call screen
    And I click button with label: "List Refresh"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

    # Test

  @DNBPLATMIG-5590
  Scenario Outline: Initial rescoring
    # When first entering customer, rescoring in not performed, so scenarios are not visible.
    # That's why initial rescoring is needed.
    When I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    And I logout from application

    Examples:
      | custID    | comment                           |
      | 760105000 | DNBPLATMIG-5590 initial rescoring |

  @DNBPLATMIG-5590
  Scenario Outline: Validation if needed scenarios are present in the customer CDD Risk tab
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click element by id: "<id>"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName" in the table
    And I logout from application

    Examples:
      | custID    | id                          | scenario                                                 |
      # Geography
      | 760105000 | DNB_CRR_PillarGeoDetailstab | SC308a Incorporation in AML risk country (Customer)      |
      | 760105000 | DNB_CRR_PillarGeoDetailstab | SC308b Incorporation in Tax Haven country (Customer)     |
      | 760105000 | DNB_CRR_PillarGeoDetailstab | SC301a Business Location in AML risk country (Customer)  |
      | 760105000 | DNB_CRR_PillarGeoDetailstab | SC301b Business Location in Tax Haven country (Customer) |
      # Customer
      | 760105000 | DNB_CRR_PillarCusDetailstab | SC106 Entity type                                        |
      | 760105000 | DNB_CRR_PillarCusDetailstab | SC107 Industry                                           |

    # Corporate customer null

  @DNBPLATMIG-5590_1
  Scenario Outline: Update queries for corporate customer
    When I run DB update: "UPDATE CUSTOMERS SET <fieldName>=null WHERE CUSTOMER_ID='<custID>'"

    Examples:
      | fieldName                     | custID    |
      | DNB_LEGAL_ENTITY_TYPE         | 760105000 |
      | BUSINESS_TYPE                 | 760105000 |
      | DNB_PRIMARY_BUSINESS_LOCATION | 760105000 |
      | INCORPORATION_COUNTRY_CODE    | 760105000 |

  @DNBPLATMIG-5590_1
  Scenario Outline: Rescoring corporate customer after update to null
    When I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    And I logout from application

    Examples:
      | custID    | comment                                 |
      | 760105000 | DNBPLATMIG-5590 null corporate customer |

  @DNBPLATMIG-5590_1
  Scenario Outline: Validation after changing values to null
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click element by id: "<id>"
    Then I see value: "<value>" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "<value>" and rowNo: "<firstRow>"
    And I see value: "<value>" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "<value>" and rowNo: "<secondRow>"
    And I logout from application

    Examples:
      | custID    | id                          | value                     | firstRow | secondRow |
      # Geography
      | 760105000 | DNB_CRR_PillarGeoDetailstab | Missing data field input. | 1        | 2         |
      | 760105000 | DNB_CRR_PillarGeoDetailstab | Missing data field input. | 3        | 4         |
      # Customer
      | 760105000 | DNB_CRR_PillarCusDetailstab | Missing data field input. | 1        | 2         |

    # Corporate customer AA / XX / YY

  @DNBPLATMIG-5590_2
  Scenario Outline: Update queries for corporate customer
    When I run DB update: "UPDATE CUSTOMERS SET <fieldName>='<value>' WHERE CUSTOMER_ID='<custID>'"

    Examples:
      | fieldName                     | value | custID    |
      | DNB_LEGAL_ENTITY_TYPE         | XX    | 760105000 |
      | BUSINESS_TYPE                 | XX    | 760105000 |
      # Overriden by DNBPLATMIG-5845; ZZ is now equal to null, so should be used different code as invalid country code
      | DNB_PRIMARY_BUSINESS_LOCATION | AA    | 760105000 |
      | INCORPORATION_COUNTRY_CODE    | YY    | 760105000 |

  @DNBPLATMIG-5590_2
  Scenario Outline: Rescoring corporate customer after update to AB / XX / YY
    When I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    And I logout from application

    Examples:
      | custID    | comment                                     |
      | 760105000 | DNBPLATMIG-5590 AA XX YY corporate customer |

  @DNBPLATMIG-5590_2
  Scenario Outline: Validation of triggering scenarios after update (AA / XX / YY) and rescoring - Geography Pillar
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    # Geography Pillar
    And I click element by id: "DNB_CRR_PillarGeoDetailstab"
    Then I see value: "<value>" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "<value>" and rowNo: "1"
    And I see value: "<value>" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "<value>" and rowNo: "2"
    And I logout from application

    Examples:
      | custID    | value                                                                         |
      #  SC301a and SC301b
      | 760105000 | Customer Business Location (main address): AA not defined in the Shared List. |
      #  SC308a and SC309b
      | 760105000 | Customer Country of Incorporation: YY not defined in the Shared List.         |


  @DNBPLATMIG-5590_2
  Scenario Outline: Validation of triggering scenarios after update (AA / XX / YY) and rescoring - Customer Pillar
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    # Customer Pillar
    And I click element by id: "DNB_CRR_PillarCusDetailstab"
    Then I see value: "Legal Entity Code: XX not defined in the Shared List." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Legal Entity Code: XX not defined in the Shared List." and rowNo: "1"
    And I see value: "Nace CODE: XX not defined in the Shared List." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Nace CODE: XX not defined in the Shared List." and rowNo: "1"
    And I logout from application

    Examples:
      | custID    |
      # Customer SC106 and SC107
      | 760105000 |

    # TODO SC302a and SC302b. For that it's necessary to create several methods for configuration management.