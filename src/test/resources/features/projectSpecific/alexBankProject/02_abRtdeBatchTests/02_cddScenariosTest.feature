#mvn clean verify -Dcucumber.filter.tags="@01cddScenarioTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCDDBatchRegression
@02cddScenarioTestManualAb

Feature: 02 Verifying specific CDD contributions for scored customers (ODD) customers

  Scenario Outline: Verify customer's contributor in the expected value based on CUSTOMERS feed
    Given The "<customer>" is present in Customers table
    When I open NetReveal Environment
    And I wait for the "<customer>" to be out of the view V_CDD_CUSTOMER_INSCOPE
    Then I assert that "<checkName>" is contributing for "<customer>" with "<value>"

    Examples:
      | customer               | checkName                                                 | value   |
      | AB_P_BADNEWS_P01       | Bad News Risk                                             | 55000   |
      | AB_P_BADNEWS_P02       | Bad News Risk                                             | 55000   |
      | AB_P_BADNEWS_P03       | Bad News Risk                                             | 5000    |
      | AB_P_BADNEWS_N01       | Bad News Risk                                             | 0       |
      | AB_C_BADNEWS_P01       | Bad News Risk                                             | 55000   |
      | AB_C_BADNEWS_P02       | Bad News Risk                                             | 55000   |
      | AB_C_BADNEWS_P03       | Bad News Risk                                             | 5000    |
      | AB_C_BADNEWS_N01       | Bad News Risk                                             | 0       |
      | AB_P_BUS_RELAT_P01     | Business relations with main customers and providers Risk | 3       |
      | AB_P_BUS_RELAT_P02     | Business relations with main customers and providers Risk | 2       |
      | AB_P_BUS_RELAT_N01     | Business relations with main customers and providers Risk | 0       |
      | AB_C_BUS_RELAT_P01     | Business relations with main customers and providers Risk | 3       |
      | AB_C_BUS_RELAT_P02     | Business relations with main customers and providers Risk | 2       |
      | AB_C_BUS_RELAT_N01     | Business relations with main customers and providers Risk | 0       |
      | AB_P_CLASSBENEF_P01    | Class of beneficiaries Risk                               | 2       |
      | AB_P_CLASSBENEF_P02    | Class of beneficiaries Risk                               | 2       |
      | AB_C_CLASSBENEF_N01    | Class of beneficiaries Risk                               | 0       |
      | AB_C_CLASSBENEF_N01    | Class of beneficiaries Risk                               | 0       |
      | AB_P_CUST_BEHAV_P01    | Customer behaviour risk                                   | 5000    |
      | AB_C_CUST_BEHAV_P02    | Customer behaviour risk                                   | 5000    |
      | AB_P_CUST_BEHAV_N01    | Customer behaviour risk                                   | 0       |
      | AB_P_CUST_BEHAV_N02    | Customer behaviour risk                                   | 0       |
      | AB_P_CHANNEL_P01       | Delivery Channel Risk                                     | 55000   |
      | AB_P_CHANNEL_P02       | Delivery Channel Risk                                     | 55000   |
      | AB_C_CHANNEL_P01       | Delivery Channel Risk                                     | 55000   |
      | AB_C_CHANNEL_P02       | Delivery Channel Risk                                     | 55000   |
      | AB_P_CHANNEL_N01       | Delivery Channel Risk                                     | 0       |
      | AB_P_UNWANTED_P01      | Unwanted Flag Risk                                        | 1000000 |
      | AB_C_UNWANTED_P01      | Unwanted Flag Risk                                        | 1000000 |
      | AB_P_UNWANTED_N01      | Unwanted Flag Risk                                        | 0       |
      | AB_P_MAINPLACE_P01     | Main place of Business risk                               | 55000   |
      | AB_C_MAINPLACE_P01     | Main place of Business risk                               | 55000   |
      | AB_P_MAINPLACE_N01     | Main place of Business risk                               | 0       |
      | AB_P_PEP_INGESTED_P01  | PEP Ingested Status Risk                                  | 1000    |
      | AB_P_PEP_INGESTED_N01  | PEP Ingested Status Risk                                  | 0       |
      | AB_P_RCA_P01           | RCA Status Risk                                           | 55000   |
      | AB_C_RCA_P01           | RCA Status Risk                                           | 55000   |
      | AB_P_RCA_N01           | RCA Status Risk                                           | 0       |
      | AB_P_RELEVANT_P01      | Relevant Links Risk                                       | 55000   |
      | AB_C_RELEVANT_P01      | Relevant Links Risk                                       | 55000   |
      | AB_P_RELEVANT_N01      | Relevant Links Risk                                       | 0       |
      | AB_P_SOURCEFUNDS_P01   | Source Of Funds Risk                                      | 1       |
      | AB_P_SOURCEFUNDS_P02   | Source Of Funds Risk                                      | 2       |
      | AB_C_SOURCEFUNDS_P01   | Source Of Funds Risk                                      | 1       |
      | AB_C_SOURCEFUNDS_P02   | Source Of Funds Risk                                      | 2       |
      | AB_P_SOURCEFUNDS_N01   | Source Of Funds Risk                                      | 0       |
      | AB_P_POSITION_HELD_P01 | Position Held Risk                                        | 1500    |
      | AB_P_POSITION_HELD_P02 | Position Held Risk                                        | 1       |
      | AB_C_POSITION_HELD_N01 | Position Held Risk                                        | 0       |
      | AB_P_POSITION_HELD_N01 | Position Held Risk                                        | 0       |
      | AB_P_PREPAID_P01       | Number of prepaid cards Risk                              | 0       |
      | AB_P_PREPAID_P02       | Number of prepaid cards Risk                              | 1       |
      | AB_P_PREPAID_P03       | Number of prepaid cards Risk                              | 1       |
      | AB_P_PREPAID_P04       | Number of prepaid cards Risk                              | 2       |
      | AB_P_PREPAID_P05       | Number of prepaid cards Risk                              | 2       |
      | AB_P_PREPAID_P06       | Number of prepaid cards Risk                              | 3       |
      | AB_P_PREPAID_P07       | Number of prepaid cards Risk                              | 3       |
      | AB_P_PREPAID_P08       | Number of prepaid cards Risk                              | 4       |
      | AB_P_PREPAID_P09       | Number of prepaid cards Risk                              | 4       |
      | AB_C_PREPAID_P01       | Number of prepaid cards Risk                              | 0       |
      | AB_C_PREPAID_P02       | Number of prepaid cards Risk                              | 1       |
      | AB_C_PREPAID_P03       | Number of prepaid cards Risk                              | 1       |
      | AB_C_PREPAID_P04       | Number of prepaid cards Risk                              | 2       |
      | AB_C_PREPAID_P05       | Number of prepaid cards Risk                              | 2       |
      | AB_C_PREPAID_P06       | Number of prepaid cards Risk                              | 3       |
      | AB_C_PREPAID_P07       | Number of prepaid cards Risk                              | 3       |
      | AB_C_PREPAID_P08       | Number of prepaid cards Risk                              | 4       |
      | AB_C_PREPAID_P09       | Number of prepaid cards Risk                              | 4       |
      | AB_P_PREPAID_N01       | Number of prepaid cards Risk                              | 0       |
      | AB_P_SAFEDEPOSIT_P01   | Number of safe deposit boxes Risk                         | 150     |
      | AB_P_SAFEDEPOSIT_P02   | Number of safe deposit boxes Risk                         | 200     |
      | AB_P_SAFEDEPOSIT_P03   | Number of safe deposit boxes Risk                         | 250     |
      | AB_P_SAFEDEPOSIT_P04   | Number of safe deposit boxes Risk                         | 250     |
      | AB_C_SAFEDEPOSIT_P01   | Number of safe deposit boxes Risk                         | 150     |
      | AB_C_SAFEDEPOSIT_P02   | Number of safe deposit boxes Risk                         | 200     |
      | AB_C_SAFEDEPOSIT_P03   | Number of safe deposit boxes Risk                         | 250     |
      | AB_C_SAFEDEPOSIT_P04   | Number of safe deposit boxes Risk                         | 250     |
      | AB_P_SAFEDEPOSIT_N01   | Number of safe deposit boxes Risk                         | 0       |
      | AB_C_COUNTRYINCORP_P01 | Country of incorporation  Risk                            | 1500    |
      | AB_P_COUNTRYINCORP_N01 | Country of incorporation  Risk                            | 0       |
      | AB_C_COUNTRYINCORP_N01 | Country of incorporation  Risk                            | 0       |
      | AB_C_LEGALADRESS_P01   | Country of legal address Risk                             | 55000   |
      | AB_P_LEGALADRESS_N01   | Country of legal address Risk                             | 0       |
      | AB_C_LEGALADRESS_N01   | Country of legal address Risk                             | 0       |
      | AB_P_ORIGIN_P01        | Country of Origin Risk                                    | 1500    |
      | AB_P_ORIGIN_N01        | Country of Origin Risk                                    | 0       |
      | AB_C_ORIGIN_N02        | Country of Origin Risk                                    | 0       |
      | AB_P_CRIMTERROR_P01    | Criminal Terrorism Allegation Risk                        | 55000   |
      | AB_C_CRIMTERROR_N01    | Criminal Terrorism Allegation Risk                        | 0       |
      | AB_P_CRIMTERROR_N01    | Criminal Terrorism Allegation Risk                        | 0       |
      | AB_P_EMPLOYMENT_P01    | Employment Status Risk                                    | 1       |
      | AB_C_EMPLOYMENT_P01    | Employment Status Risk                                    | 1       |
      | AB_P_EMPLOYMENT_N01    | Employment Status Risk                                    | 0       |
      | AB_P_INTABILCODE_P01   | Intabil Code Risk                                         | 5000    |
      | AB_C_INTABILCODE_P01   | Intabil Code Risk                                         | 5000    |
      | AB_P_INTABILCODE_N01   | Intabil Code Risk                                         | 0       |
      | AB_P_INTABILCODE_N02   | Intabil Code Risk                                         | 0       |
      | AB_C_HIGHSECTOR_P01    | Links to high risk sectors Risk                           | 200     |
      | AB_C_HIGHSECTOR_P02    | Links to high risk sectors Risk                           | 200     |
      | AB_C_HIGHSECTOR_P03    | Links to high risk sectors Risk                           | 1       |
      | AB_P_HIGHSECTOR_N01    | Links to high risk sectors Risk                           | 0       |
      | AB_P_NATIONALITY_P01   | Nationality Risk                                          | 5000    |
      | AB_C_NATIONALITY_N01   | Nationality Risk                                          | 0       |
      | AB_P_RESIDENCE_P01     | Residence Risk                                            | 55000   |
      | AB_C_RESIDENCE_N01     | Residence Risk                                            | 0       |
      | AB_P_AFC_P01           | AFC analysis Legal proceedings Risk                       | 5000    |
      | AB_C_AFC_P01           | AFC analysis Legal proceedings Risk                       | 5000    |
      | AB_P_AFC_N01           | AFC analysis Legal proceedings Risk                       | 0       |
      | AB_P_SOURCEWEALTH_P01  | Source of Wealth Risk                                     | 300     |
      | AB_C_SOURCEWEALTH_P01  | Source of Wealth Risk                                     | 300     |
      | AB_P_SOURCEWEALTH_N01  | Source of Wealth Risk                                     | 300     |
      | AB_C_BEARER_P01        | Companies issuing bearer shares risk                      | 55000   |
      | AB_C_BEARER_N01        | Companies issuing bearer shares risk                      | 0       |
      | AB_C_ARMAMENTS_P01     | Armaments Flag Risk                                       | 5000    |
      | AB_C_ARMAMENTS_N01     | Armaments Flag Risk                                       | 0       |
      | AB_P_ARMAMENTS_N02     | Armaments Flag Risk                                       | 0       |
      | AB_P_TRUSTEE_P01       | Trustee Risk                                              | 5000    |
      | AB_C_TRUSTEE_P01       | Trustee Risk                                              | 5000    |
      | AB_P_TRUSTEE_N01       | Trustee Risk                                              | 0       |
      | AB_C_COMPANYFORM_P01   | Company Form Risk                                         | 5000    |
      | AB_C_COMPANYFORM_N01   | Company Form Risk                                         | 0       |
      | AB_P_COMPANYFORM_N01   | Company Form Risk                                         | 0       |
      | AB_P_COMPLIANCE_P01    | Compliance Risk                                           | 0       |
      | AB_C_COMPLIANCE_P01    | Compliance Risk                                           | 0       |
      | AB_P_COMPLIANCE1_P01   | Compliance Risk 1                                         | 5000    |
      | AB_C_COMPLIANCE1_P01   | Compliance Risk 1                                         | 5000    |
      | AB_P_COMPLIANCE1_N01   | Compliance Risk 1                                         | 0       |
      | AB_P_COMPLIANCE2_P01   | Compliance Risk 2                                         | 55000   |
      | AB_C_COMPLIANCE2_P01   | Compliance Risk 2                                         | 55000   |
      | AB_P_COMPLIANCE2_N01   | Compliance Risk 2                                         | 0       |
      | AB_P_COMPLIANCE3_P01   | Compliance Risk 3                                         | 55000   |
      | AB_C_COMPLIANCE3_P01   | Compliance Risk 3                                         | 55000   |
      | AB_P_COMPLIANCE3_N01   | Compliance Risk 3                                         | 0       |
      | AB_P_BREL_NUMBER_P01   | Business Relationship Number Risk                         | 2       |
      | AB_C_BREL_NUMBER_P01   | Business Relationship Number Risk                         | 2       |
      | AB_P_BREL_NUMBER_N01   | Business Relationship Number Risk                         | 0       |
      | AB_C_BREL_NUMBER_N02   | Business Relationship Number Risk                         | 0       |
      | AB_P_FACE2FACE_P01     | Face-To-Face Risk                                         | 55000   |
      | AB_C_FACE2FACE_P01     | Face-To-Face Risk                                         | 55000   |
      | AB_P_FACE2FACE_N01     | Face-To-Face Risk                                         | 0       |
      | AB_C_FACE2FACE_N02     | Face-To-Face Risk                                         | 0       |
      | AB_P_CUSTSEGMENT_P01   | Customer Segment Risk                                     | 5000    |
      | AB_C_CUSTSEGMENT_P01   | Customer Segment Risk                                     | 5000    |
      | AB_P_CUSTSEGMENT_N01   | Customer Segment Risk                                     | 0       |
      | AB_P_RESIDENCYFLAG_P01 | Residency Flag Risk                                       | 1500    |
      | AB_C_RESIDENCYFLAG_N01 | Residency Flag Risk                                       | 0       |
      | AB_P_RESIDENCYFLAG_N01 | Residency Flag Risk                                       | 0       |
      | AB_P_ECONOMIC_P01      | Economic Group Risk (a.k.a. Economic Group Contamination) | 80      |
      | AB_C_ECONOMIC_P01      | Economic Group Risk (a.k.a. Economic Group Contamination) | 80      |
      | AB_P_ECONOMIC_N01      | Economic Group Risk (a.k.a. Economic Group Contamination) | 0       |
      | AB_P_ACTIVEWLM_P01     | Active WLM Alert Risk                                     | 55000   |
      | AB_C_ACTIVEWLM_P01     | Active WLM Alert Risk                                     | 55000   |
