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

  @DNBPLATMIG-5593_Prerequirements
  Scenario: Adding VZ list
    When I run DB update from file: "DNBPLATMIG-5668.sql"

  @DNBPLATMIG-5593_Prerequirements
  Scenario: Validation if VZ list added properly - Database
    When I select all values from "DNB_CRR_KYC_COUNTRIES" where "CODE='VZ'"

  @DNBPLATMIG-5593_Prerequirements
  Scenario: Refreshing list
    When I select menu option: "Scenario Manager - CDD->Refresh" to call screen
    And I click button with label: "List Refresh"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

  @DNBPLATMIG-5593_Prerequirements
  Scenario: Validation if VZ list added properly - GUI
    When I select menu option: "Scenario Manager - CDD->Shared List Management" to call screen
    And I click on tab with label: "Production"
    And I click on link in row: "1" in field "cell_sys_sm_field_configuration_id" in section name: "Production"
    # + btn to develop list with lists
    And I click element by id: "bInfoListsParentNode"
    # CRR_KYCCountries
    And I click on link with text: "CRR_KYCCountries"
    # Click to close the list before a next test
    And I click element by id: "bInfoListsParentNode"
    And I click button with label: "Manage Data"
    And I wait here for several seconds
    Then I see value: "VZ" in field: "shared-list-data-display"
    And I logout from application

    # null / null
  @DNBPLATMIG-5593_1
  Scenario Outline: Updating DNB_MAIN_ADDR_COUNTRY and DNB_CONT_ADDR_COUNTRY to null
    When I run DB update: "UPDATE CUSTOMERS SET DNB_MAIN_ADDR_COUNTRY=null, DNB_CONT_ADDR_COUNTRY=null WHERE CUSTOMER_ID='<custID>'"

    Examples:
      | custID     |
      | Newonce921 |

  @DNBPLATMIG-5593_2
  Scenario Outline: Running rescore on the customer
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    Then I see value: "AT Comment" in text field: "COMMENTS"
    And I logout from application

    Examples:
      | custID      |
      | 1111075278A |

  @DNBPLATMIG-5593_1
  Scenario Outline: Validation of triggering scenarios: <scenario> DNB_MAIN_ADDR_COUNTRY and DNB_CONT_ADDR_COUNTRY to null after rescoring
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with label: "Geography (X)"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName" in the table
    And I see value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I see value: "Contact Address: <contactAddress>. Risk Level: <riskLevelContactAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I see value: "Country (code) representing the highest detected risk level is: VZ. The MAX of the contributions <contributionScore> is used." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I logout from application

    Examples:
      | custID      | scenario                                          | mainAddress              | contactAddress           | riskLevelMainAddress | riskLevelContactAddress | contributionScore | rowNo |
      | 1111075278A | SC303a Address in AML risk country Customer       | Missing data field input | Missing data field input | HIGH                 | NA                      | 85.0              | 1     |
      | 1111075278A | SC303b Address in Tax haven risk country Customer | Missing data field input | Missing data field input | HIGH                 | NA                      | 80.0              | 2     |

     # null / 'XX'
  @DNBPLATMIG-5593_2
  Scenario Outline: Updating DNB_MAIN_ADDR_COUNTRY to null and DNB_CONT_ADDR_COUNTRY to XX
    When I run DB update: "UPDATE CUSTOMERS SET DNB_MAIN_ADDR_COUNTRY=null, DNB_CONT_ADDR_COUNTRY='XX' WHERE CUSTOMER_ID='<custID>'"

    Examples:
      | custID     |
      | Newonce921 |

  @DNBPLATMIG-5593_2
  Scenario Outline: Running rescore on the customer
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    Then I see value: "AT Comment" in text field: "COMMENTS"
    And I logout from application

    Examples:
      | custID      |
      | 1111075278A |

  @DNBPLATMIG-5593_2
  Scenario Outline: Validation of triggering scenarios: <scenario> DNB_MAIN_ADDR_COUNTRY to null and DNB_CONT_ADDR_COUNTRY to XX after rescoring
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with label: "Geography (X)"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName" in the table
    And I see value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I see value: "Contact Address: <contactAddress>. Risk Level for code VZ: <riskLevelContactAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I see value: "Country (code) representing the highest detected risk level is: VZ. The MAX of the contributions <contributionScore> is used." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I logout from application

    Examples:
      | custID      | scenario                                          | mainAddress              | contactAddress                    | riskLevelMainAddress | riskLevelContactAddress | contributionScore | rowNo |
      | 1111075278A | SC303a Address in AML risk country Customer       | Missing data field input | XX not defined in the Shared List | HIGH                 | HIGH                    | 85.0              | 1     |
      | 1111075278A | SC303b Address in Tax haven risk country Customer | Missing data field input | XX not defined in the Shared List | HIGH                 | HIGH                    | 80.0              | 2     |

     # 'ZZ' / null
  @DNBPLATMIG-5593_3
  Scenario Outline: Updating DNB_MAIN_ADDR_COUNTRY to ZZ and DNB_CONT_ADDR_COUNTRY to null
    When I run DB update: "UPDATE CUSTOMERS SET DNB_MAIN_ADDR_COUNTRY='ZZ', DNB_CONT_ADDR_COUNTRY=null WHERE CUSTOMER_ID='<custID>'"

    Examples:
      | custID     |
      | Newonce921 |

  @DNBPLATMIG-5593_3
  Scenario Outline: Running rescore on the customer
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    Then I see value: "AT Comment" in text field: "COMMENTS"
    And I logout from application

    Examples:
      | custID      |
      | 1111075278A |

  @DNBPLATMIG-5593_3
  Scenario Outline: Validation of triggering scenarios: <scenario> DNB_MAIN_ADDR_COUNTRY to ZZ and DNB_CONT_ADDR_COUNTRY to null after rescoring
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with label: "Geography (X)"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName" in the table
    And I see value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I see value: "Contact Address: <contactAddress>. Risk Level: <riskLevelContactAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I see value: "Country (code) representing the highest detected risk level is: VZ. The MAX of the contributions <contributionScore> is used." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I logout from application

    Examples:
      | custID      | scenario                                          | mainAddress                       | contactAddress           | riskLevelMainAddress | riskLevelContactAddress | contributionScore | rowNo |
      | 1111075278A | SC303a Address in AML risk country Customer       | ZZ not defined in the Shared List | Missing data field input | HIGH                 | NA                      | 85.0              | 1     |
      | 1111075278A | SC303b Address in Tax haven risk country Customer | ZZ not defined in the Shared List | Missing data field input | HIGH                 | NA                      | 80.0              | 2     |

     # 'ZZ' / 'XX'
  @DNBPLATMIG-5593_4
  Scenario Outline: Updating DNB_MAIN_ADDR_COUNTRY to ZZ and DNB_CONT_ADDR_COUNTRY to XX
    When I run DB update: "UPDATE CUSTOMERS SET DNB_MAIN_ADDR_COUNTRY='ZZ', DNB_CONT_ADDR_COUNTRY='XX' WHERE CUSTOMER_ID='<custID>'"

    Examples:
      | custID     |
      | Newonce921 |

  @DNBPLATMIG-5593_4
  Scenario Outline: Running rescore on the customer
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    And I wait and refresh after rescore
    Then I see value: "AT Comment" in text field: "COMMENTS"
    And I logout from application

    Examples:
      | custID      |
      | 1111075278A |

  @DNBPLATMIG-5593_4
  Scenario Outline: Validation of triggering scenarios: <scenario> DNB_MAIN_ADDR_COUNTRY to ZZ and DNB_CONT_ADDR_COUNTRY to XX after rescoring
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with label: "Geography (X)"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName" in the table
    And I see value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I see value: "Contact Address: <contactAddress>. Risk Level for code VZ: <riskLevelContactAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I see value: "Country (code) representing the highest detected risk level is: VZ. The MAX of the contributions <contributionScore> is used." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Main Address: <mainAddress>. Risk Level for code VZ: <riskLevelMainAddress>." and rowNo: "<rowNo>"
    And I logout from application

    Examples:
      | custID      | scenario                                          | mainAddress                       | contactAddress                    | riskLevelMainAddress | riskLevelContactAddress | contributionScore | rowNo |
      | 1111075278A | SC303a Address in AML risk country Customer       | ZZ not defined in the Shared List | XX not defined in the Shared List | HIGH                 | HIGH                    | 85.0              | 1     |
      | 1111075278A | SC303b Address in Tax haven risk country Customer | ZZ not defined in the Shared List | XX not defined in the Shared List | HIGH                 | HIGH                    | 80.0              | 2     |