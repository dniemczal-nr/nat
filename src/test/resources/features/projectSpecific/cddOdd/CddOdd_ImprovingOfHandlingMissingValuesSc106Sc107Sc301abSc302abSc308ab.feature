@all
@cdd_odd
@P2
@CddOdd_ImproveHandlingOfMissingValuesSc106Sc107Sc301abSc302abSc308ab

Feature: [CDDODD][P2][DNBPLATMIG-5590] Improve handling of missing values SC106 SC107 SC301a SC301b SC302a SC302b SC308a SC308b

    # Prerequirements
    # Procedure adding entry added in the build
    # List refreshments added in prerequirements

    # Test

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
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    And I logout from application

    Examples:
      | custID    | comment                                 |
      | 760105000 | DNBPLATMIG-5590 null corporate customer |

  @DNBPLATMIG-5590_1
  Scenario Outline: Validation after changing values to null
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click element by id: "<id>"
    Then I see line of information with text: "<value>" under scenario with name: "<scenarioName>" on CDD Risk Page
    And I logout from application

    Examples:
      | custID    | id                          | value                     | scenarioName                                         |
      # Geography
      | 760105000 | DNB_CRR_PillarGeoDetailstab | Missing data field input. | SC308a Incorporation in AML risk country (Customer)  |
      | 760105000 | DNB_CRR_PillarGeoDetailstab | Missing data field input. | SC308b Incorporation in Tax Haven country (Customer) |
      # Customer
      | 760105000 | DNB_CRR_PillarCusDetailstab | Missing data field input. | SC106 Entity type                                    |
      | 760105000 | DNB_CRR_PillarCusDetailstab | Missing data field input. | SC107 Industry                                       |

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
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    And I logout from application

    Examples:
      | custID    | comment                                     |
      | 760105000 | DNBPLATMIG-5590 AA XX YY corporate customer |

  @DNBPLATMIG-5590_2
  Scenario Outline: Validation of triggering scenarios after update (AA / XX / YY) and rescoring - Geography Pillar
     # Requirements changed, SC301a and SC301b are disabled see DNBPLATMIG-5799
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    # Geography Pillar
    And I click element by id: "DNB_CRR_Pillar<pillarID>Detailstab"
    Then I see line of information with text: "<value>" under scenario with name: "<scenarioName>" on CDD Risk Page
    And I logout from application

    Examples:
      | custID    | pillarID | value                                                                 | scenarioName                                         |
      # Geography Pillar
      | 760105000 | Geo      | Customer Country of Incorporation: YY not defined in the Shared List. | SC308a Incorporation in AML risk country (Customer)  |
      | 760105000 | Geo      | Customer Country of Incorporation: YY not defined in the Shared List. | SC308b Incorporation in Tax Haven country (Customer) |
      # Customer Pillar
      | 760105000 | Cus      | Legal Entity Code: XX not defined in the Shared List.                 | SC107 Industry                                       |
      | 760105000 | Cus      | Nace CODE: XX not defined in the Shared List.                         | SC106 Entity type                                    |


    # TODO SC302a and SC302b. For that it's necessary to create several methods for configuration management.