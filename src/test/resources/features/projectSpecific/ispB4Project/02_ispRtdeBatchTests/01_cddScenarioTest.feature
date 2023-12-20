#mvn clean verify -Dcucumber.filter.tags="@01cddScenarioTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspRtde
@IspCdd
@01cddScenarioTest

Feature: 01 Verifying specific CDD contributions for scored customers (ODD) customers

  Scenario Outline:
    Given The "<customer>" is present in Customers table
    When I open NetReveal Environment
    And I wait for the "<customer>" to be out of the view V_CDD_CUSTOMER_INSCOPE
    Then I assert that "<checkName>" is contributing for "<customer>" with "<value>"
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with id "<customer>"
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I submit customer for rescore with "Rescore required" reason on Customer Details Page
    And I wait for the "<customer>" to be out of the view V_CDD_CUSTOMER_INSCOPE
    Then I assert that "<checkName>" is contributing for "<customer>" with "<value>"

    Examples:
      | customer            | checkName                                                 | value   |
      | 80026_AFCANAL_P01_C | AFC analysis Legal proceedings Risk                       | 5000    |
      | 80026_AFCANAL_P01_P | AFC analysis Legal proceedings Risk                       | 5000    |
      | 80026_ARMAFLG_P01_C | Armaments Flag Risk                                       | 5000    |
      | 80026_BADNEWS_P01_C | Bad News Risk                                             | 55000   |
      | 80026_BADNEWS_P01_P | Bad News Risk                                             | 55000   |
      | 80026_BEARSHR_P01_C | Companies issuing bearer shares risk                      | 55000   |
      | 80026_BUSRELA_P01_C | Business relations with main customers and providers Risk | 2       |
      | 80026_BUSRELA_P01_P | Business relations with main customers and providers Risk | 2       |
      | 80026_BUSRLNO_P01_C | Business Relationship Number Risk                         | 2       |
      | 80026_BUSRLNO_P01_C | Customer Segment Risk                                     | 5000    |
      | 80026_BUSRLNO_P01_P | Business Relationship Number Risk                         | 2       |
      | 80026_BUSRLNO_P01_P | Customer Segment Risk                                     | 5000    |
      | 80026_CLBENEF_P01_C | Class of beneficiaries Risk                               | 150     |
      | 80026_CMPFORM_P01_C | Company Form Risk                                         | 5000    |
      | 80026_COMPLI1_P01_C | Compliance Risk 1                                         | 5000    |
      | 80026_COMPLI1_P01_P | Compliance Risk 1                                         | 5000    |
      | 80026_COMPLI2_P01_C | Compliance Risk 2                                         | 55000   |
      | 80026_COMPLI2_P01_P | Compliance Risk 2                                         | 55000   |
      | 80026_COMPLI3_P01_C | Compliance Risk 3                                         | 55000   |
      | 80026_COMPLI3_P01_P | Compliance Risk 3                                         | 55000   |
      | 80026_CRTERAL_P01_C | Bad News Risk                                             | 55000   |
      | 80026_CRTERAL_P01_P | Bad News Risk                                             | 55000   |
      | 80026_CTRYINC_P01_C | Country of incorporation  Risk                            | 1500    |
      | 80026_CTRYLAD_P01_C | Country of legal address Risk                             | 55000   |
      | 80026_CTRYORN_P01_P | Country of Origin Risk                                    | 1500    |
      | 80026_CUSBEHA_P01_P | Customer behaviour risk                                   | 5000    |
      | 80026_CUSSEGM_P01_C | Customer Segment Risk                                     | 5000    |
      | 80026_CUSSEGM_P01_P | Customer Segment Risk                                     | 5000    |
      | 80026_DELCHAN_P01_C | Delivery Channel Risk                                     | 55000   |
      | 80026_DELCHAN_P01_P | Delivery Channel Risk                                     | 55000   |
      | 80026_EMPSTAT_P01_C | Employment Status Risk                                    | 1       |
      | 80026_EMPSTAT_P01_P | Employment Status Risk                                    | 1       |
      | 80026_FACETOF_P01_C | Face-To-Face Risk                                         | 55000   |
      | 80026_FACETOF_P01_P | Face-To-Face Risk                                         | 55000   |
      | 80026_INTCODE_P01_C | Intabil Code Risk                                         | 5000    |
      | 80026_INTCODE_P01_P | Intabil Code Risk                                         | 5000    |
      | 80026_MAINPLC_P01_C | Main place of Business risk                               | 55000   |
      | 80026_MAINPLC_P01_P | Main place of Business risk                               | 55000   |
      | 80026_NATIONT_P01_P | Nationality Risk                                          | 1500    |
      | 80026_NOBOXES_P01_C | Number of safe deposit boxes Risk                         | 250     |
      | 80026_NOBOXES_P01_P | Number of safe deposit boxes Risk                         | 250     |
      | 80026_NOPRCRD_P01_C | Number of prepaid cards Risk                              | 4       |
      | 80026_NOPRCRD_P01_P | Number of prepaid cards Risk                              | 4       |
      | 80026_PEPINGD_P01_P | PEP Ingested Status Risk                                  | 55000   |
      | 80026_POSHELD_P01_P | Position Held Risk                                        | 150     |
      | 80026_RCASTAT_P01_C | RCA Status Risk                                           | 55000   |
      | 80026_RCASTAT_P01_P | RCA Status Risk                                           | 55000   |
      | 80026_RELLINK_P01_C | Relevant Links Risk                                       | 55000   |
      | 80026_RELLINK_P01_P | Relevant Links Risk                                       | 55000   |
      | 80026_RESIDEN_P01_P | Residence Risk                                            | 55000   |
      | 80026_RESIDFL_P01_P | Residency Flag Risk                                       | 5000    |
      | 80026_SECTORS_P01_C | Links to high risk sectors Risk                           | 200     |
      | 80026_SLVLSAR_P01_C | Second Level SAR Risk                                     | 5500    |
      | 80026_SLVLSAR_P01_P | Second Level SAR Risk                                     | 5500    |
      | 80026_SRCFUND_P01_C | Source Of Funds Risk                                      | 3       |
      | 80026_SRCFUND_P01_P | Source Of Funds Risk                                      | 3       |
      | 80026_SRCWLTH_P01_C | Source of Wealth Risk                                     | 300     |
      | 80026_SRCWLTH_P01_P | Source of Wealth Risk                                     | 300     |
      | 80026_TRUSTEE_P01_C | Trustee Risk                                              | 5000    |
      | 80026_TRUSTEE_P01_P | Trustee Risk                                              | 5000    |
      | 80026_UNWFLAG_P01_C | Unwanted Flag Risk                                        | 1000000 |
      | 80026_UNWFLAG_P01_P | Unwanted Flag Risk                                        | 1000000 |
      | 80031_AFCANAL_P01_C | AFC analysis Legal proceedings Risk                       | 5000    |
      | 80031_AFCANAL_P01_P | AFC analysis Legal proceedings Risk                       | 5000    |
      | 80031_ARMAFLG_P01_C | Armaments Flag Risk                                       | 5000    |
      | 80031_BADNEWS_P01_C | Bad News Risk                                             | 55000   |
      | 80031_BADNEWS_P01_P | Bad News Risk                                             | 55000   |
      | 80031_BEARSHR_P01_C | Companies issuing bearer shares risk                      | 55000   |
      | 80031_BUSRELA_P01_C | Business relations with main customers and providers Risk | 2       |
      | 80031_BUSRELA_P01_P | Business relations with main customers and providers Risk | 2       |
      | 80031_BUSRLNO_P01_C | Business Relationship Number Risk                         | 2       |
      | 80031_BUSRLNO_P01_C | Customer Segment Risk                                     | 5000    |
      | 80031_BUSRLNO_P01_P | Business Relationship Number Risk                         | 2       |
      | 80031_BUSRLNO_P01_P | Customer Segment Risk                                     | 5000    |
      | 80031_CLBENEF_P01_C | Class of beneficiaries Risk                               | 150     |
      | 80031_CMPFORM_P01_C | Company Form Risk                                         | 5000    |
      | 80031_COMPLI1_P01_C | Compliance Risk 1                                         | 5000    |
      | 80031_COMPLI1_P01_P | Compliance Risk 1                                         | 5000    |
      | 80031_COMPLI2_P01_C | Compliance Risk 2                                         | 55000   |
      | 80031_COMPLI2_P01_P | Compliance Risk 2                                         | 55000   |
      | 80031_COMPLI3_P01_C | Compliance Risk 3                                         | 55000   |
      | 80031_COMPLI3_P01_P | Compliance Risk 3                                         | 55000   |
      | 80031_CRTERAL_P01_C | Bad News Risk                                             | 55000   |
      | 80031_CRTERAL_P01_P | Bad News Risk                                             | 55000   |
      | 80031_CTRYINC_P01_C | Country of incorporation  Risk                            | 1500    |
      | 80031_CTRYLAD_P01_C | Country of legal address Risk                             | 55000   |
      | 80031_CTRYORN_P01_P | Country of Origin Risk                                    | 1500    |
      | 80031_CUSBEHA_P01_P | Customer behaviour risk                                   | 5000    |
      | 80031_CUSSEGM_P01_C | Customer Segment Risk                                     | 5000    |
      | 80031_CUSSEGM_P01_P | Customer Segment Risk                                     | 5000    |
      | 80031_DELCHAN_P01_C | Delivery Channel Risk                                     | 55000   |
      | 80031_DELCHAN_P01_P | Delivery Channel Risk                                     | 55000   |
      | 80031_EMPSTAT_P01_C | Employment Status Risk                                    | 1       |
      | 80031_EMPSTAT_P01_P | Employment Status Risk                                    | 1       |
      | 80031_FACETOF_P01_C | Face-To-Face Risk                                         | 55000   |
      | 80031_FACETOF_P01_P | Face-To-Face Risk                                         | 55000   |
      | 80031_INTCODE_P01_C | Intabil Code Risk                                         | 5000    |
      | 80031_INTCODE_P01_P | Intabil Code Risk                                         | 5000    |
      | 80031_MAINPLC_P01_C | Main place of Business risk                               | 55000   |
      | 80031_MAINPLC_P01_P | Main place of Business risk                               | 55000   |
      | 80031_NATIONT_P01_P | Nationality Risk                                          | 1500    |
      | 80031_NOBOXES_P01_C | Number of safe deposit boxes Risk                         | 250     |
      | 80031_NOBOXES_P01_P | Number of safe deposit boxes Risk                         | 250     |
      | 80031_NOPRCRD_P01_C | Number of prepaid cards Risk                              | 4       |
      | 80031_NOPRCRD_P01_P | Number of prepaid cards Risk                              | 4       |
      | 80031_PEPINGD_P01_P | PEP Ingested Status Risk                                  | 55000   |
      | 80031_POSHELD_P01_P | Position Held Risk                                        | 150     |
      | 80031_RCASTAT_P01_C | RCA Status Risk                                           | 55000   |
      | 80031_RCASTAT_P01_P | RCA Status Risk                                           | 55000   |
      | 80031_RELLINK_P01_C | Relevant Links Risk                                       | 55000   |
      | 80031_RELLINK_P01_P | Relevant Links Risk                                       | 55000   |
      | 80031_RESIDEN_P01_P | Residence Risk                                            | 55000   |
      | 80031_RESIDFL_P01_P | Residency Flag Risk                                       | 5000    |
      | 80031_SECTORS_P01_C | Links to high risk sectors Risk                           | 200     |
      | 80031_SLVLSAR_P01_C | Second Level SAR Risk                                     | 5500    |
      | 80031_SLVLSAR_P01_P | Second Level SAR Risk                                     | 5500    |
      | 80031_SRCFUND_P01_C | Source Of Funds Risk                                      | 3       |
      | 80031_SRCFUND_P01_P | Source Of Funds Risk                                      | 3       |
      | 80031_SRCWLTH_P01_C | Source of Wealth Risk                                     | 300     |
      | 80031_SRCWLTH_P01_P | Source of Wealth Risk                                     | 300     |
      | 80031_TRUSTEE_P01_C | Trustee Risk                                              | 5000    |
      | 80031_TRUSTEE_P01_P | Trustee Risk                                              | 5000    |
      | 80031_UNWFLAG_P01_C | Unwanted Flag Risk                                        | 1000000 |
      | 80031_UNWFLAG_P01_P | Unwanted Flag Risk                                        | 1000000 |
      | 80007_AFCANAL_P01_C | AFC analysis Legal proceedings Risk                       | 5000    |
      | 80007_AFCANAL_P01_P | AFC analysis Legal proceedings Risk                       | 5000    |
      | 80007_ARMAFLG_P01_C | Armaments Flag Risk                                       | 5000    |
      | 80007_BADNEWS_P01_C | Bad News Risk                                             | 55000   |
      | 80007_BADNEWS_P01_P | Bad News Risk                                             | 55000   |
      | 80007_BEARSHR_P01_C | Companies issuing bearer shares risk                      | 55000   |
      | 80007_BUSRELA_P01_C | Business relations with main customers and providers Risk | 2       |
      | 80007_BUSRELA_P01_P | Business relations with main customers and providers Risk | 2       |
      | 80007_BUSRLNO_P01_C | Business Relationship Number Risk                         | 2       |
      | 80007_BUSRLNO_P01_C | Customer Segment Risk                                     | 5000    |
      | 80007_BUSRLNO_P01_P | Business Relationship Number Risk                         | 2       |
      | 80007_BUSRLNO_P01_P | Customer Segment Risk                                     | 5000    |
      | 80007_CLBENEF_P01_C | Class of beneficiaries Risk                               | 150     |
      | 80007_CMPFORM_P01_C | Company Form Risk                                         | 5000    |
      | 80007_COMPLI1_P01_C | Compliance Risk 1                                         | 5000    |
      | 80007_COMPLI1_P01_P | Compliance Risk 1                                         | 5000    |
      | 80007_COMPLI2_P01_C | Compliance Risk 2                                         | 55000   |
      | 80007_COMPLI2_P01_P | Compliance Risk 2                                         | 55000   |
      | 80007_COMPLI3_P01_C | Compliance Risk 3                                         | 55000   |
      | 80007_COMPLI3_P01_P | Compliance Risk 3                                         | 55000   |
      | 80007_CRTERAL_P01_C | Bad News Risk                                             | 55000   |
      | 80007_CRTERAL_P01_P | Bad News Risk                                             | 55000   |
      | 80007_CTRYINC_P01_C | Country of incorporation  Risk                            | 1500    |
      | 80007_CTRYLAD_P01_C | Country of legal address Risk                             | 55000   |
      | 80007_CTRYORN_P01_P | Country of Origin Risk                                    | 1500    |
      | 80007_CUSBEHA_P01_P | Customer behaviour risk                                   | 5000    |
      | 80007_CUSSEGM_P01_C | Customer Segment Risk                                     | 5000    |
      | 80007_CUSSEGM_P01_P | Customer Segment Risk                                     | 5000    |
      | 80007_DELCHAN_P01_C | Delivery Channel Risk                                     | 55000   |
      | 80007_DELCHAN_P01_P | Delivery Channel Risk                                     | 55000   |
      | 80007_EMPSTAT_P01_C | Employment Status Risk                                    | 1       |
      | 80007_EMPSTAT_P01_P | Employment Status Risk                                    | 1       |
      | 80007_FACETOF_P01_C | Face-To-Face Risk                                         | 55000   |
      | 80007_FACETOF_P01_P | Face-To-Face Risk                                         | 55000   |
      | 80007_INTCODE_P01_C | Intabil Code Risk                                         | 5000    |
      | 80007_INTCODE_P01_P | Intabil Code Risk                                         | 5000    |
      | 80007_MAINPLC_P01_C | Main place of Business risk                               | 55000   |
      | 80007_MAINPLC_P01_P | Main place of Business risk                               | 55000   |
      | 80007_NATIONT_P01_P | Nationality Risk                                          | 1500    |
      | 80007_NOBOXES_P01_C | Number of safe deposit boxes Risk                         | 250     |
      | 80007_NOBOXES_P01_P | Number of safe deposit boxes Risk                         | 250     |
      | 80007_NOPRCRD_P01_C | Number of prepaid cards Risk                              | 4       |
      | 80007_NOPRCRD_P01_P | Number of prepaid cards Risk                              | 4       |
      | 80007_PEPINGD_P01_P | PEP Ingested Status Risk                                  | 55000   |
      | 80007_POSHELD_P01_P | Position Held Risk                                        | 150     |
      | 80007_RCASTAT_P01_C | RCA Status Risk                                           | 55000   |
      | 80007_RCASTAT_P01_P | RCA Status Risk                                           | 55000   |
      | 80007_RELLINK_P01_C | Relevant Links Risk                                       | 55000   |
      | 80007_RELLINK_P01_P | Relevant Links Risk                                       | 55000   |
      | 80007_RESIDEN_P01_P | Residence Risk                                            | 55000   |
      | 80007_RESIDFL_P01_P | Residency Flag Risk                                       | 5000    |
      | 80007_SECTORS_P01_C | Links to high risk sectors Risk                           | 200     |
      | 80007_SLVLSAR_P01_C | Second Level SAR Risk                                     | 5500    |
      | 80007_SLVLSAR_P01_P | Second Level SAR Risk                                     | 5500    |
      | 80007_SRCFUND_P01_C | Source Of Funds Risk                                      | 3       |
      | 80007_SRCFUND_P01_P | Source Of Funds Risk                                      | 3       |
      | 80007_SRCWLTH_P01_C | Source of Wealth Risk                                     | 300     |
      | 80007_SRCWLTH_P01_P | Source of Wealth Risk                                     | 300     |
      | 80007_TRUSTEE_P01_C | Trustee Risk                                              | 5000    |
      | 80007_TRUSTEE_P01_P | Trustee Risk                                              | 5000    |
      | 80007_UNWFLAG_P01_C | Unwanted Flag Risk                                        | 1000000 |
      | 80007_UNWFLAG_P01_P | Unwanted Flag Risk                                        | 1000000 |
      | 00038_AFCANAL_P01_C | AFC analysis Legal proceedings Risk                       | 5000    |
      | 00038_AFCANAL_P01_P | AFC analysis Legal proceedings Risk                       | 5000    |
      | 00038_ARMAFLG_P01_C | Armaments Flag Risk                                       | 5000    |
      | 00038_BADNEWS_P01_C | Bad News Risk                                             | 55000   |
      | 00038_BADNEWS_P01_P | Bad News Risk                                             | 55000   |
      | 00038_BEARSHR_P01_C | Companies issuing bearer shares risk                      | 55000   |
      | 00038_BUSRELA_P01_C | Business relations with main customers and providers Risk | 2       |
      | 00038_BUSRELA_P01_P | Business relations with main customers and providers Risk | 2       |
      | 00038_BUSRLNO_P01_C | Business Relationship Number Risk                         | 2       |
      | 00038_BUSRLNO_P01_C | Customer Segment Risk                                     | 5000    |
      | 00038_BUSRLNO_P01_P | Business Relationship Number Risk                         | 2       |
      | 00038_BUSRLNO_P01_P | Customer Segment Risk                                     | 5000    |
      | 00038_CLBENEF_P01_C | Class of beneficiaries Risk                               | 150     |
      | 00038_CMPFORM_P01_C | Company Form Risk                                         | 5000    |
      | 00038_COMPLI1_P01_C | Compliance Risk 1                                         | 5000    |
      | 00038_COMPLI1_P01_P | Compliance Risk 1                                         | 5000    |
      | 00038_COMPLI2_P01_C | Compliance Risk 2                                         | 55000   |
      | 00038_COMPLI2_P01_P | Compliance Risk 2                                         | 55000   |
      | 00038_COMPLI3_P01_C | Compliance Risk 3                                         | 55000   |
      | 00038_COMPLI3_P01_P | Compliance Risk 3                                         | 55000   |
      | 00038_CRTERAL_P01_C | Bad News Risk                                             | 55000   |
      | 00038_CRTERAL_P01_P | Bad News Risk                                             | 55000   |
      | 00038_CTRYINC_P01_C | Country of incorporation  Risk                            | 1500    |
      | 00038_CTRYLAD_P01_C | Country of legal address Risk                             | 55000   |
      | 00038_CTRYORN_P01_P | Country of Origin Risk                                    | 1500    |
      | 00038_CUSBEHA_P01_P | Customer behaviour risk                                   | 5000    |
      | 00038_CUSSEGM_P01_C | Customer Segment Risk                                     | 5000    |
      | 00038_CUSSEGM_P01_P | Customer Segment Risk                                     | 5000    |
      | 00038_DELCHAN_P01_C | Delivery Channel Risk                                     | 55000   |
      | 00038_DELCHAN_P01_P | Delivery Channel Risk                                     | 55000   |
      | 00038_EMPSTAT_P01_C | Employment Status Risk                                    | 1       |
      | 00038_EMPSTAT_P01_P | Employment Status Risk                                    | 1       |
      | 00038_FACETOF_P01_C | Face-To-Face Risk                                         | 55000   |
      | 00038_FACETOF_P01_P | Face-To-Face Risk                                         | 55000   |
      | 00038_INTCODE_P01_C | Intabil Code Risk                                         | 5000    |
      | 00038_INTCODE_P01_P | Intabil Code Risk                                         | 5000    |
      | 00038_MAINPLC_P01_C | Main place of Business risk                               | 55000   |
      | 00038_MAINPLC_P01_P | Main place of Business risk                               | 55000   |
      | 00038_NATIONT_P01_P | Nationality Risk                                          | 1500    |
      | 00038_NOBOXES_P01_C | Number of safe deposit boxes Risk                         | 250     |
      | 00038_NOBOXES_P01_P | Number of safe deposit boxes Risk                         | 250     |
      | 00038_NOPRCRD_P01_C | Number of prepaid cards Risk                              | 4       |
      | 00038_NOPRCRD_P01_P | Number of prepaid cards Risk                              | 4       |
      | 00038_PEPINGD_P01_P | PEP Ingested Status Risk                                  | 55000   |
      | 00038_POSHELD_P01_P | Position Held Risk                                        | 150     |
      | 00038_RCASTAT_P01_C | RCA Status Risk                                           | 55000   |
      | 00038_RCASTAT_P01_P | RCA Status Risk                                           | 55000   |
      | 00038_RELLINK_P01_C | Relevant Links Risk                                       | 55000   |
      | 00038_RELLINK_P01_P | Relevant Links Risk                                       | 55000   |
      | 00038_RESIDEN_P01_P | Residence Risk                                            | 55000   |
      | 00038_RESIDFL_P01_P | Residency Flag Risk                                       | 5000    |
      | 00038_SECTORS_P01_C | Links to high risk sectors Risk                           | 200     |
      | 00038_SLVLSAR_P01_C | Second Level SAR Risk                                     | 5500    |
      | 00038_SLVLSAR_P01_P | Second Level SAR Risk                                     | 5500    |
      | 00038_SRCFUND_P01_C | Source Of Funds Risk                                      | 3       |
      | 00038_SRCFUND_P01_P | Source Of Funds Risk                                      | 3       |
      | 00038_SRCWLTH_P01_C | Source of Wealth Risk                                     | 300     |
      | 00038_SRCWLTH_P01_P | Source of Wealth Risk                                     | 300     |
      | 00038_TRUSTEE_P01_C | Trustee Risk                                              | 5000    |
      | 00038_TRUSTEE_P01_P | Trustee Risk                                              | 5000    |
      | 00038_UNWFLAG_P01_C | Unwanted Flag Risk                                        | 1000000 |
      | 00038_UNWFLAG_P01_P | Unwanted Flag Risk                                        | 1000000 |
