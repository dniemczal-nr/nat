#mvn clean verify -Dcucumber.filter.tags="@01cddScenarioTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCDDBatchRegression
@02cddScenarioTestManual

Feature: 02 Verifying specific CDD contributions for scored customers (ODD) customers

  Scenario Outline: Verify customer's contributor in the expected value based on CUSTOMERS feed
    Given The "<customer>" is present in Customers table
    When I open NetReveal Environment
    And I wait for the "<customer>" to be out of the view V_CDD_CUSTOMER_INSCOPE
    Then I assert that "<checkName>" is contributing for "<customer>" with "<value>"

    Examples:
      | customer                 | checkName                                                 | value   |
      | P_BADNEWS_P01_ABCB       | Bad News Risk                                             | 55000   |
      | P_BADNEWS_P02_ABCB       | Bad News Risk                                             | 55000   |
      | P_BADNEWS_P03_ABCB       | Bad News Risk                                             | 5000    |
      | P_BADNEWS_N01_ABCB       | Bad News Risk                                             | 0       |
      | C_BADNEWS_P01_ABCB       | Bad News Risk                                             | 55000   |
      | C_BADNEWS_P02_ABCB       | Bad News Risk                                             | 55000   |
      | C_BADNEWS_P03_ABCB       | Bad News Risk                                             | 5000    |
      | C_BADNEWS_N01_ABCB       | Bad News Risk                                             | 0       |
      | P_BUS_RELAT_P01_ABCB     | Business relations with main customers and providers Risk | 3       |
      | P_BUS_RELAT_P02_ABCB     | Business relations with main customers and providers Risk | 5000    |
      | P_BUS_RELAT_N01_ABCB     | Business relations with main customers and providers Risk | 0       |
      | C_BUS_RELAT_P01_ABCB     | Business relations with main customers and providers Risk | 3       |
      | C_BUS_RELAT_P02_ABCB     | Business relations with main customers and providers Risk | 5000    |
      | C_BUS_RELAT_N01_ABCB     | Business relations with main customers and providers Risk | 0       |
      | P_CLASSBENEF_P01_ABCB    | Class of beneficiaries Risk                               | 2       |
      | P_CLASSBENEF_P02_ABCB    | Class of beneficiaries Risk                               | 2       |
      | C_CLASSBENEF_N01_ABCB    | Class of beneficiaries Risk                               | 0       |
      | P_CUST_BEHAV_P01_ABCB    | Customer behaviour risk                                   | 5000    |
      | C_CUST_BEHAV_P02_ABCB    | Customer behaviour risk                                   | 5000    |
      | P_CUST_BEHAV_N01_ABCB    | Customer behaviour risk                                   | 0       |
      | P_CUST_BEHAV_N02_ABCB    | Customer behaviour risk                                   | 0       |
      | P_CHANNEL_P01_ABCB       | Delivery Channel Risk                                     | 1       |
      | P_CHANNEL_P02_ABCB       | Delivery Channel Risk                                     | 2       |
      | C_CHANNEL_P01_ABCB       | Delivery Channel Risk                                     | 1       |
      | C_CHANNEL_P02_ABCB       | Delivery Channel Risk                                     | 2       |
      | P_CHANNEL_N01_ABCB       | Delivery Channel Risk                                     | 0       |
      | P_UNWANTED_P01_ABCB      | Unwanted Flag Risk                                        | 1000000 |
      | C_UNWANTED_P01_ABCB      | Unwanted Flag Risk                                        | 1000000 |
      | P_UNWANTED_N01_ABCB      | Unwanted Flag Risk                                        | 0       |
      | P_MAINPLACE_P01_ABCB     | Main place of Business risk                               | 55000   |
      | C_MAINPLACE_P01_ABCB     | Main place of Business risk                               | 55000   |
      | P_MAINPLACE_N01_ABCB     | Main place of Business risk                               | 0       |
      | P_PEP_INGESTED_P01_ABCB  | PEP Ingested Status Risk                                  | 55000   |
      | P_PEP_INGESTED_N01_ABCB  | PEP Ingested Status Risk                                  | 0       |
      | P_RCA_P01_ABCB           | RCA Status Risk                                           | 55000   |
      | C_RCA_P01_ABCB           | RCA Status Risk                                           | 55000   |
      | P_RCA_N01_ABCB           | RCA Status Risk                                           | 0       |
      | P_RELEVANT_P01_ABCB      | Relevant Links Risk                                       | 55000   |
      | C_RELEVANT_P01_ABCB      | Relevant Links Risk                                       | 55000   |
      | P_RELEVANT_N01_ABCB      | Relevant Links Risk                                       | 0       |
      | P_SOURCEFUNDS_P01_ABCB   | Source Of Funds Risk                                      | 1       |
      | P_SOURCEFUNDS_P02_ABCB   | Source Of Funds Risk                                      | 2       |
      | C_SOURCEFUNDS_P01_ABCB   | Source Of Funds Risk                                      | 1       |
      | C_SOURCEFUNDS_P02_ABCB   | Source Of Funds Risk                                      | 2       |
      | P_SOURCEFUNDS_N01_ABCB   | Source Of Funds Risk                                      | 0       |
      | P_POSITION_HELD_P01_ABCB | Position Held Risk                                        | 1500    |
      | P_POSITION_HELD_P02_ABCB | Position Held Risk                                        | 1       |
      | P_POSITION_HELD_N01_ABCB | Position Held Risk                                        | 0       |
      | P_SECOND_SAR_P01_ABCB    | Second Level SAR Risk                                     | 55100   |
      | C_SECOND_SAR_P01_ABCB    | Second Level SAR Risk                                     | 55100   |
      | P_SECOND_SAR_N01_ABCB    | Second Level SAR Risk                                     | 0       |
      | P_SECOND_SAR_N02_ABCB    | Second Level SAR Risk                                     | 0       |
      | P_PREPAID_P01_ABCB       | Number of prepaid cards Risk                              | 3       |
      | P_PREPAID_P02_ABCB       | Number of prepaid cards Risk                              | 4       |
      | C_PREPAID_P01_ABCB       | Number of prepaid cards Risk                              | 3       |
      | C_PREPAID_P02_ABCB       | Number of prepaid cards Risk                              | 4       |
      | P_PREPAID_N01_ABCB       | Number of prepaid cards Risk                              | 0       |
      | P_SAFEDEPOSIT_P01_ABCB   | Number of safe deposit boxes Risk                         | 1       |
      | P_SAFEDEPOSIT_P02_ABCB   | Number of safe deposit boxes Risk                         | 2       |
      | C_SAFEDEPOSIT_P01_ABCB   | Number of safe deposit boxes Risk                         | 1       |
      | C_SAFEDEPOSIT_P02_ABCB   | Number of safe deposit boxes Risk                         | 2       |
      | P_SAFEDEPOSIT_N01_ABCB   | Number of safe deposit boxes Risk                         | 0       |
      | C_COUNTRYINCORP_P01_ABCB | Country of incorporation  Risk                            | 1500    |
      | C_COUNTRYINCORP_N01_ABCB | Country of incorporation  Risk                            | 0       |
      | C_LEGALADRESS_P01_ABCB   | Country of legal address Risk                             | 55000   |
      | C_LEGALADRESS_N01_ABCB   | Country of legal address Risk                             | 0       |
      | P_ORIGIN_P01_ABCB        | Country of Origin Risk                                    | 1500    |
      | P_ORIGIN_N01_ABCB        | Country of Origin Risk                                    | 0       |
      | P_CRIMTERROR_P01_ABCB    | Criminal Terrorism Allegation Risk                        | 55000   |
      | C_CRIMTERROR_P01_ABCB    | Criminal Terrorism Allegation Risk                        | 55000   |
      | P_CRIMTERROR_N01_ABCB    | Criminal Terrorism Allegation Risk                        | 0       |
      | P_EMPLOYMENT_P01_ABCB    | Employment Status Risk                                    | 2       |
      | C_EMPLOYMENT_P01_ABCB    | Employment Status Risk                                    | 2       |
      | P_EMPLOYMENT_N01_ABCB    | Employment Status Risk                                    | 0       |
      | P_INTABILCODE_P01_ABCB   | Intabil Code Risk                                         | 5000    |
      | C_INTABILCODE_P01_ABCB   | Intabil Code Risk                                         | 5000    |
      | P_INTABILCODE_N01_ABCB   | Intabil Code Risk                                         | 0       |
      | P_INTABILCODE_N02_ABCB   | Intabil Code Risk                                         | 0       |
      | C_HIGHSECTOR_P01_ABCB    | Links to high risk sectors Risk                           | 1       |
      | P_HIGHSECTOR_N01_ABCB    | Links to high risk sectors Risk                           | 0       |
      | P_NATIONALITY_P01_ABCB   | Nationality Risk                                          | 0       |
      | P_NATIONALITY_N01_ABCB   | Nationality Risk                                          | 0       |
      | P_RESIDENCE_P01_ABCB     | Residence Risk                                            | 0       |
      | P_RESIDENCE_N01_ABCB     | Residence Risk                                            | 0       |
      | P_AFC_P01_ABCB           | AFC analysis Legal proceedings Risk                       | 5000    |
      | C_AFC_P01_ABCB           | AFC analysis Legal proceedings Risk                       | 5000    |
      | P_SOURCEWEALTH_P01_ABCB  | Source of Wealth Risk                                     | 5000    |
      | C_SOURCEWEALTH_P01_ABCB  | Source of Wealth Risk                                     | 5000    |
      | P_SOURCEWEALTH_N01_ABCB  | Source of Wealth Risk                                     | 0       |
      | C_BEARER_P01_ABCB        | Companies issuing bearer shares risk                      | 55000   |
      | C_BEARER_N01_ABCB        | Companies issuing bearer shares risk                      | 0       |
      | C_ARMAMENTS_P01_ABCB     | Armaments Flag Risk                                       | 5000    |
      | C_ARMAMENTS_N01_ABCB     | Armaments Flag Risk                                       | 0       |
      | P_TRUSTEE_P01_ABCB       | Trustee Risk                                              | 55000   |
      | C_TRUSTEE_P01_ABCB       | Trustee Risk                                              | 55000   |
      | P_TRUSTEE_N01_ABCB       | Trustee Risk                                              | 0       |
      | C_COMPANYFORM_P01_ABCB   | Company Form Risk                                         | 5000    |
      | C_COMPANYFORM_N01_ABCB   | Company Form Risk                                         | 0       |
      | P_COMPLIANCE_P01_ABCB    | Compliance Risk                                           | 0       |
      | C_COMPLIANCE_P01_ABCB    | Compliance Risk                                           | 0       |
      | P_COMPLIANCE1_P01_ABCB   | Compliance Risk 1                                         | 0       |
      | C_COMPLIANCE1_P01_ABCB   | Compliance Risk 1                                         | 0       |
      | P_COMPLIANCE1_N01_ABCB   | Compliance Risk 1                                         | 0       |
      | P_COMPLIANCE2_P01_ABCB   | Compliance Risk 2                                         | 0       |
      | C_COMPLIANCE2_P01_ABCB   | Compliance Risk 2                                         | 0       |
      | P_COMPLIANCE2_N01_ABCB   | Compliance Risk 2                                         | 0       |
      | P_COMPLIANCE3_P01_ABCB   | Compliance Risk 3                                         | 0       |
      | C_COMPLIANCE3_P01_ABCB   | Compliance Risk 3                                         | 0       |
      | P_COMPLIANCE3_N01_ABCB   | Compliance Risk 3                                         | 0       |
      | P_BREL_NUMBER_P01_ABCB   | Business Relationship Number Risk                         | 2       |
      | C_BREL_NUMBER_P01_ABCB   | Business Relationship Number Risk                         | 2       |
      | P_BREL_NUMBER_N01_ABCB   | Business Relationship Number Risk                         | 0       |
      | C_BREL_NUMBER_N02_ABCB   | Business Relationship Number Risk                         | 0       |
      | P_FACE2FACE_P01_ABCB     | Face-To-Face Risk                                         | 55000   |
      | C_FACE2FACE_P01_ABCB     | Face-To-Face Risk                                         | 55000   |
      | P_FACE2FACE_N01_ABCB     | Face-To-Face Risk                                         | 0       |
      | C_FACE2FACE_N02_ABCB     | Face-To-Face Risk                                         | 0       |
      | P_CUSTSEGMENT_P01_ABCB   | Customer Segment Risk                                     | 3       |
      | C_CUSTSEGMENT_P01_ABCB   | Customer Segment Risk                                     | 3       |
      | P_CUSTSEGMENT_N01_ABCB   | Customer Segment Risk                                     | 0       |
      | P_RESIDENCYFLAG_P01_ABCB | Residency Flag Risk                                       | 5000    |
      | P_RESIDENCYFLAG_N01_ABCB | Residency Flag Risk                                       | 0       |
      | P_ECONOMIC_P01_ABCB      | Economic Group Risk                                       | 55100   |
      | C_ECONOMIC_P01_ABCB      | Economic Group Risk                                       | 55100   |
      | P_ECONOMIC_N01_ABCB      | Economic Group Risk                                       | 0       |
      | P_ACTIVEWLM_P01_ABCB     | Active WLM Alert Risk                                     | 55000   |
      | C_ACTIVEWLM_P01_ABCB     | Active WLM Alert Risk                                     | 55000   |
      | P_CASHTURNOVER_P01_ABCB  | Cash Turnover Risk                                        | 0       |
      | C_CASHTURNOVER_P01_ABCB  | Cash Turnover Risk                                        | 0       |
      | P_CASHTURNOVER_N01_ABCB  | Cash Turnover Risk                                        | 0       |
      | C_COMPLEX_P01_ABCB       | Complex Ownership Risk                                    | 0       |
      | C_COMPLEX_N01_ABCB       | Complex Ownership Risk                                    | 0       |
      | P_COMPLEX_P01_ABCB       | Complex Ownership Risk                                    | 0       |
      | C_NOMINEE_P01_ABCB       | Nominee Shareholder Risk                                  | 0       |
      | C_NOMINEE_N01_ABCB       | Nominee Shareholder Risk                                  | 0       |
      | P_NOMINEE_N02_ABCB       | Nominee Shareholder Risk                                  | 0       |
      | C_HEADOFFICE_P01_ABCB    | Head Office Provider Risk                                 | 0       |
      | C_HEADOFFICE_N01_ABCB    | Head Office Provider Risk                                 | 0       |
      | P_HEADOFFICE_N02_ABCB    | Head Office Provider Risk                                 | 0       |
      | C_OFFSHORECOMP_P01_ABCB  | Offshore Companies in the Ownership Structure Risk        | 0       |
      | C_OFFSHORECOMP_N01_ABCB  | Offshore Companies in the Ownership Structure Risk        | 0       |
      | P_OFFSHORECOMP_N02_ABCB  | Offshore Companies in the Ownership Structure Risk        | 0       |
      | C_OFFSHORELEG_P01_ABCB   | Offshore legal Person Risk                                | 55000   |
      | C_OFFSHORELEG_N01_ABCB   | Offshore legal Person Risk                                | 0       |
      | P_OFFSHORELEG_N02_ABCB   | Offshore legal Person Risk                                | 0       |
      | P_NATANDRESI_P01_ABCB    | Nationality and Residence Risk                            | 55000   |
      | P_NATANDRESI_P02_ABCB    | Nationality and Residence Risk                            | 55000   |
      | P_NATANDRESI_P03_ABCB    | Nationality and Residence Risk                            | 55000   |
      | P_NATANDRESI_N01_ABCB    | Nationality and Residence Risk                            | 0       |
      | P_MUTLIPLECASH_P01_ABCB  | Multiple Cash Transactions Risk                           | 0       |
      | C_MUTLIPLECASH_P02_ABCB  | Multiple Cash Transactions Risk                           | 0       |
      | P_MUTLIPLECASH_N01_ABCB  | Multiple Cash Transactions Risk                           | 0       |
      | P_ADVERSEMEDIA_P01_ABCB  | Adverse Media Risk                                        | 0       |
      | P_ADVERSEMEDIA_P02_ABCB  | Adverse Media Risk                                        | 0       |
      | C_ADVERSEMEDIA_P01_ABCB  | Adverse Media Risk                                        | 0       |
      | P_ADVERSEMEDIA_N01_ABCB  | Adverse Media Risk                                        | 0       |
      | P_LENGTHREL_P01_ABCB     | Length of customer relationship Risk                      | 0       |
      | C_LENGTHREL_P01_ABCB     | Length of customer relationship Risk                      | 0       |
      | P_LENGTHREL_N01_ABCB     | Length of customer relationship Risk                      | 0       |