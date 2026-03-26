#mvn clean verify -Dcucumber.filter.tags="@01cddScenarioTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCDDBatchRegression
@02cddScenarioTestManual

Feature: 02 Verifying specific CDD contributions for scored customers (ODD) customers

  Scenario Outline: Verify customer's contributor in the expected value based on CUSTOMERS feed
    Given The "<customer>" is present in Customers table
    When I open NetReveal Environment
    And I wait for the "<customer>" to be out of the view V_CDD_CUSTOMER_INSCOPE
    Then I assert that "<checkName>" is contributing for "<customer>" with "<value>"

    Examples:
      | customer                  | checkName                                                 | value   |
      | P_BADNEWS_P01_00038       | Bad News Risk                                             | 150000   |
      | P_BADNEWS_P02_00038       | Bad News Risk                                             | 150000   |
      | P_BADNEWS_P03_00038       | Bad News Risk                                             | 150000    |
      | P_BADNEWS_N01_00038       | Bad News Risk                                             | 0       |
      | C_BADNEWS_P01_00038       | Bad News Risk                                             | 150000   |
      | C_BADNEWS_P02_00038       | Bad News Risk                                             | 150000   |
      | C_BADNEWS_P03_00038       | Bad News Risk                                             | 150000    |
      | C_BADNEWS_N01_00038       | Bad News Risk                                             | 0       |
      | P_BUS_RELAT_P01_00038     | Business relations with main customers and providers Risk | 3       |
      | P_BUS_RELAT_P02_00038     | Business relations with main customers and providers Risk | 5000    |
      | P_BUS_RELAT_N01_00038     | Business relations with main customers and providers Risk | 0       |
      | C_BUS_RELAT_P01_00038     | Business relations with main customers and providers Risk | 3       |
      | C_BUS_RELAT_P02_00038     | Business relations with main customers and providers Risk | 5000    |
      | C_BUS_RELAT_N01_00038     | Business relations with main customers and providers Risk | 0       |
      | P_CLASSBENEF_P01_00038    | Class of beneficiaries Risk                               | 2       |
      | P_CLASSBENEF_P02_00038    | Class of beneficiaries Risk                               | 2       |
      | C_CLASSBENEF_N01_00038    | Class of beneficiaries Risk                               | 0       |
      | P_CUST_BEHAV_P01_00038    | Customer behaviour risk                                   | 5000    |
      | C_CUST_BEHAV_P02_00038    | Customer behaviour risk                                   | 5000    |
      | P_CUST_BEHAV_N01_00038    | Customer behaviour risk                                   | 0       |
      | P_CUST_BEHAV_N02_00038    | Customer behaviour risk                                   | 0       |
      | P_CHANNEL_P01_00038       | Delivery Channel Risk                                     | 1       |
      | P_CHANNEL_P02_00038       | Delivery Channel Risk                                     | 2       |
      | C_CHANNEL_P01_00038       | Delivery Channel Risk                                     | 1       |
      | C_CHANNEL_P02_00038       | Delivery Channel Risk                                     | 2       |
      | P_CHANNEL_N01_00038       | Delivery Channel Risk                                     | 0       |
      | P_UNWANTED_P01_00038      | Unwanted Flag Risk                                        | 5000000 |
      | C_UNWANTED_P01_00038      | Unwanted Flag Risk                                        | 5000000 |
      | P_UNWANTED_N01_00038      | Unwanted Flag Risk                                        | 0       |
      | P_MAINPLACE_P01_00038     | Main place of Business risk                               | 150000   |
      | C_MAINPLACE_P01_00038     | Main place of Business risk                               | 150000   |
      | P_MAINPLACE_N01_00038     | Main place of Business risk                               | 0       |
      | P_PEP_INGESTED_P01_00038  | PEP Ingested Status Risk                                  | 150000   |
      | P_PEP_INGESTED_N01_00038  | PEP Ingested Status Risk                                  | 0       |
      | P_RCA_P01_00038           | RCA Status Risk                                           | 150000   |
      | C_RCA_P01_00038           | RCA Status Risk                                           | 150000   |
      | P_RCA_N01_00038           | RCA Status Risk                                           | 0       |
      | P_RELEVANT_P01_00038      | Relevant Links Risk                                       | 150000   |
      | C_RELEVANT_P01_00038      | Relevant Links Risk                                       | 150000   |
      | P_RELEVANT_N01_00038      | Relevant Links Risk                                       | 0       |
      | P_SOURCEFUNDS_P01_00038   | Source Of Funds Risk                                      | 1       |
      | P_SOURCEFUNDS_P02_00038   | Source Of Funds Risk                                      | 2       |
      | C_SOURCEFUNDS_P01_00038   | Source Of Funds Risk                                      | 1       |
      | C_SOURCEFUNDS_P02_00038   | Source Of Funds Risk                                      | 2       |
      | P_SOURCEFUNDS_N01_00038   | Source Of Funds Risk                                      | 0       |
      | P_POSITION_HELD_P01_00038 | Position Held Risk                                        | 150    |
      | P_POSITION_HELD_P02_00038 | Position Held Risk                                        | 1       |
      | P_POSITION_HELD_N01_00038 | Position Held Risk                                        | 0       |
      | P_SECOND_SAR_P01_00038    | Second Level SAR Risk                                     | 150100   |
      | C_SECOND_SAR_P01_00038    | Second Level SAR Risk                                     | 150100   |
      | P_SECOND_SAR_N01_00038    | Second Level SAR Risk                                     | 0       |
      | P_SECOND_SAR_N02_00038    | Second Level SAR Risk                                     | 0       |
      | P_PREPAID_P01_00038       | Number of prepaid cards Risk                              | 3       |
      | P_PREPAID_P02_00038       | Number of prepaid cards Risk                              | 4       |
      | C_PREPAID_P01_00038       | Number of prepaid cards Risk                              | 3       |
      | C_PREPAID_P02_00038       | Number of prepaid cards Risk                              | 4       |
      | P_PREPAID_N01_00038       | Number of prepaid cards Risk                              | 0       |
      | P_SAFEDEPOSIT_P01_00038   | Number of safe deposit boxes Risk                         | 1       |
      | P_SAFEDEPOSIT_P02_00038   | Number of safe deposit boxes Risk                         | 2       |
      | C_SAFEDEPOSIT_P01_00038   | Number of safe deposit boxes Risk                         | 1       |
      | C_SAFEDEPOSIT_P02_00038   | Number of safe deposit boxes Risk                         | 2       |
      | P_SAFEDEPOSIT_N01_00038   | Number of safe deposit boxes Risk                         | 0       |
      | C_COUNTRYINCORP_P01_00038 | Country of incorporation  Risk                            | 150    |
      | C_COUNTRYINCORP_N01_00038 | Country of incorporation  Risk                            | 0       |
      | C_LEGALADRESS_P01_00038   | Country of legal address Risk                             | 150000   |
      | C_LEGALADRESS_N01_00038   | Country of legal address Risk                             | 0       |
      | P_ORIGIN_P01_00038        | Country of Origin Risk                                    | 150    |
      | P_ORIGIN_N01_00038        | Country of Origin Risk                                    | 0       |
      | P_CRIMTERROR_P01_00038    | Criminal Terrorism Allegation Risk                        | 150000   |
      | C_CRIMTERROR_P01_00038    | Criminal Terrorism Allegation Risk                        | 150000   |
      | P_CRIMTERROR_N01_00038    | Criminal Terrorism Allegation Risk                        | 0       |
      | P_EMPLOYMENT_P01_00038    | Employment Status Risk                                    | 2       |
      | C_EMPLOYMENT_P01_00038    | Employment Status Risk                                    | 2       |
      | P_EMPLOYMENT_N01_00038    | Employment Status Risk                                    | 0       |
      | P_INTABILCODE_P01_00038   | Intabil Code Risk                                         | 5000    |
      | C_INTABILCODE_P01_00038   | Intabil Code Risk                                         | 5000    |
      | P_INTABILCODE_N01_00038   | Intabil Code Risk                                         | 0       |
      | P_INTABILCODE_N02_00038   | Intabil Code Risk                                         | 0       |
      | C_HIGHSECTOR_P01_00038    | Links to high risk sectors Risk                           | 1       |
      | P_HIGHSECTOR_N01_00038    | Links to high risk sectors Risk                           | 0       |
