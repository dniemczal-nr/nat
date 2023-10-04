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
