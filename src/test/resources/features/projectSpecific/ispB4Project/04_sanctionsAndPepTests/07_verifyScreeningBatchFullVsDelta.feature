#clean verify -Dcucumber.filter.tags=@07WLMSP -Dbrowser=chrome -Dapplication.environment=QA4 -Dapplication.hostname=ui-lb.qa4.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspWlmSP
@07WLMSP

Feature: 07 Verify if customer has relevant match against full checks

  Scenario: 07 Verify if customer has relevant match against full checks
    When I fetch the number of reasons for customers and reason groups and check they have at least one
      | NAT_6_3_1_3_P01_PBZ    | Full Subject Name against WC Applicable Sanctions                                              |
      | NAT_6_3_1_3_P01_BIH    | Full Subject Name against WC Applicable Sanctions                                              |
      | NAT_6_3_1_3_P01_BIB    | Full Subject Name against WC Applicable Sanctions                                              |
      | NAT_6_3_1_3_P01_CIB    | Full Subject Name against WC Applicable Sanctions                                              |
      | NAT_6_3_1_3_P01_RO     | Full Subject Name against WC Applicable Sanctions                                              |
      | NAT_6_3_1_3_P01_SLO    | Full Subject Name against WC Applicable Sanctions                                              |
      | NAT_6_3_1_4_P01_PBZ    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_P01_BIH    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_P01_BIB    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_P01_CIB    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_P01_RO     | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_P01_SLO    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_P02_PBZ    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_P02_BIH    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_P02_BIB    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_P02_CIB    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_P02_RO     | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_P02_SLO    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_2_1_3_P01_PBZ  | Full Entity Subject Name without VAT number against Delta WC Applicable Embargos               |
      | NAT_6_3_2_1_3_P01_BIH  | Full Entity Subject Name without VAT number against Delta WC Applicable Embargos               |
      | NAT_6_3_2_1_3_P01_BIB  | Full Entity Subject Name without VAT number against Delta WC Applicable Embargos               |
      | NAT_6_3_2_1_3_P01_CIB  | Full Entity Subject Name without VAT number against Delta WC Applicable Embargos               |
      | NAT_6_3_2_1_3_P01_RO   | Full Entity Subject Name without VAT number against Delta WC Applicable Embargos               |
      | NAT_6_3_2_1_3_P01_SLO  | Full Entity Subject Name without VAT number against Delta WC Applicable Embargos               |
      | NAT_6_3_2_1_4_P01_PBZ  | Full Entity Subject Name without VAT number against Delta WC Applicable AntiTerrorism          |
      | NAT_6_3_2_1_4_P01_BIH  | Full Entity Subject Name without VAT number against Delta WC Applicable AntiTerrorism          |
      | NAT_6_3_2_1_4_P01_BIB  | Full Entity Subject Name without VAT number against Delta WC Applicable AntiTerrorism          |
      | NAT_6_3_2_1_4_P01_CIB  | Full Entity Subject Name without VAT number against Delta WC Applicable AntiTerrorism          |
      | NAT_6_3_2_1_4_P01_RO   | Full Entity Subject Name without VAT number against Delta WC Applicable AntiTerrorism          |
      | NAT_6_3_2_1_4_P01_SLO  | Full Entity Subject Name without VAT number against Delta WC Applicable AntiTerrorism          |
      | NAT_6_3_2_1_7_P01_PBZ  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_P01_BIH  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_P01_BIB  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_P01_CIB  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_P01_RO   | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_P01_SLO  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_P02_PBZ  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_P02_BIH  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_P02_BIB  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_P02_CIB  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_P02_RO   | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_P02_SLO  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_8_P01_PBZ  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_P01_BIH  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_P01_BIB  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_P01_CIB  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_P01_RO   | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_P01_SLO  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_P02_PBZ  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_P02_BIH  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_P02_BIB  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_P02_CIB  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_P02_RO   | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_P02_SLO  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_2_11_P01_PBZ | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_P01_BIH | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_P01_BIB | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_P01_CIB | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_P01_RO  | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_P01_SLO | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_P02_PBZ | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_P02_BIH | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_P02_BIB | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_P02_CIB | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_P02_RO  | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_P02_SLO | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_12_P01_PBZ | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_P01_BIH | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_P01_BIB | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_P01_CIB | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_P01_RO  | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_P01_SLO | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_P02_PBZ | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_P02_BIH | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_P02_BIB | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_P02_CIB | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_P02_RO  | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_P02_SLO | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_15_P01_PBZ | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P01_BIH | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P01_BIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P01_CIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P01_RO  | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P01_SLO | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P02_PBZ | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P02_BIH | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P02_BIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P02_CIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P02_RO  | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P02_SLO | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P03_PBZ | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P03_BIH | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P03_BIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P03_CIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P03_RO  | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_P03_SLO | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_16_P01_PBZ | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P01_BIH | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P01_BIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P01_CIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P01_RO  | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P01_SLO | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P02_PBZ | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P02_BIH | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P02_BIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P02_CIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P02_RO  | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P02_SLO | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P03_PBZ | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P03_BIH | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P03_BIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P03_CIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P03_RO  | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_P03_SLO | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_5_P01_PBZ  | Full Individual No DOB Subject Name against WC Delta Applicable Embargos                       |
      | NAT_6_3_2_2_5_P01_BIH  | Full Individual No DOB Subject Name against WC Delta Applicable Embargos                       |
      | NAT_6_3_2_2_5_P01_BIB  | Full Individual No DOB Subject Name against WC Delta Applicable Embargos                       |
      | NAT_6_3_2_2_5_P01_CIB  | Full Individual No DOB Subject Name against WC Delta Applicable Embargos                       |
      | NAT_6_3_2_2_5_P01_RO   | Full Individual No DOB Subject Name against WC Delta Applicable Embargos                       |
      | NAT_6_3_2_2_5_P01_SLO  | Full Individual No DOB Subject Name against WC Delta Applicable Embargos                       |
      | NAT_6_3_2_2_6_P01_PBZ  | Full Individual No DOB Subject Name against WC Delta Applicable AntiTerrorism                  |
      | NAT_6_3_2_2_6_P01_BIH  | Full Individual No DOB Subject Name against WC Delta Applicable AntiTerrorism                  |
      | NAT_6_3_2_2_6_P01_BIB  | Full Individual No DOB Subject Name against WC Delta Applicable AntiTerrorism                  |
      | NAT_6_3_2_2_6_P01_CIB  | Full Individual No DOB Subject Name against WC Delta Applicable AntiTerrorism                  |
      | NAT_6_3_2_2_6_P01_RO   | Full Individual No DOB Subject Name against WC Delta Applicable AntiTerrorism                  |
      | NAT_6_3_2_2_6_P01_SLO  | Full Individual No DOB Subject Name against WC Delta Applicable AntiTerrorism                  |
      | NAT_6_3_2_2_7_P01_PBZ  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_P01_BIH  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_P01_BIB  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_P01_CIB  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_P01_RO   | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_P01_SLO  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_P02_PBZ  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_P02_BIH  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_P02_BIB  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_P02_CIB  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_P02_RO   | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_P02_SLO  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_8_P01_PBZ  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_P01_BIH  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_P01_BIB  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_P01_CIB  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_P01_RO   | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_P01_SLO  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_P02_PBZ  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_P02_BIH  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_P02_BIB  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_P02_CIB  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_P02_RO   | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_P02_SLO  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_3_3_P01_PBZ  | Full Entity Subject Name against WC-Nonconviction_terror without VAT number                    |
      | NAT_6_3_2_3_3_P01_BIH  | Full Entity Subject Name against WC-Nonconviction_terror without VAT number                    |
      | NAT_6_3_2_3_3_P01_BIB  | Full Entity Subject Name against WC-Nonconviction_terror without VAT number                    |
      | NAT_6_3_2_3_3_P01_CIB  | Full Entity Subject Name against WC-Nonconviction_terror without VAT number                    |
      | NAT_6_3_2_3_3_P01_RO   | Full Entity Subject Name against WC-Nonconviction_terror without VAT number                    |
      | NAT_6_3_2_3_3_P01_SLO  | Full Entity Subject Name against WC-Nonconviction_terror without VAT number                    |
      | NAT_6_3_2_3_4_P01_PBZ  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_P01_BIH  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_P01_BIB  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_P01_CIB  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_P01_RO   | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_P01_SLO  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_P02_PBZ  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_P02_BIH  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_P02_BIB  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_P02_CIB  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_P02_RO   | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_P02_SLO  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_4_4_P01_PBZ  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_P01_BIH  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_P01_BIB  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_P01_CIB  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_P01_RO   | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_P01_SLO  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_5_P01_PBZ  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_P01_BIH  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_P01_BIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_P01_CIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_P01_RO   | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_P01_SLO  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_P02_PBZ  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_P02_BIH  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_P02_BIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_P02_CIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_P02_RO   | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_P02_SLO  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_6_P01_PBZ  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P01_BIH  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P01_BIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P01_CIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P01_RO   | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P01_SLO  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P02_PBZ  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P02_BIH  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P02_BIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P02_CIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P02_RO   | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P02_SLO  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P03_PBZ  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P03_BIH  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P03_BIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P03_CIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P03_RO   | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_P03_SLO  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_4_1_5_P01_PBZ    | Full Subject Name against WC PEP Resident                                                      |
      | NAT_6_4_1_5_P01_BIH    | Full Subject Name against WC PEP Resident                                                      |
      | NAT_6_4_1_5_P01_BIB    | Full Subject Name against WC PEP Resident                                                      |
      | NAT_6_4_1_5_P01_CIB    | Full Subject Name against WC PEP Resident                                                      |
      | NAT_6_4_1_5_P01_RO     | Full Subject Name against WC PEP Resident                                                      |
      | NAT_6_4_1_5_P01_SLO    | Full Subject Name against WC PEP Resident                                                      |
      | NAT_6_4_1_6_P01_PBZ    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_P01_BIH    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_P01_BIB    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_P01_CIB    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_P01_RO     | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_P01_SLO    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_P02_PBZ    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_P02_BIH    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_P02_BIB    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_P02_CIB    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_P02_RO     | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_P02_SLO    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_7_P01_PBZ    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_P01_BIH    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_P01_BIB    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_P01_CIB    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_P01_RO     | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_P01_SLO    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_P02_PBZ    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_P02_BIH    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_P02_BIB    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_P02_CIB    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_P02_RO     | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_P02_SLO    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_8_P01_PBZ    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_P01_BIH    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_P01_BIB    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_P01_CIB    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_P01_RO     | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_P01_SLO    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_P02_PBZ    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_P02_BIH    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_P02_BIB    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_P02_CIB    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_P02_RO     | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_P02_SLO    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_5_1_2_P01_PBZ    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P01_BIH    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P01_BIB    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P01_CIB    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P01_ISPRO  | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P01_ISPSLO | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P02_PBZ    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P02_BIH    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P02_BIB    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P02_CIB    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P02_ISPRO  | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P02_ISPSLO | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P03_PBZ    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P03_BIH    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P03_BIB    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P03_CIB    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P03_ISPRO  | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_P03_ISPSLO | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_5_P01_PBZ    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P01_BIH    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P01_BIB    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P01_CIB    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P01_ISPRO  | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P01_ISPSLO | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P02_PBZ    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P02_BIH    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P02_BIB    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P02_CIB    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P02_ISPRO  | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P02_ISPSLO | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P03_PBZ    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P03_BIH    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P03_BIB    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P03_CIB    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P03_ISPRO  | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_P03_ISPSLO | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_6_P01_PBZ    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P01_BIH    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P01_BIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P01_CIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P01_ISPRO  | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P01_ISPSLO | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P02_PBZ    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P02_BIH    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P02_BIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P02_CIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P02_ISPRO  | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P02_ISPSLO | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P03_PBZ    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P03_BIH    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P03_BIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P03_CIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P03_ISPRO  | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P03_ISPSLO | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P04_PBZ    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P04_BIH    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P04_BIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P04_CIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P04_ISPRO  | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P04_ISPSLO | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P05_PBZ    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P05_BIH    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P05_BIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P05_CIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P05_ISPRO  | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_P05_ISPSLO | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_10_1_P01_ISPRO | Full subject name against Delta ISPRO Grey List                                                |
      | NAT_6_5_11_1_P01_ISPRO | Full subject name against Delta ISPRO Internal list Informatii Negative                        |
      | NAT_6_5_12_1_P01_ISPRO | Full subject name against Delta ISPRO Watch list                                               |
      | NAT_6_5_13_1_P01_ISPRO | Full subject name against Delta ISPRO Bad Guys                                                 |
      | NAT_6_5_14_1_P01_BIB   | Full BIB Bad Guys name check                                                                   |
      | NAT_6_5_15_1_1_P01_CIB | Full subject name without adress detection against CIB Bad Guys                                |
      | NAT_6_5_15_2_1_P01_CIB | Full subject name with adress detection against CIB Bad Guys                                   |
      | NAT_6_5_15_3_1_P01_CIB | Full subject Tax or VAT number detection against CIB Bad Guys                                  |
      | NAT_6_5_15_3_1_P02_CIB | Full subject Tax or VAT number detection against CIB Bad Guys                                  |
      | NAT_6_5_15_3_1_P03_CIB | Full subject Tax or VAT number detection against CIB Bad Guys                                  |
      | NAT_6_5_16_1_P01_ISPRO | Full ISPRO Clienti Risc Ridicat customer_id                                                    |
      | NAT_6_5_17_1_P01_BIB   | Full subject address against Delta BIB Shell Addresses                                         |
      | NAT_6_5_17_2_P02_BIB   | Full subject address against Delta BIB Shell Addresses                                         |
      | NAT_6_5_2_1_P01_PBZ    | Full Subject Name against Bad guys all IntesaSanpaolo FP                                       |
      | NAT_6_5_2_1_P01_BIH    | Full Subject Name against Bad guys all IntesaSanpaolo FP                                       |
      | NAT_6_5_2_1_P01_BIB    | Full Subject Name against Bad guys all IntesaSanpaolo FP                                       |
      | NAT_6_5_2_1_P01_CIB    | Full Subject Name against Bad guys all IntesaSanpaolo FP                                       |
      | NAT_6_5_2_1_P01_ISPRO  | Full Subject Name against Bad guys all IntesaSanpaolo FP                                       |
      | NAT_6_5_2_1_P01_ISPSLO | Full Subject Name against Bad guys all IntesaSanpaolo FP                                       |
      | NAT_6_5_3_1_P01_PBZ    | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_P01_BIH    | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_P01_BIB    | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_P01_CIB    | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_P01_ISPRO  | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_P01_ISPSLO | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_P02_PBZ    | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_P02_BIH    | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_P02_BIB    | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_P02_CIB    | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_P02_ISPRO  | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_P02_ISPSLO | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_3_P01_PBZ    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_P01_BIH    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_P01_BIB    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_P01_CIB    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_P01_ISPRO  | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_P01_ISPSLO | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_P02_PBZ    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_P02_BIH    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_P02_BIB    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_P02_CIB    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_P02_ISPRO  | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_P02_ISPSLO | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_4_1_P01_PBZ    | Full Entity Subject Name against EU Frozen                                                     |
      | NAT_6_5_4_1_P01_BIH    | Full Entity Subject Name against EU Frozen                                                     |
      | NAT_6_5_4_1_P01_BIB    | Full Entity Subject Name against EU Frozen                                                     |
      | NAT_6_5_4_1_P01_CIB    | Full Entity Subject Name against EU Frozen                                                     |
      | NAT_6_5_4_1_P01_ISPRO  | Full Entity Subject Name against EU Frozen                                                     |
      | NAT_6_5_4_1_P01_ISPSLO | Full Entity Subject Name against EU Frozen                                                     |
      | NAT_6_5_5_1_P01_PBZ    | Full Subject Name against List of subjects with Note 18                                        |
      | NAT_6_5_5_1_P01_BIH    | Full Subject Name against List of subjects with Note 18                                        |
      | NAT_6_5_5_1_P01_BIB    | Full Subject Name against List of subjects with Note 18                                        |
      | NAT_6_5_5_1_P01_CIB    | Full Subject Name against List of subjects with Note 18                                        |
      | NAT_6_5_5_1_P01_ISPRO  | Full Subject Name against List of subjects with Note 18                                        |
      | NAT_6_5_5_1_P01_ISPSLO | Full Subject Name against List of subjects with Note 18                                        |
      | NAT_6_5_6_1_P01_ISPSLO | Full ISP SLO Bad Guys name check                                                               |
      | NAT_6_5_7_1_P01_BIB    | Full BIB Internal List check                                                                   |
      | NAT_6_5_8_1_P01_BIB    | Full BIB List of Designated Persons check                                                      |
      | NAT_6_5_8_1_P02_BIB    | Full BIB List of Designated Persons check                                                      |
      | NAT_6_5_9_1_P01_ISPRO  | Full subject name against Delta ISPRO BNR - Entitati cu risc list                              |

  Scenario: 07 Verify that the customer does not have a match against specific full check
    When I fetch the number of reasons for customers and reason groups and check they do not have any
      | NAT_6_3_1_3_N01_PBZ    | Full Subject Name against WC Applicable Sanctions                                              |
      | NAT_6_3_1_3_N01_BIH    | Full Subject Name against WC Applicable Sanctions                                              |
      | NAT_6_3_1_3_N01_BIB    | Full Subject Name against WC Applicable Sanctions                                              |
      | NAT_6_3_1_3_N01_CIB    | Full Subject Name against WC Applicable Sanctions                                              |
      | NAT_6_3_1_3_N01_RO     | Full Subject Name against WC Applicable Sanctions                                              |
      | NAT_6_3_1_3_N01_SLO    | Full Subject Name against WC Applicable Sanctions                                              |
      | NAT_6_3_1_4_N01_PBZ    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_N01_BIH    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_N01_BIB    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_N01_CIB    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_N01_RO     | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_N01_SLO    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_N02_PBZ    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_N02_BIH    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_N02_BIB    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_N02_CIB    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_N02_RO     | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_1_4_N02_SLO    | Full Subject Name and DOBS against WC App Sanctions                                            |
      | NAT_6_3_2_1_3_N01_PBZ  | Full Entity Subject Name without VAT number against Delta WC Applicable Embargos               |
      | NAT_6_3_2_1_3_N01_BIH  | Full Entity Subject Name without VAT number against Delta WC Applicable Embargos               |
      | NAT_6_3_2_1_3_N01_BIB  | Full Entity Subject Name without VAT number against Delta WC Applicable Embargos               |
      | NAT_6_3_2_1_3_N01_CIB  | Full Entity Subject Name without VAT number against Delta WC Applicable Embargos               |
      | NAT_6_3_2_1_3_N01_RO   | Full Entity Subject Name without VAT number against Delta WC Applicable Embargos               |
      | NAT_6_3_2_1_3_N01_SLO  | Full Entity Subject Name without VAT number against Delta WC Applicable Embargos               |
      | NAT_6_3_2_1_4_N01_PBZ  | Full Entity Subject Name without VAT number against Delta WC Applicable AntiTerrorism          |
      | NAT_6_3_2_1_4_N01_BIH  | Full Entity Subject Name without VAT number against Delta WC Applicable AntiTerrorism          |
      | NAT_6_3_2_1_4_N01_BIB  | Full Entity Subject Name without VAT number against Delta WC Applicable AntiTerrorism          |
      | NAT_6_3_2_1_4_N01_CIB  | Full Entity Subject Name without VAT number against Delta WC Applicable AntiTerrorism          |
      | NAT_6_3_2_1_4_N01_RO   | Full Entity Subject Name without VAT number against Delta WC Applicable AntiTerrorism          |
      | NAT_6_3_2_1_4_N01_SLO  | Full Entity Subject Name without VAT number against Delta WC Applicable AntiTerrorism          |
      | NAT_6_3_2_1_7_N01_PBZ  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_N01_BIH  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_N01_BIB  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_N01_CIB  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_N01_RO   | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_7_N01_SLO  | Full Entity Subject Name with VAT number against Delta WC Applicable Embargos                  |
      | NAT_6_3_2_1_8_N01_PBZ  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_N01_BIH  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_N01_BIB  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_N01_CIB  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_N01_RO   | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_1_8_N01_SLO  | Full Entity Subject Name with VAT number against Delta WC Applicable AntiTerrorism             |
      | NAT_6_3_2_2_11_N01_PBZ | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_N01_BIH | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_N01_BIB | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_N01_CIB | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_N01_RO  | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_11_N01_SLO | Full Individual No DOB with Fiscal Code Subject name against WC Applicable Embargos            |
      | NAT_6_3_2_2_12_N01_PBZ | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_N01_BIH | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_N01_BIB | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_N01_CIB | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_N01_RO  | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_12_N01_SLO | Full Individual No DOB with Fiscal Code Subject name against WC Applicable AntiTerrorism       |
      | NAT_6_3_2_2_15_N01_PBZ | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_N01_BIH | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_N01_BIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_N01_CIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_N01_RO  | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_15_N01_SLO | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable Embargos      |
      | NAT_6_3_2_2_16_N01_PBZ | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_N01_BIH | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_N01_BIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_N01_CIB | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_N01_RO  | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_16_N01_SLO | Full Individual with DOB and with Fiscal Code Subject name against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_5_N01_PBZ  | Full Individual No DOB Subject Name against WC Delta Applicable Embargos                       |
      | NAT_6_3_2_2_5_N01_BIH  | Full Individual No DOB Subject Name against WC Delta Applicable Embargos                       |
      | NAT_6_3_2_2_5_N01_BIB  | Full Individual No DOB Subject Name against WC Delta Applicable Embargos                       |
      | NAT_6_3_2_2_5_N01_CIB  | Full Individual No DOB Subject Name against WC Delta Applicable Embargos                       |
      | NAT_6_3_2_2_5_N01_RO   | Full Individual No DOB Subject Name against WC Delta Applicable Embargos                       |
      | NAT_6_3_2_2_5_N01_SLO  | Full Individual No DOB Subject Name against WC Delta Applicable Embargos                       |
      | NAT_6_3_2_2_6_N01_PBZ  | Full Individual No DOB Subject Name against WC Delta Applicable AntiTerrorism                  |
      | NAT_6_3_2_2_6_N01_BIH  | Full Individual No DOB Subject Name against WC Delta Applicable AntiTerrorism                  |
      | NAT_6_3_2_2_6_N01_BIB  | Full Individual No DOB Subject Name against WC Delta Applicable AntiTerrorism                  |
      | NAT_6_3_2_2_6_N01_CIB  | Full Individual No DOB Subject Name against WC Delta Applicable AntiTerrorism                  |
      | NAT_6_3_2_2_6_N01_RO   | Full Individual No DOB Subject Name against WC Delta Applicable AntiTerrorism                  |
      | NAT_6_3_2_2_6_N01_SLO  | Full Individual No DOB Subject Name against WC Delta Applicable AntiTerrorism                  |
      | NAT_6_3_2_2_7_N01_PBZ  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_N01_BIH  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_N01_BIB  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_N01_CIB  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_N01_RO   | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_N01_SLO  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_N02_PBZ  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_N02_BIH  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_N02_BIB  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_N02_CIB  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_N02_RO   | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_7_N02_SLO  | Full Individual DOB Subject Name against Delta WC Applicable Embargos                          |
      | NAT_6_3_2_2_8_N01_PBZ  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_N01_BIH  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_N01_BIB  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_N01_CIB  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_N01_RO   | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_N01_SLO  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_N02_PBZ  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_N02_BIH  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_N02_BIB  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_N02_CIB  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_N02_RO   | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_2_8_N02_SLO  | Full Individual DOB Subject Name against Delta WC Applicable AntiTerrorism                     |
      | NAT_6_3_2_3_3_N01_PBZ  | Full Entity Subject Name against WC-Nonconviction_terror without VAT number                    |
      | NAT_6_3_2_3_3_N01_BIH  | Full Entity Subject Name against WC-Nonconviction_terror without VAT number                    |
      | NAT_6_3_2_3_3_N01_BIB  | Full Entity Subject Name against WC-Nonconviction_terror without VAT number                    |
      | NAT_6_3_2_3_3_N01_CIB  | Full Entity Subject Name against WC-Nonconviction_terror without VAT number                    |
      | NAT_6_3_2_3_3_N01_RO   | Full Entity Subject Name against WC-Nonconviction_terror without VAT number                    |
      | NAT_6_3_2_3_3_N01_SLO  | Full Entity Subject Name against WC-Nonconviction_terror without VAT number                    |
      | NAT_6_3_2_3_4_N01_PBZ  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_N01_BIH  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_N01_BIB  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_N01_CIB  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_N01_RO   | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_3_4_N01_SLO  | Full Entity Subject Name against WC-Nonconviction_terror with VAT number                       |
      | NAT_6_3_2_4_4_N01_PBZ  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_N01_BIH  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_N01_BIB  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_N01_CIB  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_N01_RO   | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_N01_SLO  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_N02_PBZ  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_N02_BIH  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_N02_BIB  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_N02_CIB  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_N02_RO   | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_4_N02_SLO  | Full individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code       |
      | NAT_6_3_2_4_5_N01_PBZ  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_N01_BIH  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_N01_BIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_N01_CIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_N01_RO   | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_N01_SLO  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_N02_PBZ  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_N02_BIH  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_N02_BIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_N02_CIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_N02_RO   | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_5_N02_SLO  | Full individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code  |
      | NAT_6_3_2_4_6_N01_PBZ  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N01_BIH  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N01_BIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N01_CIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N01_RO   | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N01_SLO  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N02_PBZ  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N02_BIH  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N02_BIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N02_CIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N02_RO   | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N02_SLO  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N03_PBZ  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N03_BIH  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N03_BIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N03_CIB  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N03_RO   | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_3_2_4_6_N03_SLO  | Full individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code          |
      | NAT_6_4_1_5_N01_PBZ    | Full Subject Name against WC PEP Resident                                                      |
      | NAT_6_4_1_5_N01_BIH    | Full Subject Name against WC PEP Resident                                                      |
      | NAT_6_4_1_5_N01_BIB    | Full Subject Name against WC PEP Resident                                                      |
      | NAT_6_4_1_5_N01_CIB    | Full Subject Name against WC PEP Resident                                                      |
      | NAT_6_4_1_5_N01_RO     | Full Subject Name against WC PEP Resident                                                      |
      | NAT_6_4_1_5_N01_SLO    | Full Subject Name against WC PEP Resident                                                      |
      | NAT_6_4_1_6_N01_PBZ    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_N01_BIH    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_N01_BIB    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_N01_CIB    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_N01_RO     | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_6_N01_SLO    | Full Subject Name against WC PEP Non Resident                                                  |
      | NAT_6_4_1_7_N01_PBZ    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_N01_BIH    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_N01_BIB    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_N01_CIB    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_N01_RO     | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_N01_SLO    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_N02_PBZ    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_N02_BIH    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_N02_BIB    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_N02_CIB    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_N02_RO     | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_7_N02_SLO    | Full Subject Name and DOBS against WC PEP Resident                                             |
      | NAT_6_4_1_8_N01_PBZ    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_N01_BIH    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_N01_BIB    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_N01_CIB    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_N01_RO     | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_N01_SLO    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_N02_PBZ    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_N02_BIH    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_N02_BIB    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_N02_CIB    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_N02_RO     | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_4_1_8_N02_SLO    | Full Subject Name and DOBS against WC PEP Non Resident                                         |
      | NAT_6_5_1_2_N01_PBZ    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_N01_BIH    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_N01_BIB    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_N01_CIB    | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_N01_ISPRO  | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_2_N01_ISPSLO | Full Entity Subject name against Internal List CFT                                             |
      | NAT_6_5_1_5_N01_PBZ    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_N01_BIH    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_N01_BIB    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_N01_CIB    | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_N01_ISPRO  | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_5_N01_ISPSLO | Full Individual Subject name against Internal List CFT without DOB                             |
      | NAT_6_5_1_6_N01_PBZ    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N01_BIH    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N01_BIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N01_CIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N01_ISPRO  | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N01_ISPSLO | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N02_PBZ    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N02_BIH    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N02_BIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N02_CIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N02_ISPRO  | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N02_ISPSLO | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N03_PBZ    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N03_BIH    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N03_BIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N03_CIB    | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N03_ISPRO  | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_1_6_N03_ISPSLO | Full Individual Subject name against Internal List CFT with DOB                                |
      | NAT_6_5_10_1_N01_ISPRO | Full subject name against Delta ISPRO Grey List                                                |
      | NAT_6_5_11_1_N01_ISPRO | Full subject name against Delta ISPRO Internal list Informatii Negative                        |
      | NAT_6_5_12_1_N01_ISPRO | Full subject name against Delta ISPRO Watch list                                               |
      | NAT_6_5_13_1_N01_ISPRO | Full subject name against Delta ISPRO Bad Guys                                                 |
      | NAT_6_5_14_1_N01_BIB   | Full BIB Bad Guys name check                                                                   |
      | NAT_6_5_15_1_1_N01_CIB | Full subject name without adress detection against CIB Bad Guys                                |
      | NAT_6_5_15_2_1_N01_CIB | Full subject name with adress detection against CIB Bad Guys                                   |
      | NAT_6_5_15_3_1_N01_CIB | Full subject Tax or VAT number detection against CIB Bad Guys                                  |
      | NAT_6_5_16_1_N01_ISPRO | Full ISPRO Clienti Risc Ridicat customer_id                                                    |
      | NAT_6_5_2_1_N01_PBZ    | Full Subject Name against Bad guys all IntesaSanpaolo FP                                       |
      | NAT_6_5_2_1_N01_BIH    | Full Subject Name against Bad guys all IntesaSanpaolo FP                                       |
      | NAT_6_5_2_1_N01_BIB    | Full Subject Name against Bad guys all IntesaSanpaolo FP                                       |
      | NAT_6_5_2_1_N01_CIB    | Full Subject Name against Bad guys all IntesaSanpaolo FP                                       |
      | NAT_6_5_2_1_N01_ISPRO  | Full Subject Name against Bad guys all IntesaSanpaolo FP                                       |
      | NAT_6_5_2_1_N01_ISPSLO | Full Subject Name against Bad guys all IntesaSanpaolo FP                                       |
      | NAT_6_5_3_1_N01_PBZ    | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_N01_BIH    | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_N01_BIB    | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_N01_CIB    | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_N01_ISPRO  | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_1_N01_ISPSLO | Full Entity Subject Name matches against ISP SLO - PBZ Group SAR                               |
      | NAT_6_5_3_3_N01_PBZ    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N01_BIH    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N01_BIB    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N01_CIB    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N01_ISPRO  | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N01_ISPSLO | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N02_PBZ    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N02_BIH    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N02_BIB    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N02_CIB    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N02_ISPRO  | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N02_ISPSLO | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N03_PBZ    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N03_BIH    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N03_BIB    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N03_CIB    | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N03_ISPRO  | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_3_3_N03_ISPSLO | Full Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                  |
      | NAT_6_5_4_1_N01_PBZ    | Full Entity Subject Name against EU Frozen                                                     |
      | NAT_6_5_4_1_N01_BIH    | Full Entity Subject Name against EU Frozen                                                     |
      | NAT_6_5_4_1_N01_BIB    | Full Entity Subject Name against EU Frozen                                                     |
      | NAT_6_5_4_1_N01_CIB    | Full Entity Subject Name against EU Frozen                                                     |
      | NAT_6_5_4_1_N01_ISPRO  | Full Entity Subject Name against EU Frozen                                                     |
      | NAT_6_5_4_1_N01_ISPSLO | Full Entity Subject Name against EU Frozen                                                     |
      | NAT_6_5_5_1_N01_PBZ    | Full Subject Name against List of subjects with Note 18                                        |
      | NAT_6_5_5_1_N01_BIH    | Full Subject Name against List of subjects with Note 18                                        |
      | NAT_6_5_5_1_N01_BIB    | Full Subject Name against List of subjects with Note 18                                        |
      | NAT_6_5_5_1_N01_CIB    | Full Subject Name against List of subjects with Note 18                                        |
      | NAT_6_5_5_1_N01_ISPRO  | Full Subject Name against List of subjects with Note 18                                        |
      | NAT_6_5_5_1_N01_ISPSLO | Full Subject Name against List of subjects with Note 18                                        |
      | NAT_6_5_6_1_N01_PBZ    | Full ISP SLO Bad Guys name check                                                               |
      | NAT_6_5_6_1_N01_BIH    | Full ISP SLO Bad Guys name check                                                               |
      | NAT_6_5_6_1_N01_BIB    | Full ISP SLO Bad Guys name check                                                               |
      | NAT_6_5_6_1_N01_CIB    | Full ISP SLO Bad Guys name check                                                               |
      | NAT_6_5_6_1_N01_ISPRO  | Full ISP SLO Bad Guys name check                                                               |
      | NAT_6_5_6_1_N01_ISPSLO | Full ISP SLO Bad Guys name check                                                               |
      | NAT_6_5_7_1_N01_BIB    | Full BIB Internal List check                                                                   |
      | NAT_6_5_8_1_N01_BIB    | Full BIB List of Designated Persons check                                                      |
      | NAT_6_5_8_1_N02_BIB    | Full BIB List of Designated Persons check                                                      |
      | NAT_6_5_9_1_N01_ISPRO  | Full subject name against Delta ISPRO BNR - Entitati cu risc list                              |
      | NAT_6_5_6_1_P01_PBZ    | Full ISP SLO Bad Guys name check                                                               |
      | NAT_6_5_6_1_P01_BIH    | Full ISP SLO Bad Guys name check                                                               |
      | NAT_6_5_6_1_P01_BIB    | Full ISP SLO Bad Guys name check                                                               |
      | NAT_6_5_6_1_P01_CIB    | Full ISP SLO Bad Guys name check                                                               |
      | NAT_6_5_6_1_P01_ISPRO  | Full ISP SLO Bad Guys name check                                                               |