#      Nationality risk and Residence risk is off for 00038
      | P_NATIONALITY_P01_00038   | Nationality Risk                                          | 0       |
      | P_NATIONALITY_N01_00038   | Nationality Risk                                          | 0       |
      | P_RESIDENCE_P01_00038     | Residence Risk                                            | 0       |
      | P_RESIDENCE_N01_00038     | Residence Risk                                            | 0       |
      | P_AFC_P01_00038           | AFC analysis Legal proceedings Risk                       | 5000    |
      | C_AFC_P01_00038           | AFC analysis Legal proceedings Risk                       | 5000    |
      | P_SOURCEWEALTH_P01_00038  | Source of Wealth Risk                                     | 5000    |
      | C_SOURCEWEALTH_P01_00038  | Source of Wealth Risk                                     | 5000    |
      | P_SOURCEWEALTH_N01_00038  | Source of Wealth Risk                                     | 0       |
      | C_BEARER_P01_00038        | Companies issuing bearer shares risk                      | 150000   |
      | C_BEARER_N01_00038        | Companies issuing bearer shares risk                      | 0       |
      | C_ARMAMENTS_P01_00038     | Armaments Flag Risk                                       | 5000    |
      | C_ARMAMENTS_N01_00038     | Armaments Flag Risk                                       | 0       |
      | P_TRUSTEE_P01_00038       | Trustee Risk                                              | 5000   |
      | C_TRUSTEE_P01_00038       | Trustee Risk                                              | 5000   |
      | P_TRUSTEE_N01_00038       | Trustee Risk                                              | 0       |
      | C_COMPANYFORM_P01_00038   | Company Form Risk                                         | 5000    |
      | C_COMPANYFORM_N01_00038   | Company Form Risk                                         | 0       |
      | P_COMPLIANCE_P01_00038    | Compliance Risk                                           | 0       |
      | C_COMPLIANCE_P01_00038    | Compliance Risk                                           | 0       |
      | P_COMPLIANCE1_P01_00038   | Compliance Risk 1                                         | 0       |
      | C_COMPLIANCE1_P01_00038   | Compliance Risk 1                                         | 0       |
      | P_COMPLIANCE1_N01_00038   | Compliance Risk 1                                         | 0       |
      | P_COMPLIANCE2_P01_00038   | Compliance Risk 2                                         | 0       |
      | C_COMPLIANCE2_P01_00038   | Compliance Risk 2                                         | 0       |
      | P_COMPLIANCE2_N01_00038   | Compliance Risk 2                                         | 0       |
      | P_COMPLIANCE3_P01_00038   | Compliance Risk 3                                         | 0       |
      | C_COMPLIANCE3_P01_00038   | Compliance Risk 3                                         | 0       |
      | P_COMPLIANCE3_N01_00038   | Compliance Risk 3                                         | 0       |
      | P_BREL_NUMBER_P01_00038   | Business Relationship Number Risk                         | 2       |
      | C_BREL_NUMBER_P01_00038   | Business Relationship Number Risk                         | 2       |
      | P_BREL_NUMBER_N01_00038   | Business Relationship Number Risk                         | 0       |
      | C_BREL_NUMBER_N02_00038   | Business Relationship Number Risk                         | 0       |
      | P_FACE2FACE_P01_00038     | Face-To-Face Risk                                         | 150000   |
      | C_FACE2FACE_P01_00038     | Face-To-Face Risk                                         | 150000   |
      | P_FACE2FACE_N01_00038     | Face-To-Face Risk                                         | 0       |
      | C_FACE2FACE_N02_00038     | Face-To-Face Risk                                         | 0       |
      | P_CUSTSEGMENT_P01_00038   | Customer Segment Risk                                     | 3       |
      | C_CUSTSEGMENT_P01_00038   | Customer Segment Risk                                     | 3       |
      | P_CUSTSEGMENT_N01_00038   | Customer Segment Risk                                     | 0       |
      | P_RESIDENCYFLAG_P01_00038 | Residency Flag Risk                                       | 5000    |
      | P_RESIDENCYFLAG_N01_00038 | Residency Flag Risk                                       | 0       |
      | P_ECONOMIC_P01_00038      | Economic Group Risk                                       | 150100   |
      | C_ECONOMIC_P01_00038      | Economic Group Risk                                       | 150100   |
      | P_ECONOMIC_N01_00038      | Economic Group Risk                                       | 0       |
      | P_ACTIVEWLM_P01_00038     | Active WLM Alert Risk                                     | 0       |
      | C_ACTIVEWLM_P01_00038     | Active WLM Alert Risk                                     | 0       |
      | P_CASHTURNOVER_P01_00038  | Cash Turnover Risk                                        | 0       |
      | C_CASHTURNOVER_P01_00038  | Cash Turnover Risk                                        | 0       |
      | P_CASHTURNOVER_N01_00038  | Cash Turnover Risk                                        | 0       |
#      58. Complex Ownership, 59. Nominee Shareholder, 60. Head Office Provider, 61. Offshore Companies, 62. Offshore Legal Person are off for 00038
#      | C_COMPLEX_P01_00038       | Complex Ownership Risk                                    | 0       |
#      | C_COMPLEX_N01_00038       | Complex Ownership Risk                                    | 0       |
#      | P_COMPLEX_P01_00038       | Complex Ownership Risk                                    | 0       |
#      | C_NOMINEE_P01_00038       | Nominee Shareholder Risk                                  | 0       |
#      | C_NOMINEE_N01_00038       | Nominee Shareholder Risk                                  | 0       |
#      | P_NOMINEE_N02_00038       | Nominee Shareholder Risk                                  | 0       |
#      | C_HEADOFFICE_P01_00038    | Head Office Provider Risk                                 | 0       |
#      | C_HEADOFFICE_N01_00038    | Head Office Provider Risk                                 | 0       |
#      | P_HEADOFFICE_N02_00038    | Head Office Provider Risk                                 | 0       |
#      | C_OFFSHORECOMP_P01_00038  | Offshore Companies in the Ownership Structure Risk        | 0       |
#      | C_OFFSHORECOMP_N01_00038  | Offshore Companies in the Ownership Structure Risk        | 0       |
#      | P_OFFSHORECOMP_N02_00038  | Offshore Companies in the Ownership Structure Risk        | 0       |
#      | C_OFFSHORELEG_P01_00038   | Offshore legal Person Risk                                | 55000   |
#      | C_OFFSHORELEG_N01_00038   | Offshore legal Person Risk                                | 0       |
#      | P_OFFSHORELEG_N02_00038   | Offshore legal Person Risk                                | 0       |
      | P_NATANDRESI_P01_00038    | Nationality and Residence Risk                            | 5000   |
      | P_NATANDRESI_P02_00038    | Nationality and Residence Risk                            | 5000   |
      | P_NATANDRESI_P03_00038    | Nationality and Residence Risk                            | 5000   |
      | P_NATANDRESI_N01_00038    | Nationality and Residence Risk                            | 0       |
