@ignore
@UNDONE
#@cdd_odd
@P1
@CDD_SbankenScenariosContribute5YearsFromReportingDate

Feature: [CDDODD][P1][DNBPLATMIG-5211] CDD ODD - Sbanken Scenarios to contribute till 5 years from reporting date

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-5211_1
  Scenario Outline: Sending messages
    When I send "1" number of messages with name: "<message>"

    Examples:
      | message                   |
      | DNBPLATMIG-5211_Basic.xml |
      | DNBPLATMIG-5211_LCGB.xml  |
      | DNBPLATMIG-5211_PBGB.xml  |
      | DNBPLATMIG-5211_SMGB.xml  |

  @DNBPLATMIG-5211_2
  Scenario Outline: Query
    When I run DB update: "INSERT INTO DNB_CRR_SBANKEN_SAR_LIST (CUSTOMER_SOURCE_REF_ID, REPORT_DATE) VALUES ('<custID>', TO_DATE('<date>', 'DD-MM-YYYY'))"

    Examples:
      | custID       | date       |
      # Basic
      | 111048042781 | 21-06-2022 |
      | 900187753    | 21-06-2018 |
      | 760105000    | 20-03-2020 |
      # LCGB
      | 111048042782 | 21-06-2022 |
      # PBGB
      | 111048042783 | 21-06-2022 |
      # SMGB
      | 111048042784 | 21-06-2022 |

    #1 on the list; data<=5 years - Romelu
    #2 not on the list
    #3 on the list; date > 5 years
    #4 on the list; date <= 5years - connected Party Romelu
    #5  on the list; date > 5years - connected Party Romelu (UPDATE Query)
  # TODO - customer not on the list PBGB and SMGB

  @DNBPLATMIG-5211_3
  Scenario Outline: Validating customers - on SBanken list presence or absence
    When I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer
    And I click on tab with part of label: "Override (X)"
    Then I see following values in field
      | VALUE           | FIELD NAME                       |
      | <scenario>      | cell_CDD_ContributionCheckName_1 |
      | <scenarioValue> | cell_CDD_ContributionInfo_1      |

    Examples:
      | custID       | scenario                                          | scenarioValue                                                                             |
      # Basic
      | 111048042781 | SC030 AML SAR Sbanken (Customer)                  | Any SARs reported by Sbanken for this customer [Y/N]: Yes.                                |
      | 0101070006B  | SC030 AML SAR Sbanken (Customer)                  | Any SARs reported by Sbanken for this customer [Y/N]: No.                                 |
      | 900187753    | SC030 AML SAR Sbanken (Customer)                  | Any SARs reported by Sbanken for this customer [Y/N]: No.                                 |
      | 111048042781 | SC031 AML SAR Sbanken (Contact Person, Disponent) | Any SARs reported by Sbanken for any Cps/Disponents related to this customer: [Y/N]: Yes. |
      # LCGB
      | 111048042782 | SC030 AML SAR Sbanken (Customer)                  | Any SARs reported by Sbanken for this customer [Y/N]: Yes.                                |
      | 220533333    | SC030 AML SAR Sbanken (Customer)                  | Any SARs reported by Sbanken for this customer [Y/N]: No.                                 |
      | 900187753    | SC030 AML SAR Sbanken (Customer)                  | Any SARs reported by Sbanken for this customer [Y/N]: No.                                 |
      | 111048042782 | SC031 AML SAR Sbanken (Contact Person, Disponent) | Any SARs reported by Sbanken for any Cps/Disponents related to this customer: [Y/N]: Yes. |
      # PBGB
      | 111048042783 | SC030 AML SAR Sbanken (Customer)                  | Any SARs reported by Sbanken for this customer [Y/N]: Yes.                                |
      | 0            | SC030 AML SAR Sbanken (Customer)                  | Any SARs reported by Sbanken for this customer [Y/N]: No.                                 |
      | 900187753    | SC030 AML SAR Sbanken (Customer)                  | Any SARs reported by Sbanken for this customer [Y/N]: No.                                 |
      | 111048042783 | SC031 AML SAR Sbanken (Contact Person, Disponent) | Any SARs reported by Sbanken for any Cps/Disponents related to this customer: [Y/N]: Yes. |
      # SMGB
      | 111048042784 | SC030 AML SAR Sbanken (Customer)                  | Any SARs reported by Sbanken for this customer [Y/N]: Yes.                                |
      | 0            | SC030 AML SAR Sbanken (Customer)                  | Any SARs reported by Sbanken for this customer [Y/N]: No.                                 |
      | 900187753    | SC030 AML SAR Sbanken (Customer)                  | Any SARs reported by Sbanken for this customer [Y/N]: No.                                 |
      | 111048042784 | SC031 AML SAR Sbanken (Contact Person, Disponent) | Any SARs reported by Sbanken for any Cps/Disponents related to this customer: [Y/N]: Yes. |

  @DNBPLATMIG-5211_4
  Scenario Outline: Connected Party with date > 5 years
    When I run DB update: "UPDATE DNB_CRR_SBANKEN_SAR_LIST SET report_date=TO_DATE('20-05-2018', 'DD-MM-YYYY') WHERE customer_source_ref_id='760105000'"
    And I unlock all entities
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I run rescore on current customer
    And I click on tab with part of label: "Override (X)"
    And I click refresh button
    Then I see following values in field
      | VALUE                                                                                    | FIELD NAME                       |
      | SC031 AML SAR Sbanken (Contact Person, Disponent)                                        | cell_CDD_ContributionCheckName_1 |
      | Any SARs reported by Sbanken for any Cps/Disponents related to this customer: [Y/N]: No. | cell_CDD_ContributionInfo_1      |

    Examples:
      | custID       |
      | 111048042781 |