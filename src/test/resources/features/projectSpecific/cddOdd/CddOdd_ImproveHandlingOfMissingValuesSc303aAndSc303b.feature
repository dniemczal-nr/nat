@all
@cdd_odd
@P2
@CddOdd_ImproveHandlingOfMissingValuesSc303aAndSc303b

Feature: [CDDODD][P2][DNBPLATMIG-5593] Improve handling of missing values SC303a SC303b

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  # Prerequirements
    # Procedure adding entry added in the build
  # Adding VZ list running in prerequirements

    # null / null
  @DNBPLATMIG-5593_1
  Scenario Outline: Updating DNB_MAIN_ADDR_COUNTRY and DNB_CONT_ADDR_COUNTRY to null
    When I run DB update: "UPDATE CUSTOMERS SET DNB_MAIN_ADDR_COUNTRY=null, DNB_CONT_ADDR_COUNTRY=null WHERE CUSTOMER_ID='<custID>'"

    Examples:
      | custID        |
      | AMNO123456789 |

  @DNBPLATMIG-5593_2
  Scenario Outline: Running rescore on the customer
    When I go to Customer with id: "<custID>" and org unit: "<orgUnit>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    And I logout from application

    Examples:
      | custID    | orgUnit                 | comment                   |
      | 123456789 | Norway Asset Management | DNBPLATMIG-5593 null null |

    # Overwritten by DNBPLATMIG-5845
  @DNBPLATMIG-5593_1
  Scenario Outline: Validation of triggering scenarios: <scenario> DNB_MAIN_ADDR_COUNTRY and DNB_CONT_ADDR_COUNTRY to null after rescoring
    When I go to Customer with id: "<custID>" and org unit: "<orgUnit>"
    And I click on tab with label: "CDD Risk"
    #Geography tab
    And I click element by id: "DNB_CRR_PillarGeoDetailstab"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName" in the table
    And I see value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>" and rowNo: "<rowNo>"
    And I see value: "Contact Address: <mainAddress>. Risk Level: NA." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>" and rowNo: "<rowNo>"
    And I logout from application

    Examples:
      | custID    | orgUnit                 | scenario                                          | mainAddress              | riskLevelMainAddress | rowNo |
      | 123456789 | Norway Asset Management | SC303a Address in AML risk country Customer       | Missing data field input | HIGH                 | 1     |
      | 123456789 | Norway Asset Management | SC303b Address in Tax haven risk country Customer | Missing data field input | HIGH                 | 2     |

     # null / 'XX'
  @DNBPLATMIG-5593_2
  Scenario Outline: Updating DNB_MAIN_ADDR_COUNTRY to null and DNB_CONT_ADDR_COUNTRY to XX
    When I run DB update: "UPDATE CUSTOMERS SET DNB_MAIN_ADDR_COUNTRY=null, DNB_CONT_ADDR_COUNTRY='XX' WHERE CUSTOMER_ID='<custID>'"

    Examples:
      | custID        |
      | AMNO123456789 |

  @DNBPLATMIG-5593_2
  Scenario Outline: Running rescore on the customer
    When I go to Customer with id: "<custID>" and org unit: "<orgUnit>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    And I logout from application

    Examples:
      | custID    | orgUnit                 | comment                 |
      | 123456789 | Norway Asset Management | DNBPLATMIG-5593 null XX |

  @DNBPLATMIG-5593_2
  Scenario Outline: Validation of triggering scenarios: <scenario> DNB_MAIN_ADDR_COUNTRY to null and DNB_CONT_ADDR_COUNTRY to XX after rescoring
    When I go to Customer with id: "<custID>" and org unit: "<orgUnit>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with label: "Geography (X)"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName" in the table
    And I see value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I see value: "Contact Address: <contactAddress>. Risk Level for code VZ: <riskLevelContactAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I see value: "Country (code) representing the highest detected risk level is: VZ. The MAX of the contributions <contributionScore> is used." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I logout from application

    Examples:
      | custID    | orgUnit                 | scenario                                          | mainAddress              | contactAddress                    | riskLevelMainAddress | riskLevelContactAddress | contributionScore | rowNo |
      | 123456789 | Norway Asset Management | SC303a Address in AML risk country Customer       | Missing data field input | XX not defined in the Shared List | HIGH                 | HIGH                    | 85.0              | 1     |
      | 123456789 | Norway Asset Management | SC303b Address in Tax haven risk country Customer | Missing data field input | XX not defined in the Shared List | HIGH                 | HIGH                    | 80.0              | 2     |

     # 'ZZ' / null
  # Overwritten by DNBPLATMIG-5845
  @DNBPLATMIG-5593_3
  Scenario Outline: Updating DNB_MAIN_ADDR_COUNTRY to ZZ and DNB_CONT_ADDR_COUNTRY to null
    When I run DB update: "UPDATE CUSTOMERS SET DNB_MAIN_ADDR_COUNTRY='ZZ', DNB_CONT_ADDR_COUNTRY=null WHERE CUSTOMER_ID='<custID>'"

    Examples:
      | custID        |
      | AMNO123456789 |

  @DNBPLATMIG-5593_3
  Scenario Outline: Running rescore on the customer
    When I go to Customer with id: "<custID>" and org unit: "<orgUnit>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    And I logout from application

    Examples:
      | custID    | orgUnit                 | comment                 |
      | 123456789 | Norway Asset Management | DNBPLATMIG-5593 ZZ null |

  @DNBPLATMIG-5593_3
  Scenario Outline: Validation of triggering scenarios: <scenario> DNB_MAIN_ADDR_COUNTRY and DNB_CONT_ADDR_COUNTRY to null after rescoring
    When I go to Customer with id: "<custID>" and org unit: "<orgUnit>"
    And I click on tab with label: "CDD Risk"
    #Geography tab
    And I click element by id: "DNB_CRR_PillarGeoDetailstab"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName" in the table
    And I see value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>" and rowNo: "<rowNo>"
    And I see value: "Contact Address: <mainAddress>. Risk Level: NA." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>" and rowNo: "<rowNo>"
    And I see value: "Country (code) representing the highest detected risk level is: VZ. The MAX of the contributions <contributionScore> is used." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I logout from application

    Examples:
      | custID    | orgUnit                 | scenario                                          | mainAddress              | riskLevelMainAddress | contributionScore | rowNo |
      | 123456789 | Norway Asset Management | SC303a Address in AML risk country Customer       | Missing data field input | HIGH                 | 85.0              | 1     |
      | 123456789 | Norway Asset Management | SC303b Address in Tax haven risk country Customer | Missing data field input | HIGH                 | 80.0              | 2     |

     # 'AA' / 'XX'
  # Overwritten by DNBPLATMIG-5845
   # In the original ticket was 'ZZ' but it's now equal to null, so code AA is used to check the same functionality
  # see DNBPLATMIG-5845
  @DNBPLATMIG-5593_4
  Scenario Outline: Updating DNB_MAIN_ADDR_COUNTRY to ZZ and DNB_CONT_ADDR_COUNTRY to XX
    When I run DB update: "UPDATE CUSTOMERS SET DNB_MAIN_ADDR_COUNTRY='AA', DNB_CONT_ADDR_COUNTRY='XX' WHERE CUSTOMER_ID='<custID>'"

    Examples:
      | custID        |
      | AMNO123456789 |

  @DNBPLATMIG-5593_4
  Scenario Outline: Running rescore on the customer
    When I go to Customer with id: "<custID>" and org unit: "<orgUnit>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    And I logout from application

    Examples:
      | custID    | orgUnit                 | comment               |
      | 123456789 | Norway Asset Management | DNBPLATMIG-5593 ZZ XX |

  @DNBPLATMIG-5593_4
  Scenario Outline: Validation of triggering scenarios: <scenario> DNB_MAIN_ADDR_COUNTRY to null and DNB_CONT_ADDR_COUNTRY to XX after rescoring
    When I go to Customer with id: "<custID>" and org unit: "<orgUnit>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with label: "Geography (X)"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName" in the table
    And I see value: "Main Address: AA <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: AA <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I see value: "Contact Address: XX <contactAddress>. Risk Level for code VZ: <riskLevelContactAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: AA <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I see value: "Country (code) representing the highest detected risk level is: VZ. The MAX of the contributions <contributionScore> is used." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: AA <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I logout from application

    Examples:
      | custID    | orgUnit                 | scenario                                          | mainAddress                    | contactAddress                    | riskLevelMainAddress | riskLevelContactAddress | contributionScore | rowNo |
      | 123456789 | Norway Asset Management | SC303a Address in AML risk country Customer       | not defined in the Shared List | XX not defined in the Shared List | HIGH                 | HIGH                    | 85.0              | 1     |
      | 123456789 | Norway Asset Management | SC303b Address in Tax haven risk country Customer | not defined in the Shared List | XX not defined in the Shared List | HIGH                 | HIGH                    | 80.0              | 2     |