#70. Multiple Cash Transactions, 71. Length of customer relationship, 72. Adverse Media Risk are off for 00038
#      | P_MUTLIPLECASH_P01_00038  | Multiple Cash Transactions Risk                           | 0       |
#      | C_MUTLIPLECASH_P02_00038  | Multiple Cash Transactions Risk                           | 0       |
#      | P_MUTLIPLECASH_N01_00038  | Multiple Cash Transactions Risk                           | 0       |
#      | P_ADVERSEMEDIA_P01_00038  | Adverse Media Risk                                        | 0       |
#      | P_ADVERSEMEDIA_P02_00038  | Adverse Media Risk                                        | 0       |
#      | C_ADVERSEMEDIA_P01_00038  | Adverse Media Risk                                        | 0       |
#      | P_ADVERSEMEDIA_N01_00038  | Adverse Media Risk                                        | 0       |
#      | P_LENGTHREL_P01_00038     | Length of customer relationship Risk                      | 0       |
#      | C_LENGTHREL_P01_00038     | Length of customer relationship Risk                      | 0       |
#      | P_LENGTHREL_N01_00038     | Length of customer relationship Risk                      | 0       |
##
##      PBZ - 00037
#      | P_BADNEWS_P01_00037       | Bad News Risk                                             | 55000   |
#      | P_BADNEWS_P02_00037       | Bad News Risk                                             | 55000   |
#      | P_BADNEWS_P03_00037       | Bad News Risk                                             | 55000   |
#      | P_BADNEWS_N01_00037       | Bad News Risk                                             | 0       |
#      | C_BADNEWS_P01_00037       | Bad News Risk                                             | 55000   |
#      | C_BADNEWS_P02_00037       | Bad News Risk                                             | 55000   |
#      | C_BADNEWS_P03_00037       | Bad News Risk                                             | 55000   |
#      | C_BADNEWS_N01_00037       | Bad News Risk                                             | 0       |
#      | P_BUS_RELAT_P01_00037     | Business relations with main customers and providers Risk | 3       |
#      | P_BUS_RELAT_P02_00037     | Business relations with main customers and providers Risk | 2       |
#      | P_BUS_RELAT_N01_00037     | Business relations with main customers and providers Risk | 0       |
#      | C_BUS_RELAT_P01_00037     | Business relations with main customers and providers Risk | 3       |
#      | C_BUS_RELAT_P02_00037     | Business relations with main customers and providers Risk | 2       |
#      | C_BUS_RELAT_N01_00037     | Business relations with main customers and providers Risk | 0       |
#      | P_CLASSBENEF_P01_00037    | Class of beneficiaries Risk                               | 2       |
#      | P_CLASSBENEF_P02_00037    | Class of beneficiaries Risk                               | 2       |
#      | C_CLASSBENEF_N01_00037    | Class of beneficiaries Risk                               | 0       |
#      | P_CUST_BEHAV_P01_00037    | Customer behaviour risk                                   | 55000   |
#      | C_CUST_BEHAV_P02_00037    | Customer behaviour risk                                   | 55000   |
#      | P_CUST_BEHAV_N01_00037    | Customer behaviour risk                                   | 0       |
#      | P_CUST_BEHAV_N02_00037    | Customer behaviour risk                                   | 0       |
#      | P_CHANNEL_P01_00037       | Delivery Channel Risk                                     | 1       |
#      | P_CHANNEL_P02_00037       | Delivery Channel Risk                                     | 2       |
#      | C_CHANNEL_P01_00037       | Delivery Channel Risk                                     | 1       |
#      | C_CHANNEL_P02_00037       | Delivery Channel Risk                                     | 2       |
#      | P_CHANNEL_N01_00037       | Delivery Channel Risk                                     | 0       |
#      | P_UNWANTED_P01_00037      | Unwanted Flag Risk                                        | 1000000 |
#      | C_UNWANTED_P01_00037      | Unwanted Flag Risk                                        | 1000000 |
#      | P_UNWANTED_N01_00037      | Unwanted Flag Risk                                        | 0       |
#      | P_MAINPLACE_P01_00037     | Main place of Business risk                               | 55000   |
#      | C_MAINPLACE_P01_00037     | Main place of Business risk                               | 55000   |
#      | P_MAINPLACE_N01_00037     | Main place of Business risk                               | 0       |
#      | P_PEP_INGESTED_P01_00037  | PEP Ingested Status Risk                                  | 55000   |
#      | P_PEP_INGESTED_N01_00037  | PEP Ingested Status Risk                                  | 0       |
#      | P_RCA_P01_00037           | RCA Status Risk                                           | 55000   |
#      | C_RCA_P01_00037           | RCA Status Risk                                           | 55000   |
#      | P_RCA_N01_00037           | RCA Status Risk                                           | 0       |
#      | P_RELEVANT_P01_00037      | Relevant Links Risk                                       | 55000   |
#      | C_RELEVANT_P01_00037      | Relevant Links Risk                                       | 55000   |
#      | P_RELEVANT_N01_00037      | Relevant Links Risk                                       | 0       |
#      | P_SOURCEFUNDS_P01_00037   | Source Of Funds Risk                                      | 1       |
#      | P_SOURCEFUNDS_P02_00037   | Source Of Funds Risk                                      | 2       |
#      | C_SOURCEFUNDS_P01_00037   | Source Of Funds Risk                                      | 1       |
#      | C_SOURCEFUNDS_P02_00037   | Source Of Funds Risk                                      | 2       |
#      | P_SOURCEFUNDS_N01_00037   | Source Of Funds Risk                                      | 0       |
#      | P_POSITION_HELD_P01_00037 | Position Held Risk                                        | 1500    |
#      | P_POSITION_HELD_P02_00037 | Position Held Risk                                        | 1       |
#      | P_POSITION_HELD_N01_00037 | Position Held Risk                                        | 0       |
#      | P_SECOND_SAR_P01_00037    | Second Level SAR Risk                                     | 55100   |
#      | C_SECOND_SAR_P01_00037    | Second Level SAR Risk                                     | 55100   |
#      | P_SECOND_SAR_N01_00037    | Second Level SAR Risk                                     | 0       |
#      | P_SECOND_SAR_N02_00037    | Second Level SAR Risk                                     | 0       |
#      | P_PREPAID_P01_00037       | Number of prepaid cards Risk                              | 3       |
#      | P_PREPAID_P02_00037       | Number of prepaid cards Risk                              | 4       |
#      | C_PREPAID_P01_00037       | Number of prepaid cards Risk                              | 3       |
#      | C_PREPAID_P02_00037       | Number of prepaid cards Risk                              | 4       |
#      | P_PREPAID_N01_00037       | Number of prepaid cards Risk                              | 0       |
#      | P_SAFEDEPOSIT_P01_00037   | Number of safe deposit boxes Risk                         | 1       |
#      | P_SAFEDEPOSIT_P02_00037   | Number of safe deposit boxes Risk                         | 2       |
#      | C_SAFEDEPOSIT_P01_00037   | Number of safe deposit boxes Risk                         | 1       |
#      | C_SAFEDEPOSIT_P02_00037   | Number of safe deposit boxes Risk                         | 2       |
#      | P_SAFEDEPOSIT_N01_00037   | Number of safe deposit boxes Risk                         | 0       |
#      | C_COUNTRYINCORP_P01_00037 | Country of incorporation  Risk                            | 1500    |
#      | C_COUNTRYINCORP_N01_00037 | Country of incorporation  Risk                            | 0       |
#      | C_LEGALADRESS_P01_00037   | Country of legal address Risk                             | 55000   |
#      | C_LEGALADRESS_N01_00037   | Country of legal address Risk                             | 0       |
#      | P_ORIGIN_P01_00037        | Country of Origin Risk                                    | 1500    |
#      | P_ORIGIN_N01_00037        | Country of Origin Risk                                    | 0       |
#      | P_CRIMTERROR_P01_00037    | Criminal Terrorism Allegation Risk                        | 55000   |
#      | C_CRIMTERROR_P01_00037    | Criminal Terrorism Allegation Risk                        | 55000   |
#      | P_CRIMTERROR_N01_00037    | Criminal Terrorism Allegation Risk                        | 0       |
#      | P_EMPLOYMENT_P01_00037    | Employment Status Risk                                    | 1       |
#      | C_EMPLOYMENT_P01_00037    | Employment Status Risk                                    | 1       |
#      | P_EMPLOYMENT_N01_00037    | Employment Status Risk                                    | 0       |
#      | P_INTABILCODE_P01_00037   | Intabil Code Risk                                         | 5000    |
#      | C_INTABILCODE_P01_00037   | Intabil Code Risk                                         | 5000    |
#      | P_INTABILCODE_N01_00037   | Intabil Code Risk                                         | 0       |
#      | P_INTABILCODE_N02_00037   | Intabil Code Risk                                         | 0       |
#      | C_HIGHSECTOR_P01_00037    | Links to high risk sectors Risk                           | 1       |
#      | P_HIGHSECTOR_N01_00037    | Links to high risk sectors Risk                           | 0       |
##      Nationality risk and Residence risk is off for 00037
#      | P_NATIONALITY_P01_00037   | Nationality Risk                                          | 0       |
#      | P_NATIONALITY_N01_00037   | Nationality Risk                                          | 0       |
#      | P_RESIDENCE_P01_00037     | Residence Risk                                            | 0       |
#      | P_RESIDENCE_N01_00037     | Residence Risk                                            | 0       |
#      | P_AFC_P01_00037           | AFC analysis Legal proceedings Risk                       | 5000    |
#      | C_AFC_P01_00037           | AFC analysis Legal proceedings Risk                       | 5000    |
#      | P_SOURCEWEALTH_P01_00037  | Source of Wealth Risk                                     | 3       |
#      | C_SOURCEWEALTH_P01_00037  | Source of Wealth Risk                                     | 3       |
#      | P_SOURCEWEALTH_N01_00037  | Source of Wealth Risk                                     | 0       |
#      | C_BEARER_P01_00037        | Companies issuing bearer shares risk                      | 55000   |
#      | C_BEARER_N01_00037        | Companies issuing bearer shares risk                      | 0       |
#      | C_ARMAMENTS_P01_00037     | Armaments Flag Risk                                       | 5000    |
#      | C_ARMAMENTS_N01_00037     | Armaments Flag Risk                                       | 0       |
#      | P_TRUSTEE_P01_00037       | Trustee Risk                                              | 5000    |
#      | C_TRUSTEE_P01_00037       | Trustee Risk                                              | 5000    |
#      | P_TRUSTEE_N01_00037       | Trustee Risk                                              | 0       |
#      | C_COMPANYFORM_P01_00037   | Company Form Risk                                         | 5000    |
#      | C_COMPANYFORM_N01_00037   | Company Form Risk                                         | 0       |
#      | P_COMPLIANCE_P01_00037    | Compliance Risk                                           | 0       |
#      | C_COMPLIANCE_P01_00037    | Compliance Risk                                           | 0       |
#      | P_COMPLIANCE1_P01_00037   | Compliance Risk 1                                         | 0       |
#      | C_COMPLIANCE1_P01_00037   | Compliance Risk 1                                         | 0       |
#      | P_COMPLIANCE1_N01_00037   | Compliance Risk 1                                         | 0       |
#      | P_COMPLIANCE2_P01_00037   | Compliance Risk 2                                         | 0       |
#      | C_COMPLIANCE2_P01_00037   | Compliance Risk 2                                         | 0       |
#      | P_COMPLIANCE2_N01_00037   | Compliance Risk 2                                         | 0       |
#      | P_COMPLIANCE3_P01_00037   | Compliance Risk 3                                         | 0       |
#      | C_COMPLIANCE3_P01_00037   | Compliance Risk 3                                         | 0       |
#      | P_COMPLIANCE3_N01_00037   | Compliance Risk 3                                         | 0       |
#      | P_BREL_NUMBER_P01_00037   | Business Relationship Number Risk                         | 2       |
#      | C_BREL_NUMBER_P01_00037   | Business Relationship Number Risk                         | 2       |
#      | P_BREL_NUMBER_N01_00037   | Business Relationship Number Risk                         | 0       |
#      | C_BREL_NUMBER_N02_00037   | Business Relationship Number Risk                         | 0       |
#      | P_FACE2FACE_P01_00037     | Face-To-Face Risk                                         | 55000   |
#      | C_FACE2FACE_P01_00037     | Face-To-Face Risk                                         | 55000   |
#      | P_FACE2FACE_N01_00037     | Face-To-Face Risk                                         | 0       |
#      | C_FACE2FACE_N02_00037     | Face-To-Face Risk                                         | 0       |
#      | P_CUSTSEGMENT_P01_00037   | Customer Segment Risk                                     | 5000    |
#      | C_CUSTSEGMENT_P01_00037   | Customer Segment Risk                                     | 5000    |
#      | P_CUSTSEGMENT_N01_00037   | Customer Segment Risk                                     | 0       |
#      | P_RESIDENCYFLAG_P01_00037 | Residency Flag Risk                                       | 5000    |
#      | P_RESIDENCYFLAG_N01_00037 | Residency Flag Risk                                       | 0       |
#      | P_ECONOMIC_P01_00037      | Economic Group Risk                                       | 55100   |
#      | C_ECONOMIC_P01_00037      | Economic Group Risk                                       | 55100   |
#      | P_ECONOMIC_N01_00037      | Economic Group Risk                                       | 0       |
#      | P_ACTIVEWLM_P01_00037     | Active WLM Alert Risk                                     | 55000   |
#      | C_ACTIVEWLM_P01_00037     | Active WLM Alert Risk                                     | 55000   |
## 57. Cash Turnover, 58. Complex Ownership, 59. Nominee Shareholder, 60. Head Office Provider, 61. Offshore Companies, 62. Offshore Legal Person are off for 00037
##      | P_CASHTURNOVER_P01_00037  | Cash Turnover Risk                                        | 0       |
##      | C_CASHTURNOVER_P01_00037  | Cash Turnover Risk                                        | 0       |
##      | P_CASHTURNOVER_N01_00037  | Cash Turnover Risk                                        | 0       |
##      | C_COMPLEX_P01_00037       | Complex Ownership Risk                                    | 0       |
##      | C_COMPLEX_N01_00037       | Complex Ownership Risk                                    | 0       |
##      | P_COMPLEX_P01_00037       | Complex Ownership Risk                                    | 0       |
##      | C_NOMINEE_P01_00037       | Nominee Shareholder Risk                                  | 0       |
##      | C_NOMINEE_N01_00037       | Nominee Shareholder Risk                                  | 0       |
##      | P_NOMINEE_N02_00037       | Nominee Shareholder Risk                                  | 0       |
##      | C_HEADOFFICE_P01_00037    | Head Office Provider Risk                                 | 0       |
##      | C_HEADOFFICE_N01_00037    | Head Office Provider Risk                                 | 0       |
##      | P_HEADOFFICE_N02_00037    | Head Office Provider Risk                                 | 0       |
##      | C_OFFSHORECOMP_P01_00037  | Offshore Companies in the Ownership Structure Risk        | 0       |
##      | C_OFFSHORECOMP_N01_00037  | Offshore Companies in the Ownership Structure Risk        | 0       |
##      | P_OFFSHORECOMP_N02_00037  | Offshore Companies in the Ownership Structure Risk        | 0       |
##      | C_OFFSHORELEG_P01_00037   | Offshore legal Person Risk                                | 55000   |
##      | C_OFFSHORELEG_N01_00037   | Offshore legal Person Risk                                | 0       |
##      | P_OFFSHORELEG_N02_00037   | Offshore legal Person Risk                                | 0       |
#      | P_NATANDRESI_P01_00037    | Nationality and Residence Risk                            | 55000   |
#      | P_NATANDRESI_P02_00037    | Nationality and Residence Risk                            | 55000   |
#      | P_NATANDRESI_P03_00037    | Nationality and Residence Risk                            | 55000   |
#      | P_NATANDRESI_N01_00037    | Nationality and Residence Risk                            | 0       |
#      | P_MUTLIPLECASH_P01_00037  | Multiple Cash Transactions Risk                           | 4       |
#      | C_MUTLIPLECASH_P02_00037  | Multiple Cash Transactions Risk                           | 4       |
#      | P_MUTLIPLECASH_N01_00037  | Multiple Cash Transactions Risk                           | 0       |
#      | P_ADVERSEMEDIA_P01_00037  | Adverse Media Risk                                        | 55000   |
#      | P_ADVERSEMEDIA_P02_00037  | Adverse Media Risk                                        | 55000   |
#      | C_ADVERSEMEDIA_P01_00037  | Adverse Media Risk                                        | 55000   |
#      | P_ADVERSEMEDIA_N01_00037  | Adverse Media Risk                                        | 0       |
#      | P_LENGTHREL_P01_00037     | Length of customer relationship Risk                      | 3       |
#      | C_LENGTHREL_P01_00037     | Length of customer relationship Risk                      | 3       |
#      | P_LENGTHREL_N01_00037     | Length of customer relationship Risk                      | 0       |
##      BIH - 80030
#      | P_BADNEWS_P01_80030       | Bad News Risk                                             | 55000   |
#      | P_BADNEWS_P02_80030       | Bad News Risk                                             | 55000   |
#      | P_BADNEWS_P03_80030       | Bad News Risk                                             | 55000   |
#      | P_BADNEWS_N01_80030       | Bad News Risk                                             | 0       |
#      | C_BADNEWS_P01_80030       | Bad News Risk                                             | 55000   |
#      | C_BADNEWS_P02_80030       | Bad News Risk                                             | 55000   |
#      | C_BADNEWS_P03_80030       | Bad News Risk                                             | 55000   |
#      | C_BADNEWS_N01_80030       | Bad News Risk                                             | 0       |
#      | P_BUS_RELAT_P01_80030     | Business relations with main customers and providers Risk | 3       |
#      | P_BUS_RELAT_P02_80030     | Business relations with main customers and providers Risk | 2       |
#      | P_BUS_RELAT_N01_80030     | Business relations with main customers and providers Risk | 0       |
#      | C_BUS_RELAT_P01_80030     | Business relations with main customers and providers Risk | 3       |
#      | C_BUS_RELAT_P02_80030     | Business relations with main customers and providers Risk | 2       |
#      | C_BUS_RELAT_N01_80030     | Business relations with main customers and providers Risk | 0       |
#      | P_CLASSBENEF_P01_80030    | Class of beneficiaries Risk                               | 2       |
#      | P_CLASSBENEF_P02_80030    | Class of beneficiaries Risk                               | 2       |
#      | C_CLASSBENEF_N01_80030    | Class of beneficiaries Risk                               | 0       |
#      | P_CUST_BEHAV_P01_80030    | Customer behaviour risk                                   | 55000   |
#      | C_CUST_BEHAV_P02_80030    | Customer behaviour risk                                   | 55000   |
#      | P_CUST_BEHAV_N01_80030    | Customer behaviour risk                                   | 0       |
#      | P_CUST_BEHAV_N02_80030    | Customer behaviour risk                                   | 0       |
#      | P_CHANNEL_P01_80030       | Delivery Channel Risk                                     | 1       |
#      | P_CHANNEL_P02_80030       | Delivery Channel Risk                                     | 2       |
#      | C_CHANNEL_P01_80030       | Delivery Channel Risk                                     | 1       |
#      | C_CHANNEL_P02_80030       | Delivery Channel Risk                                     | 2       |
#      | P_CHANNEL_N01_80030       | Delivery Channel Risk                                     | 0       |
#      | P_UNWANTED_P01_80030      | Unwanted Flag Risk                                        | 1000000 |
#      | C_UNWANTED_P01_80030      | Unwanted Flag Risk                                        | 1000000 |
#      | P_UNWANTED_N01_80030      | Unwanted Flag Risk                                        | 0       |
#      | P_MAINPLACE_P01_80030     | Main place of Business risk                               | 55000   |
#      | C_MAINPLACE_P01_80030     | Main place of Business risk                               | 55000   |
#      | P_MAINPLACE_N01_80030     | Main place of Business risk                               | 0       |
#      | P_PEP_INGESTED_P01_80030  | PEP Ingested Status Risk                                  | 55000   |
#      | P_PEP_INGESTED_N01_80030  | PEP Ingested Status Risk                                  | 0       |
#      | P_RCA_P01_80030           | RCA Status Risk                                           | 55000   |
#      | C_RCA_P01_80030           | RCA Status Risk                                           | 55000   |
#      | P_RCA_N01_80030           | RCA Status Risk                                           | 0       |
#      | P_RELEVANT_P01_80030      | Relevant Links Risk                                       | 55000   |
#      | C_RELEVANT_P01_80030      | Relevant Links Risk                                       | 55000   |
#      | P_RELEVANT_N01_80030      | Relevant Links Risk                                       | 0       |
#      | P_SOURCEFUNDS_P01_80030   | Source Of Funds Risk                                      | 1       |
#      | P_SOURCEFUNDS_P02_80030   | Source Of Funds Risk                                      | 2       |
#      | C_SOURCEFUNDS_P01_80030   | Source Of Funds Risk                                      | 1       |
#      | C_SOURCEFUNDS_P02_80030   | Source Of Funds Risk                                      | 2       |
#      | P_SOURCEFUNDS_N01_80030   | Source Of Funds Risk                                      | 0       |
#      | P_POSITION_HELD_P01_80030 | Position Held Risk                                        | 1500    |
#      | P_POSITION_HELD_P02_80030 | Position Held Risk                                        | 1       |
#      | P_POSITION_HELD_N01_80030 | Position Held Risk                                        | 0       |
#      | P_SECOND_SAR_P01_80030    | Second Level SAR Risk                                     | 55100   |
#      | C_SECOND_SAR_P01_80030    | Second Level SAR Risk                                     | 55100   |
#      | P_SECOND_SAR_N01_80030    | Second Level SAR Risk                                     | 0       |
#      | P_SECOND_SAR_N02_80030    | Second Level SAR Risk                                     | 0       |
#      | P_PREPAID_P01_80030       | Number of prepaid cards Risk                              | 3       |
#      | P_PREPAID_P02_80030       | Number of prepaid cards Risk                              | 4       |
#      | C_PREPAID_P01_80030       | Number of prepaid cards Risk                              | 3       |
#      | C_PREPAID_P02_80030       | Number of prepaid cards Risk                              | 4       |
#      | P_PREPAID_N01_80030       | Number of prepaid cards Risk                              | 0       |
#      | P_SAFEDEPOSIT_P01_80030   | Number of safe deposit boxes Risk                         | 1       |
#      | P_SAFEDEPOSIT_P02_80030   | Number of safe deposit boxes Risk                         | 2       |
#      | C_SAFEDEPOSIT_P01_80030   | Number of safe deposit boxes Risk                         | 1       |
#      | C_SAFEDEPOSIT_P02_80030   | Number of safe deposit boxes Risk                         | 2       |
#      | P_SAFEDEPOSIT_N01_80030   | Number of safe deposit boxes Risk                         | 0       |
#      | C_COUNTRYINCORP_P01_80030 | Country of incorporation  Risk                            | 1500    |
#      | C_COUNTRYINCORP_N01_80030 | Country of incorporation  Risk                            | 0       |
#      | C_LEGALADRESS_P01_80030   | Country of legal address Risk                             | 55000   |
#      | C_LEGALADRESS_N01_80030   | Country of legal address Risk                             | 0       |
#      | P_ORIGIN_P01_80030        | Country of Origin Risk                                    | 1500    |
#      | P_ORIGIN_N01_80030        | Country of Origin Risk                                    | 0       |
#      | P_CRIMTERROR_P01_80030    | Criminal Terrorism Allegation Risk                        | 55000   |
#      | C_CRIMTERROR_P01_80030    | Criminal Terrorism Allegation Risk                        | 55000   |
#      | P_CRIMTERROR_N01_80030    | Criminal Terrorism Allegation Risk                        | 0       |
#      | P_EMPLOYMENT_P01_80030    | Employment Status Risk                                    | 1       |
#      | C_EMPLOYMENT_P01_80030    | Employment Status Risk                                    | 1       |
#      | P_EMPLOYMENT_N01_80030    | Employment Status Risk                                    | 0       |
#      | P_INTABILCODE_P01_80030   | Intabil Code Risk                                         | 5000    |
#      | C_INTABILCODE_P01_80030   | Intabil Code Risk                                         | 5000    |
#      | P_INTABILCODE_N01_80030   | Intabil Code Risk                                         | 0       |
#      | P_INTABILCODE_N02_80030   | Intabil Code Risk                                         | 0       |
#      | C_HIGHSECTOR_P01_80030    | Links to high risk sectors Risk                           | 1       |
#      | P_HIGHSECTOR_N01_80030    | Links to high risk sectors Risk                           | 0       |
##      Nationality risk and Residence risk is off for 80030
#      | P_NATIONALITY_P01_80030   | Nationality Risk                                          | 0       |
#      | P_NATIONALITY_N01_80030   | Nationality Risk                                          | 0       |
#      | P_RESIDENCE_P01_80030     | Residence Risk                                            | 0       |
#      | P_RESIDENCE_N01_80030     | Residence Risk                                            | 0       |
#      | P_AFC_P01_80030           | AFC analysis Legal proceedings Risk                       | 5000    |
#      | C_AFC_P01_80030           | AFC analysis Legal proceedings Risk                       | 5000    |
#      | P_SOURCEWEALTH_P01_80030  | Source of Wealth Risk                                     | 3       |
#      | C_SOURCEWEALTH_P01_80030  | Source of Wealth Risk                                     | 3       |
#      | P_SOURCEWEALTH_N01_80030  | Source of Wealth Risk                                     | 0       |
#      | C_BEARER_P01_80030        | Companies issuing bearer shares risk                      | 55000   |
#      | C_BEARER_N01_80030        | Companies issuing bearer shares risk                      | 0       |
#      | C_ARMAMENTS_P01_80030     | Armaments Flag Risk                                       | 5000    |
#      | C_ARMAMENTS_N01_80030     | Armaments Flag Risk                                       | 0       |
#      | P_TRUSTEE_P01_80030       | Trustee Risk                                              | 5000    |
#      | C_TRUSTEE_P01_80030       | Trustee Risk                                              | 5000    |
#      | P_TRUSTEE_N01_80030       | Trustee Risk                                              | 0       |
#      | C_COMPANYFORM_P01_80030   | Company Form Risk                                         | 5000    |
#      | C_COMPANYFORM_N01_80030   | Company Form Risk                                         | 0       |
#      | P_COMPLIANCE_P01_80030    | Compliance Risk                                           | 0       |
#      | C_COMPLIANCE_P01_80030    | Compliance Risk                                           | 0       |
#      | P_COMPLIANCE1_P01_80030   | Compliance Risk 1                                         | 0       |
#      | C_COMPLIANCE1_P01_80030   | Compliance Risk 1                                         | 0       |
#      | P_COMPLIANCE1_N01_80030   | Compliance Risk 1                                         | 0       |
#      | P_COMPLIANCE2_P01_80030   | Compliance Risk 2                                         | 0       |
#      | C_COMPLIANCE2_P01_80030   | Compliance Risk 2                                         | 0       |
#      | P_COMPLIANCE2_N01_80030   | Compliance Risk 2                                         | 0       |
#      | P_COMPLIANCE3_P01_80030   | Compliance Risk 3                                         | 0       |
#      | C_COMPLIANCE3_P01_80030   | Compliance Risk 3                                         | 0       |
#      | P_COMPLIANCE3_N01_80030   | Compliance Risk 3                                         | 0       |
#      | P_BREL_NUMBER_P01_80030   | Business Relationship Number Risk                         | 2       |
#      | C_BREL_NUMBER_P01_80030   | Business Relationship Number Risk                         | 2       |
#      | P_BREL_NUMBER_N01_80030   | Business Relationship Number Risk                         | 0       |
#      | C_BREL_NUMBER_N02_80030   | Business Relationship Number Risk                         | 0       |
#      | P_FACE2FACE_P01_80030     | Face-To-Face Risk                                         | 55000   |
#      | C_FACE2FACE_P01_80030     | Face-To-Face Risk                                         | 55000   |
#      | P_FACE2FACE_N01_80030     | Face-To-Face Risk                                         | 0       |
#      | C_FACE2FACE_N02_80030     | Face-To-Face Risk                                         | 0       |
#      | P_CUSTSEGMENT_P01_80030   | Customer Segment Risk                                     | 5000    |
#      | C_CUSTSEGMENT_P01_80030   | Customer Segment Risk                                     | 5000    |
#      | P_CUSTSEGMENT_N01_80030   | Customer Segment Risk                                     | 0       |
#      | P_RESIDENCYFLAG_P01_80030 | Residency Flag Risk                                       | 5000    |
#      | P_RESIDENCYFLAG_N01_80030 | Residency Flag Risk                                       | 0       |
#      | P_ECONOMIC_P01_80030      | Economic Group Risk                                       | 55100   |
#      | C_ECONOMIC_P01_80030      | Economic Group Risk                                       | 55100   |
#      | P_ECONOMIC_N01_80030      | Economic Group Risk                                       | 0       |
#      | P_ACTIVEWLM_P01_80030     | Active WLM Alert Risk                                     | 55000   |
#      | C_ACTIVEWLM_P01_80030     | Active WLM Alert Risk                                     | 55000   |
## 57. Cash Turnover, 58. Complex Ownership, 59. Nominee Shareholder, 60. Head Office Provider, 61. Offshore Companies, 62. Offshore Legal Person, 67. Adverse Media Risk are off for 80030
##      | P_CASHTURNOVER_P01_80030  | Cash Turnover Risk                                        | 0       |
##      | C_CASHTURNOVER_P01_80030  | Cash Turnover Risk                                        | 0       |
##      | P_CASHTURNOVER_N01_80030  | Cash Turnover Risk                                        | 0       |
##      | C_COMPLEX_P01_80030       | Complex Ownership Risk                                    | 0       |
##      | C_COMPLEX_N01_80030       | Complex Ownership Risk                                    | 0       |
##      | P_COMPLEX_P01_80030       | Complex Ownership Risk                                    | 0       |
##      | C_NOMINEE_P01_80030       | Nominee Shareholder Risk                                  | 0       |
##      | C_NOMINEE_N01_80030       | Nominee Shareholder Risk                                  | 0       |
##      | P_NOMINEE_N02_80030       | Nominee Shareholder Risk                                  | 0       |
##      | C_HEADOFFICE_P01_80030    | Head Office Provider Risk                                 | 0       |
##      | C_HEADOFFICE_N01_80030    | Head Office Provider Risk                                 | 0       |
##      | P_HEADOFFICE_N02_80030    | Head Office Provider Risk                                 | 0       |
##      | C_OFFSHORECOMP_P01_80030  | Offshore Companies in the Ownership Structure Risk        | 0       |
##      | C_OFFSHORECOMP_N01_80030  | Offshore Companies in the Ownership Structure Risk        | 0       |
##      | P_OFFSHORECOMP_N02_80030  | Offshore Companies in the Ownership Structure Risk        | 0       |
##      | C_OFFSHORELEG_P01_80030   | Offshore legal Person Risk                                | 55000   |
##      | C_OFFSHORELEG_N01_80030   | Offshore legal Person Risk                                | 0       |
##      | P_OFFSHORELEG_N02_80030   | Offshore legal Person Risk                                | 0       |
#      | P_NATANDRESI_P01_80030    | Nationality and Residence Risk                            | 55000   |
#      | P_NATANDRESI_P02_80030    | Nationality and Residence Risk                            | 55000   |
#      | P_NATANDRESI_P03_80030    | Nationality and Residence Risk                            | 55000   |
#      | P_NATANDRESI_N01_80030    | Nationality and Residence Risk                            | 0       |
#      | P_MUTLIPLECASH_P01_80030  | Multiple Cash Transactions Risk                           | 4       |
#      | C_MUTLIPLECASH_P02_80030  | Multiple Cash Transactions Risk                           | 4       |
#      | P_MUTLIPLECASH_N01_80030  | Multiple Cash Transactions Risk                           | 0       |
##      | P_ADVERSEMEDIA_P01_80030  | Adverse Media Risk                                        | 0       |
##      | P_ADVERSEMEDIA_P02_80030  | Adverse Media Risk                                        | 55000   |
##      | C_ADVERSEMEDIA_P01_80030  | Adverse Media Risk                                        | 55000   |
##      | P_ADVERSEMEDIA_N01_80030  | Adverse Media Risk                                        | 0       |
#      | P_LENGTHREL_P01_80030     | Length of customer relationship Risk                      | 3       |
#      | C_LENGTHREL_P01_80030     | Length of customer relationship Risk                      | 3       |
#      | P_LENGTHREL_N01_80030     | Length of customer relationship Risk                      | 0       |
##
##      Eximbank - 80061
##      | P_BADNEWS_P01_80061       | Bad News Risk                                             | 55000   |
##      | P_BADNEWS_P02_80061       | Bad News Risk                                             | 55000   |
#      | P_BADNEWS_P03_80061       | Bad News Risk                                             | 5000    |
#      | P_BADNEWS_N01_80061       | Bad News Risk                                             | 0       |
##      | C_BADNEWS_P01_80061       | Bad News Risk                                             | 55000   |
##      | C_BADNEWS_P02_80061       | Bad News Risk                                             | 55000   |
#      | C_BADNEWS_P03_80061       | Bad News Risk                                             | 5000    |
#      | C_BADNEWS_N01_80061       | Bad News Risk                                             | 0       |
#      | P_BUS_RELAT_P01_80061     | Business relations with main customers and providers Risk | 3       |
#      | P_BUS_RELAT_P02_80061     | Business relations with main customers and providers Risk | 2       |
#      | P_BUS_RELAT_N01_80061     | Business relations with main customers and providers Risk | 0       |
#      | C_BUS_RELAT_P01_80061     | Business relations with main customers and providers Risk | 3       |
#      | C_BUS_RELAT_P02_80061     | Business relations with main customers and providers Risk | 2       |
#      | C_BUS_RELAT_N01_80061     | Business relations with main customers and providers Risk | 0       |
#      | P_CLASSBENEF_P01_80061    | Class of beneficiaries Risk                               | 2       |
#      | P_CLASSBENEF_P02_80061    | Class of beneficiaries Risk                               | 2       |
#      | C_CLASSBENEF_N01_80061    | Class of beneficiaries Risk                               | 0       |
#      | P_CUST_BEHAV_P01_80061    | Customer behaviour risk                                   | 5000    |
#      | C_CUST_BEHAV_P02_80061    | Customer behaviour risk                                   | 5000    |
#      | P_CUST_BEHAV_N01_80061    | Customer behaviour risk                                   | 0       |
#      | P_CUST_BEHAV_N02_80061    | Customer behaviour risk                                   | 0       |
#      | P_CHANNEL_P01_80061       | Delivery Channel Risk                                     | 1       |
#      | P_CHANNEL_P02_80061       | Delivery Channel Risk                                     | 2       |
#      | C_CHANNEL_P01_80061       | Delivery Channel Risk                                     | 1       |
#      | C_CHANNEL_P02_80061       | Delivery Channel Risk                                     | 2       |
#      | P_CHANNEL_N01_80061       | Delivery Channel Risk                                     | 0       |
#      | P_UNWANTED_P01_80061      | Unwanted Flag Risk                                        | 1000000 |
#      | C_UNWANTED_P01_80061      | Unwanted Flag Risk                                        | 1000000 |
#      | P_UNWANTED_N01_80061      | Unwanted Flag Risk                                        | 0       |
#      | P_MAINPLACE_P01_80061     | Main place of Business risk                               | 55000   |
#      | C_MAINPLACE_P01_80061     | Main place of Business risk                               | 55000   |
#      | P_MAINPLACE_N01_80061     | Main place of Business risk                               | 0       |
#      | P_PEP_INGESTED_P01_80061  | PEP Ingested Status Risk                                  | 55000   |
#      | P_PEP_INGESTED_N01_80061  | PEP Ingested Status Risk                                  | 0       |
#      | P_RCA_P01_80061           | RCA Status Risk                                           | 55000   |
#      | C_RCA_P01_80061           | RCA Status Risk                                           | 55000   |
#      | P_RCA_N01_80061           | RCA Status Risk                                           | 0       |
#      | P_RELEVANT_P01_80061      | Relevant Links Risk                                       | 55000   |
#      | C_RELEVANT_P01_80061      | Relevant Links Risk                                       | 55000   |
#      | P_RELEVANT_N01_80061      | Relevant Links Risk                                       | 0       |
#      | P_SOURCEFUNDS_P01_80061   | Source Of Funds Risk                                      | 1       |
#      | P_SOURCEFUNDS_P02_80061   | Source Of Funds Risk                                      | 2       |
#      | C_SOURCEFUNDS_P01_80061   | Source Of Funds Risk                                      | 1       |
#      | C_SOURCEFUNDS_P02_80061   | Source Of Funds Risk                                      | 2       |
#      | P_SOURCEFUNDS_N01_80061   | Source Of Funds Risk                                      | 0       |
#      | P_POSITION_HELD_P01_80061 | Position Held Risk                                        | 1500    |
#      | P_POSITION_HELD_P02_80061 | Position Held Risk                                        | 1       |
#      | P_POSITION_HELD_N01_80061 | Position Held Risk                                        | 0       |
#      | P_SECOND_SAR_P01_80061    | Second Level SAR Risk                                     | 55100   |
#      | C_SECOND_SAR_P01_80061    | Second Level SAR Risk                                     | 55100   |
#      | P_SECOND_SAR_N01_80061    | Second Level SAR Risk                                     | 0       |
#      | P_SECOND_SAR_N02_80061    | Second Level SAR Risk                                     | 0       |
#      | P_PREPAID_P01_80061       | Number of prepaid cards Risk                              | 3       |
#      | P_PREPAID_P02_80061       | Number of prepaid cards Risk                              | 4       |
#      | C_PREPAID_P01_80061       | Number of prepaid cards Risk                              | 3       |
#      | C_PREPAID_P02_80061       | Number of prepaid cards Risk                              | 4       |
#      | P_PREPAID_N01_80061       | Number of prepaid cards Risk                              | 0       |
#      | P_SAFEDEPOSIT_P01_80061   | Number of safe deposit boxes Risk                         | 1       |
#      | P_SAFEDEPOSIT_P02_80061   | Number of safe deposit boxes Risk                         | 2       |
#      | C_SAFEDEPOSIT_P01_80061   | Number of safe deposit boxes Risk                         | 1       |
#      | C_SAFEDEPOSIT_P02_80061   | Number of safe deposit boxes Risk                         | 2       |
#      | P_SAFEDEPOSIT_N01_80061   | Number of safe deposit boxes Risk                         | 0       |
#      | C_COUNTRYINCORP_P01_80061 | Country of incorporation  Risk                            | 1500    |
#      | C_COUNTRYINCORP_N01_80061 | Country of incorporation  Risk                            | 0       |
#      | C_LEGALADRESS_P01_80061   | Country of legal address Risk                             | 55000   |
#      | C_LEGALADRESS_N01_80061   | Country of legal address Risk                             | 0       |
#      | P_ORIGIN_P01_80061        | Country of Origin Risk                                    | 1500    |
#      | P_ORIGIN_N01_80061        | Country of Origin Risk                                    | 0       |
#      | P_CRIMTERROR_P01_80061    | Criminal Terrorism Allegation Risk                        | 55000   |
#      | C_CRIMTERROR_P01_80061    | Criminal Terrorism Allegation Risk                        | 55000   |
#      | P_CRIMTERROR_N01_80061    | Criminal Terrorism Allegation Risk                        | 0       |
#      | P_EMPLOYMENT_P01_80061    | Employment Status Risk                                    | 1       |
#      | C_EMPLOYMENT_P01_80061    | Employment Status Risk                                    | 1       |
#      | P_EMPLOYMENT_N01_80061    | Employment Status Risk                                    | 0       |
#      | P_INTABILCODE_P01_80061   | Intabil Code Risk                                         | 5000    |
#      | C_INTABILCODE_P01_80061   | Intabil Code Risk                                         | 5000    |
#      | P_INTABILCODE_N01_80061   | Intabil Code Risk                                         | 0       |
#      | P_INTABILCODE_N02_80061   | Intabil Code Risk                                         | 0       |
#      | C_HIGHSECTOR_P01_80061    | Links to high risk sectors Risk                           | 1       |
#      | P_HIGHSECTOR_N01_80061    | Links to high risk sectors Risk                           | 0       |
#      | P_NATIONALITY_P01_80061   | Nationality Risk                                          | 1500    |
#      | P_NATIONALITY_N01_80061   | Nationality Risk                                          | 0       |
#      | P_RESIDENCE_P01_80061     | Residence Risk                                            | 55000   |
#      | P_RESIDENCE_N01_80061     | Residence Risk                                            | 0       |
#      | P_AFC_P01_80061           | AFC analysis Legal proceedings Risk                       | 5000    |
#      | C_AFC_P01_80061           | AFC analysis Legal proceedings Risk                       | 5000    |
#      | P_SOURCEWEALTH_P01_80061  | Source of Wealth Risk                                     | 3       |
#      | C_SOURCEWEALTH_P01_80061  | Source of Wealth Risk                                     | 3       |
#      | P_SOURCEWEALTH_N01_80061  | Source of Wealth Risk                                     | 0       |
#      | C_BEARER_P01_80061        | Companies issuing bearer shares risk                      | 55000   |
#      | C_BEARER_N01_80061        | Companies issuing bearer shares risk                      | 0       |
#      | C_ARMAMENTS_P01_80061     | Armaments Flag Risk                                       | 5000    |
#      | C_ARMAMENTS_N01_80061     | Armaments Flag Risk                                       | 0       |
#      | P_TRUSTEE_P01_80061       | Trustee Risk                                              | 5000    |
#      | C_TRUSTEE_P01_80061       | Trustee Risk                                              | 5000    |
#      | P_TRUSTEE_N01_80061       | Trustee Risk                                              | 0       |
#      | C_COMPANYFORM_P01_80061   | Company Form Risk                                         | 5000    |
#      | C_COMPANYFORM_N01_80061   | Company Form Risk                                         | 0       |
#      | P_COMPLIANCE_P01_80061    | Compliance Risk                                           | 0       |
#      | C_COMPLIANCE_P01_80061    | Compliance Risk                                           | 0       |
#      | P_COMPLIANCE1_P01_80061   | Compliance Risk 1                                         | 0       |
#      | C_COMPLIANCE1_P01_80061   | Compliance Risk 1                                         | 0       |
#      | P_COMPLIANCE1_N01_80061   | Compliance Risk 1                                         | 0       |
#      | P_COMPLIANCE2_P01_80061   | Compliance Risk 2                                         | 0       |
#      | C_COMPLIANCE2_P01_80061   | Compliance Risk 2                                         | 0       |
#      | P_COMPLIANCE2_N01_80061   | Compliance Risk 2                                         | 0       |
#      | P_COMPLIANCE3_P01_80061   | Compliance Risk 3                                         | 0       |
#      | C_COMPLIANCE3_P01_80061   | Compliance Risk 3                                         | 0       |
#      | P_COMPLIANCE3_N01_80061   | Compliance Risk 3                                         | 0       |
#      | P_BREL_NUMBER_P01_80061   | Business Relationship Number Risk                         | 2       |
#      | C_BREL_NUMBER_P01_80061   | Business Relationship Number Risk                         | 2       |
#      | P_BREL_NUMBER_N01_80061   | Business Relationship Number Risk                         | 0       |
#      | C_BREL_NUMBER_N02_80061   | Business Relationship Number Risk                         | 0       |
#      | P_FACE2FACE_P01_80061     | Face-To-Face Risk                                         | 55000   |
#      | C_FACE2FACE_P01_80061     | Face-To-Face Risk                                         | 55000   |
#      | P_FACE2FACE_N01_80061     | Face-To-Face Risk                                         | 0       |
#      | C_FACE2FACE_N02_80061     | Face-To-Face Risk                                         | 0       |
#      | P_CUSTSEGMENT_P01_80061   | Customer Segment Risk                                     | 3       |
#      | C_CUSTSEGMENT_P01_80061   | Customer Segment Risk                                     | 3       |
#      | P_CUSTSEGMENT_N01_80061   | Customer Segment Risk                                     | 0       |
#      | P_RESIDENCYFLAG_P01_80061 | Residency Flag Risk                                       | 1500    |
#      | P_RESIDENCYFLAG_N01_80061 | Residency Flag Risk                                       | 0       |
#      | P_ECONOMIC_P01_80061      | Economic Group Risk                                       | 55100   |
#      | C_ECONOMIC_P01_80061      | Economic Group Risk                                       | 55100   |
#      | P_ECONOMIC_N01_80061      | Economic Group Risk                                       | 0       |
#      | P_ACTIVEWLM_P01_80061     | Active WLM Alert Risk                                     | 55000   |
#      | C_ACTIVEWLM_P01_80061     | Active WLM Alert Risk                                     | 55000   |
## 57. Nationality and Residence Risk, 58. Cash Turnover,  60. Nominee Shareholder, 61. Head Office Provider, 62. Offshore Companies, 63. Offshore Legal Person, 67. Adverse Media Risk are off for 80061
##      | P_CASHTURNOVER_P01_80061  | Cash Turnover Risk                                        | 0       |
##      | C_CASHTURNOVER_P01_80061  | Cash Turnover Risk                                        | 0       |
##      | P_CASHTURNOVER_N01_80061  | Cash Turnover Risk                                        | 0       |
#      | C_COMPLEX_P01_80061       | Complex Ownership Risk                                    | 55000   |
#      | C_COMPLEX_N01_80061       | Complex Ownership Risk                                    | 0       |
##      | P_COMPLEX_P01_80061       | Complex Ownership Risk                                    | 55000   |
##      | C_NOMINEE_P01_80061       | Nominee Shareholder Risk                                  | 0       |
##      | C_NOMINEE_N01_80061       | Nominee Shareholder Risk                                  | 0       |
##      | P_NOMINEE_N02_80061       | Nominee Shareholder Risk                                  | 0       |
##      | C_HEADOFFICE_P01_80061    | Head Office Provider Risk                                 | 0       |
##      | C_HEADOFFICE_N01_80061    | Head Office Provider Risk                                 | 0       |
##      | P_HEADOFFICE_N02_80061    | Head Office Provider Risk                                 | 0       |
##      | C_OFFSHORECOMP_P01_80061  | Offshore Companies in the Ownership Structure Risk        | 0       |
##      | C_OFFSHORECOMP_N01_80061  | Offshore Companies in the Ownership Structure Risk        | 0       |
##      | P_OFFSHORECOMP_N02_80061  | Offshore Companies in the Ownership Structure Risk        | 0       |
##      | C_OFFSHORELEG_P01_80061   | Offshore legal Person Risk                                | 55000   |
##      | C_OFFSHORELEG_N01_80061   | Offshore legal Person Risk                                | 0       |
##      | P_OFFSHORELEG_N02_80061   | Offshore legal Person Risk                                | 0       |
##      | P_NATANDRESI_P01_80061    | Nationality and Residence Risk                            | 55000   |
##      | P_NATANDRESI_P02_80061    | Nationality and Residence Risk                            | 55000   |
##      | P_NATANDRESI_P03_80061    | Nationality and Residence Risk                            | 55000   |
##      | P_NATANDRESI_N01_80061    | Nationality and Residence Risk                            | 0       |
#      | P_MUTLIPLECASH_P01_80061  | Multiple Cash Transactions Risk                           | 4       |
#      | C_MUTLIPLECASH_P02_80061  | Multiple Cash Transactions Risk                           | 4       |
#      | P_MUTLIPLECASH_N01_80061  | Multiple Cash Transactions Risk                           | 0       |
##      | P_ADVERSEMEDIA_P01_80061  | Adverse Media Risk                                        | 0       |
##      | P_ADVERSEMEDIA_P02_80061  | Adverse Media Risk                                        | 55000   |
##      | C_ADVERSEMEDIA_P01_80061  | Adverse Media Risk                                        | 55000   |
##      | P_ADVERSEMEDIA_N01_80061  | Adverse Media Risk                                        | 0       |
#      | P_LENGTHREL_P01_80061     | Length of customer relationship Risk                      | 3       |
#      | C_LENGTHREL_P01_80061     | Length of customer relationship Risk                      | 3       |
#      | P_LENGTHREL_N01_80061     | Length of customer relationship Risk                      | 0       |