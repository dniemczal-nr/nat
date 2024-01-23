@all
#@cdd_odd
@UNDONE
@P2
@CddOdd_ImproveHandlingOfMissingValuesSc303aAndSc303b

Feature: [CDDODD][P2][DNBPLATMIG-5593] Improve handling of missing values SC303a SC303b

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-5668_Prerequirements

    # null / null
    @DNBPLATMIG-5593_1
  Scenario Outline: Updating address of the second connected party to null
    When I run DB update: "UPDATE CUSTOMERS SET DNB_MAIN_ADDR_COUNTRY=null, DNB_CONT_ADDR_COUNTRY=null WHERE CUSTOMER_ID='<custID>'"

    Examples:
      | custID     |
      | Newonce921 |

  @DNBPLATMIG-5668_2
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

     # null / 'XX'
  @DNBPLATMIG-5593_2
  Scenario Outline: Updating address of the second connected party to null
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

     # 'ZZ' / null
  @DNBPLATMIG-5593_3
  Scenario Outline: Updating address of the second connected party to null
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

     # 'ZZ' / 'XX'
  @DNBPLATMIG-5593_4
  Scenario Outline: Updating address of the second connected party to null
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