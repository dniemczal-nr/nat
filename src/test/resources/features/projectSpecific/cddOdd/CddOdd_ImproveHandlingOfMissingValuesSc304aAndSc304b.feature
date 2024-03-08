@all
@cdd_odd
@P2
@CddOdd_ImproveHandlingOfMissingValuesSc304aAndSc304b

Feature: [CDDODD][P2][DNBPLATMIG-5668] Improve handling of missing values SC304a SC304b

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"
    
    # Prerequirements
    # Procedure adding entry added in the build
    # msg sent in prerequirements
    # Adding VZ list running in prerequirements
    # List refreshment added in prerequirements
    
    # Test
    # Validation of elements directly after sending message

  @DNBPLATMIG-5668_1
  Scenario Outline: Validation of triggering scenarios: <scenario> <connPartyId>
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with label: "Geography (X)"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName" in the table
    And I see value: "Contact Person / Disponent main address & contact address:" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Contact Person / Disponent main address & contact address:" and rowNo: "<rowNo>"
    And I see value: "<role> Id: <connPartyId>, <role> Name: <connPartyName>, Role Name(s): <roleName>" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Contact Person / Disponent main address & contact address:" and rowNo: "<rowNo>"
    And I see value: "Main Address: <mainAddress>. Risk Level: <riskLevelMainAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Contact Person / Disponent main address & contact address:" and rowNo: "<rowNo>"
    And I see value: "Contact Address: <contactAddress>. Risk Level: <riskLevelContactAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Contact Person / Disponent main address & contact address:" and rowNo: "<rowNo>"
    And I logout from application

    Examples:
      | custID     | scenario                                                     | connPartyId | role | connPartyName        | roleName       | mainAddress | contactAddress | riskLevelMainAddress | riskLevelContactAddress | rowNo |
      | TESTMAINXX | SC304a Address in a AML Country Contact Person Disponent     | TESTC001XX  | CU   | Bronislaw KOMOROWSKI | The settlor    | Belize      | Syria          | STANDARD             | HIGH                    | 1     |
      | TESTMAINXX | SC304a Address in a AML Country Contact Person Disponent     | TESTCP02XX  | CP   | Teddy KOMOROWSKI     | The trustee(s) | Sweden      | Cayman Islands | LOW                  | HIGH                    | 1     |
      | TESTMAINXX | SC304b Address in Tax Haven country Contact Person Disponent | TESTC001XX  | CU   | Bronislaw KOMOROWSKI | The settlor    | Belize      | Syria          | HIGH                 | LOW                     | 2     |
      | TESTMAINXX | SC304b Address in Tax Haven country Contact Person Disponent | TESTCP02XX  | CP   | Teddy KOMOROWSKI     | The trustee(s) | Sweden      | Cayman Islands | LOW                  | HIGH                    | 2     |

  @DNBPLATMIG-5668_1
  Scenario Outline: Validation of correct risk levels: <scenario> <riskLevel>
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with label: "Geography (X)"
    Then I see value: "Country (code) representing the highest detected risk level is: <riskLevel>. The MAX of the contributions 85.0 is used." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Contact Person / Disponent main address & contact address:" and rowNo: "<rowNo>"
    And I logout from application

    Examples:
      | custID     | riskLevel | rowNo |
      | TESTMAINXX | KY, SY    | 1     |
      | TESTMAINXX | BZ, KY    | 2     |

    # Validation of elements directly after update address of connParty to null

  @DNBPLATMIG-5668_2
  Scenario Outline: Updating address of the second connected party to null
    When I run DB update: "UPDATE CUSTOMERS SET DNB_MAIN_ADDR_COUNTRY=null, DNB_CONT_ADDR_COUNTRY=null WHERE CUSTOMER_ID='<custID>'"
    Examples:
      | custID         |
      | LCNOTESTCP02XX |

  @DNBPLATMIG-5668_2
  Scenario Outline: Running rescore on the customer
    When I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    And I logout from application

    Examples:
      | custID     | comment                   |
      | TESTMAINXX | DNBPLATMIG-5668 null null |

  @DNBPLATMIG-5668_2
  Scenario Outline: Validation of triggering scenarios: <scenario> <connPartyId> after update (null) and rescoring
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with label: "Geography (X)"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName" in the table
    And I see value: "Contact Person / Disponent main address & contact address:" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Contact Person / Disponent main address & contact address:" and rowNo: "<rowNo>"
    And I see value: "<role> Id: <connPartyId>, <role> Name: <connPartyName>, Role Name(s): <roleName>" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Contact Person / Disponent main address & contact address:" and rowNo: "<rowNo>"
    And I see value: "Main Address: <mainAddress>. Risk Level: <riskLevelMainAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Contact Person / Disponent main address & contact address:" and rowNo: "<rowNo>"
    And I see value: "Contact Address: <contactAddress>. Risk Level: <riskLevelContactAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Contact Person / Disponent main address & contact address:" and rowNo: "<rowNo>"
    And I logout from application

    Examples:
      | custID     | scenario                                                     | connPartyId | role | connPartyName        | roleName       | mainAddress              | contactAddress           | riskLevelMainAddress | riskLevelContactAddress | rowNo |
      | TESTMAINXX | SC304a Address in a AML Country Contact Person Disponent     | TESTC001XX  | CU   | Bronislaw KOMOROWSKI | The settlor    | Belize                   | Syria                    | STANDARD             | HIGH                    | 1     |
      | TESTMAINXX | SC304a Address in a AML Country Contact Person Disponent     | TESTCP02XX  | CP   | Teddy KOMOROWSKI     | The trustee(s) | Missing data field input | Missing data field input | NA                   | NA                      | 1     |
      | TESTMAINXX | SC304b Address in Tax Haven country Contact Person Disponent | TESTC001XX  | CU   | Bronislaw KOMOROWSKI | The settlor    | Belize                   | Syria                    | HIGH                 | LOW                     | 2     |
      | TESTMAINXX | SC304b Address in Tax Haven country Contact Person Disponent | TESTCP02XX  | CP   | Teddy KOMOROWSKI     | The trustee(s) | Missing data field input | Missing data field input | NA                   | NA                      | 2     |

  @DNBPLATMIG-5668_2
  Scenario Outline: Validation of correct risk levels: <riskLevel> after update (null) and rescoring
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with label: "Geography (X)"
    Then I see value: "Country (code) representing the highest detected risk level is: <riskLevel>. The MAX of the contributions 85.0 is used." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Contact Person / Disponent main address & contact address:" and rowNo: "<rowNo>"
    And I logout from application

    Examples:
      | custID     | riskLevel | rowNo |
      | TESTMAINXX | SY        | 1     |
      | TESTMAINXX | BZ        | 2     |

    # Validation of elements directly after update DNB_CONT_ADDR_COUNTRY to 'XX'

  @DNBPLATMIG-5668_3
  Scenario Outline: Updating country of the second connected party to XX
    When I run DB update: "UPDATE CUSTOMERS SET DNB_MAIN_ADDR_COUNTRY=null, DNB_CONT_ADDR_COUNTRY='XX' WHERE CUSTOMER_ID='<custID>'"

    Examples:
      | custID         |
      | LCNOTESTCP02XX |

  @DNBPLATMIG-5668_3
  Scenario Outline: Running rescore on the customer
    When I go to Customer with id: "<custID>"
    And I run rescore on current customer with specified comment: "<comment>"
    Then I wait and refresh after rescore, check value with name: "<comment>"
    And I logout from application

    Examples:
      | custID     | comment                 |
      | TESTMAINXX | DNBPLATMIG-5668 null XX |

  @DNBPLATMIG-5668_3
  Scenario Outline: Validation of triggering scenarios: <scenario> <connPartyId> after update country to XX and rescoring
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with label: "Geography (X)"
    Then I see value: "<scenario>" in field: "cell_CDD_ContributionCheckName" in the table
    And I see value: "Contact Person / Disponent main address & contact address:" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Contact Person / Disponent main address & contact address:" and rowNo: "<rowNo>"
    And I see value: "<role> Id: <connPartyId>, <role> Name: <connPartyName>, Role Name(s): <roleName>" in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Contact Person / Disponent main address & contact address:" and rowNo: "<rowNo>"
    And I see value: "Main Address: <mainAddress>. Risk Level: <riskLevelMainAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Contact Person / Disponent main address & contact address:" and rowNo: "<rowNo>"
    And I see value: "Contact Address: <contactAddress>. Risk Level: <riskLevelContactAddress>." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Contact Person / Disponent main address & contact address:" and rowNo: "<rowNo>"
    And I logout from application

    Examples:
      | custID     | scenario                                                     | connPartyId | role | connPartyName        | roleName       | mainAddress              | contactAddress                    | riskLevelMainAddress | riskLevelContactAddress | rowNo |
      | TESTMAINXX | SC304a Address in a AML Country Contact Person Disponent     | TESTC001XX  | CU   | Bronislaw KOMOROWSKI | The settlor    | Belize                   | Syria                             | STANDARD             | HIGH                    | 1     |
      | TESTMAINXX | SC304a Address in a AML Country Contact Person Disponent     | TESTCP02XX  | CP   | Teddy KOMOROWSKI     | The trustee(s) | Missing data field input | XX not defined in the Shared List | NA                   | HIGH                    | 1     |
      | TESTMAINXX | SC304b Address in Tax Haven country Contact Person Disponent | TESTC001XX  | CU   | Bronislaw KOMOROWSKI | The settlor    | Belize                   | Syria                             | HIGH                 | LOW                     | 2     |
      | TESTMAINXX | SC304b Address in Tax Haven country Contact Person Disponent | TESTCP02XX  | CP   | Teddy KOMOROWSKI     | The trustee(s) | Missing data field input | XX not defined in the Shared List | NA                   | HIGH                    | 2     |

    # Validation of customer without connected parties

  @DNBPLATMIG-5668_4
  Scenario Outline: Validation of customer without connected parties
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click on tab with label: "Geography "
    Then I see value: "SC304a Address in a AML Country Contact Person Disponent" in field: "cell_CDD_ContributionCheckName_1" in the table
    And I see value: "SC304b Address in Tax Haven country Contact Person Disponent" in field: "cell_CDD_ContributionCheckName_1" in the table
    And I see value: "Missing data field input." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Missing data field input." and rowNo: "1"
    And I see value: "Missing data field input." in field: "cell_CDD_ContributionInfo_1" with multiple lines in the table with given first value: "Missing data field input." and rowNo: "2"
    And I logout from application

    Examples:
      | custID      |
      | 0101070004B |