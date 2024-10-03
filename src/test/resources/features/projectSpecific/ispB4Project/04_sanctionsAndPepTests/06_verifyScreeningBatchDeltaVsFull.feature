#clean verify -Dcucumber.filter.tags=@06WLMSP -Dbrowser=chrome -Dapplication.environment=QA4 -Dapplication.hostname=ui-lb.qa4.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspWlmSP
@06WLMSP

Feature: 06 Verify if customer has relevant match against delta checks

  Scenario: 06 Verify if customer has relevant match against delta checks
    When I fetch the number of reasons for customers and reason groups and check they have at least one
      | NAT_6_3_1_3_P01_PBZ    | Delta Subject Name against WC Applicable Sanctions                                                 |
      | NAT_6_3_1_3_P01_BIH    | Delta Subject Name against WC Applicable Sanctions                                                 |
      | NAT_6_3_1_3_P01_BIB    | Delta Subject Name against WC Applicable Sanctions                                                 |
      | NAT_6_3_1_3_P01_CIB    | Delta Subject Name against WC Applicable Sanctions                                                 |
      | NAT_6_3_1_3_P01_RO     | Delta Subject Name against WC Applicable Sanctions                                                 |
      | NAT_6_3_1_3_P01_SLO    | Delta Subject Name against WC Applicable Sanctions                                                 |
      | NAT_6_3_1_4_P01_PBZ    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_P01_BIH    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_P01_BIB    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_P01_CIB    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_P01_RO     | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_P01_SLO    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_P02_PBZ    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_P02_BIH    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_P02_BIB    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_P02_CIB    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_P02_RO     | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_P02_SLO    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_2_1_3_P01_PBZ  | Delta Entity Subject Name without VAT number against WC Applicable Embargos                        |
      | NAT_6_3_2_1_3_P01_BIH  | Delta Entity Subject Name without VAT number against WC Applicable Embargos                        |
      | NAT_6_3_2_1_3_P01_BIB  | Delta Entity Subject Name without VAT number against WC Applicable Embargos                        |
      | NAT_6_3_2_1_3_P01_CIB  | Delta Entity Subject Name without VAT number against WC Applicable Embargos                        |
      | NAT_6_3_2_1_3_P01_RO   | Delta Entity Subject Name without VAT number against WC Applicable Embargos                        |
      | NAT_6_3_2_1_3_P01_SLO  | Delta Entity Subject Name without VAT number against WC Applicable Embargos                        |
      | NAT_6_3_2_1_4_P01_PBZ  | Delta Entity Subject Name without VAT number against WC Applicable AntiTerrorism                   |
      | NAT_6_3_2_1_4_P01_BIH  | Delta Entity Subject Name without VAT number against WC Applicable AntiTerrorism                   |
      | NAT_6_3_2_1_4_P01_BIB  | Delta Entity Subject Name without VAT number against WC Applicable AntiTerrorism                   |
      | NAT_6_3_2_1_4_P01_CIB  | Delta Entity Subject Name without VAT number against WC Applicable AntiTerrorism                   |
      | NAT_6_3_2_1_4_P01_RO   | Delta Entity Subject Name without VAT number against WC Applicable AntiTerrorism                   |
      | NAT_6_3_2_1_4_P01_SLO  | Delta Entity Subject Name without VAT number against WC Applicable AntiTerrorism                   |
      | NAT_6_3_2_1_7_P01_PBZ  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_P01_BIH  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_P01_BIB  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_P01_CIB  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_P01_RO   | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_P01_SLO  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_P02_PBZ  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_P02_BIH  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_P02_BIB  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_P02_CIB  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_P02_RO   | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_P02_SLO  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_8_P01_PBZ  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_P01_BIH  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_P01_BIB  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_P01_CIB  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_P01_RO   | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_P01_SLO  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_P02_PBZ  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_P02_BIH  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_P02_BIB  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_P02_CIB  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_P02_RO   | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_P02_SLO  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_2_11_P01_PBZ | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_P01_BIH | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_P01_BIB | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_P01_CIB | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_P01_RO  | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_P01_SLO | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_P02_PBZ | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_P02_BIH | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_P02_BIB | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_P02_CIB | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_P02_RO  | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_P02_SLO | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_12_P01_PBZ | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_P01_BIH | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_P01_BIB | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_P01_CIB | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_P01_RO  | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_P01_SLO | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_P02_PBZ | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_P02_BIH | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_P02_BIB | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_P02_CIB | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_P02_RO  | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_P02_SLO | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_15_P01_PBZ | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P01_BIH | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P01_BIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P01_CIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P01_RO  | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P01_SLO | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P02_PBZ | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P02_BIH | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P02_BIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P02_CIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P02_RO  | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P02_SLO | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P03_PBZ | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P03_BIH | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P03_BIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P03_CIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P03_RO  | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_P03_SLO | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_16_P01_PBZ | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P01_BIH | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P01_BIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P01_CIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P01_RO  | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P01_SLO | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P02_PBZ | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P02_BIH | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P02_BIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P02_CIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P02_RO  | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P02_SLO | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P03_PBZ | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P03_BIH | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P03_BIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P03_CIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P03_RO  | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_P03_SLO | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_5_P01_PBZ  | Delta Individual No DOB Subject Name against WC Applicable Embargos                                |
      | NAT_6_3_2_2_5_P01_BIH  | Delta Individual No DOB Subject Name against WC Applicable Embargos                                |
      | NAT_6_3_2_2_5_P01_BIB  | Delta Individual No DOB Subject Name against WC Applicable Embargos                                |
      | NAT_6_3_2_2_5_P01_CIB  | Delta Individual No DOB Subject Name against WC Applicable Embargos                                |
      | NAT_6_3_2_2_5_P01_RO   | Delta Individual No DOB Subject Name against WC Applicable Embargos                                |
      | NAT_6_3_2_2_5_P01_SLO  | Delta Individual No DOB Subject Name against WC Applicable Embargos                                |
      | NAT_6_3_2_2_6_P01_PBZ  | Delta Individual No DOB Subject Name against WC Applicable AntiTerrorism                           |
      | NAT_6_3_2_2_6_P01_BIH  | Delta Individual No DOB Subject Name against WC Applicable AntiTerrorism                           |
      | NAT_6_3_2_2_6_P01_BIB  | Delta Individual No DOB Subject Name against WC Applicable AntiTerrorism                           |
      | NAT_6_3_2_2_6_P01_CIB  | Delta Individual No DOB Subject Name against WC Applicable AntiTerrorism                           |
      | NAT_6_3_2_2_6_P01_RO   | Delta Individual No DOB Subject Name against WC Applicable AntiTerrorism                           |
      | NAT_6_3_2_2_6_P01_SLO  | Delta Individual No DOB Subject Name against WC Applicable AntiTerrorism                           |
      | NAT_6_3_2_2_7_P01_PBZ  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_P01_BIH  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_P01_BIB  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_P01_CIB  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_P01_RO   | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_P01_SLO  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_P02_PBZ  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_P02_BIH  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_P02_BIB  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_P02_CIB  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_P02_RO   | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_P02_SLO  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_8_P01_PBZ  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_P01_BIH  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_P01_BIB  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_P01_CIB  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_P01_RO   | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_P01_SLO  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_P02_PBZ  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_P02_BIH  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_P02_BIB  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_P02_CIB  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_P02_RO   | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_P02_SLO  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_3_3_P01_PBZ  | Delta Entity Subject Name against WC-Nonconviction_terror without VAT number                       |
      | NAT_6_3_2_3_3_P01_BIH  | Delta Entity Subject Name against WC-Nonconviction_terror without VAT number                       |
      | NAT_6_3_2_3_3_P01_BIB  | Delta Entity Subject Name against WC-Nonconviction_terror without VAT number                       |
      | NAT_6_3_2_3_3_P01_CIB  | Delta Entity Subject Name against WC-Nonconviction_terror without VAT number                       |
      | NAT_6_3_2_3_3_P01_RO   | Delta Entity Subject Name against WC-Nonconviction_terror without VAT number                       |
      | NAT_6_3_2_3_3_P01_SLO  | Delta Entity Subject Name against WC-Nonconviction_terror without VAT number                       |
      | NAT_6_3_2_3_4_P01_PBZ  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_P01_BIH  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_P01_BIB  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_P01_CIB  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_P01_RO   | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_P01_SLO  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_P02_PBZ  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_P02_BIH  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_P02_BIB  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_P02_CIB  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_P02_RO   | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_P02_SLO  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_4_4_P01_PBZ  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_P01_BIH  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_P01_BIB  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_P01_CIB  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_P01_RO   | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_P01_SLO  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_5_P01_PBZ  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_P01_BIH  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_P01_BIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_P01_CIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_P01_RO   | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_P01_SLO  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_P02_PBZ  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_P02_BIH  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_P02_BIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_P02_CIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_P02_RO   | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_P02_SLO  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_6_P01_PBZ  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P01_BIH  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P01_BIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P01_CIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P01_RO   | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P01_SLO  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P02_PBZ  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P02_BIH  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P02_BIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P02_CIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P02_RO   | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P02_SLO  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P03_PBZ  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P03_BIH  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P03_BIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P03_CIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P03_RO   | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_P03_SLO  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_4_1_5_P01_PBZ    | Delta Subject Name against WC PEP Resident                                                         |
      | NAT_6_4_1_5_P01_BIH    | Delta Subject Name against WC PEP Resident                                                         |
      | NAT_6_4_1_5_P01_BIB    | Delta Subject Name against WC PEP Resident                                                         |
      | NAT_6_4_1_5_P01_CIB    | Delta Subject Name against WC PEP Resident                                                         |
      | NAT_6_4_1_5_P01_RO     | Delta Subject Name against WC PEP Resident                                                         |
      | NAT_6_4_1_5_P01_SLO    | Delta Subject Name against WC PEP Resident                                                         |
      | NAT_6_4_1_6_P01_PBZ    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_P01_BIH    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_P01_BIB    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_P01_CIB    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_P01_RO     | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_P01_SLO    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_P02_PBZ    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_P02_BIH    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_P02_BIB    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_P02_CIB    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_P02_RO     | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_P02_SLO    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_7_P01_PBZ    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_P01_BIH    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_P01_BIB    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_P01_CIB    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_P01_RO     | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_P01_SLO    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_P02_PBZ    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_P02_BIH    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_P02_BIB    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_P02_CIB    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_P02_RO     | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_P02_SLO    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_8_P01_PBZ    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_P01_BIH    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_P01_BIB    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_P01_CIB    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_P01_RO     | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_P01_SLO    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_P02_PBZ    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_P02_BIH    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_P02_BIB    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_P02_CIB    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_P02_RO     | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_P02_SLO    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_5_1_2_P01_PBZ    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P01_BIH    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P01_BIB    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P01_CIB    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P01_ISPRO  | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P01_ISPSLO | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P02_PBZ    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P02_BIH    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P02_BIB    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P02_CIB    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P02_ISPRO  | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P02_ISPSLO | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P03_PBZ    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P03_BIH    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P03_BIB    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P03_CIB    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P03_ISPRO  | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_P03_ISPSLO | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_5_P01_PBZ    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P01_BIH    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P01_BIB    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P01_CIB    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P01_ISPRO  | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P01_ISPSLO | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P02_PBZ    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P02_BIH    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P02_BIB    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P02_CIB    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P02_ISPRO  | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P02_ISPSLO | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P03_PBZ    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P03_BIH    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P03_BIB    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P03_CIB    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P03_ISPRO  | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_P03_ISPSLO | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_6_P01_PBZ    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P01_BIH    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P01_BIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P01_CIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P01_ISPRO  | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P01_ISPSLO | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P02_PBZ    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P02_BIH    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P02_BIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P02_CIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P02_ISPRO  | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P02_ISPSLO | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P03_PBZ    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P03_BIH    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P03_BIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P03_CIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P03_ISPRO  | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P03_ISPSLO | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P04_PBZ    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P04_BIH    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P04_BIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P04_CIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P04_ISPRO  | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P04_ISPSLO | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P05_PBZ    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P05_BIH    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P05_BIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P05_CIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P05_ISPRO  | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_P05_ISPSLO | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_10_1_P01_ISPRO | Delta subject name against Full ISPRO Grey List                                                    |
      | NAT_6_5_10_1_P02_ISPRO | Delta subject name against Full ISPRO Grey List                                                    |
      | NAT_6_5_10_2_P02_ISPRO | Delta subject name against Full ISPRO Grey List                                                    |
      | NAT_6_5_11_1_P01_ISPRO | Delta subject name against Full ISPRO Internal list Informatii Negative                            |
      | NAT_6_5_12_1_P01_ISPRO | Delta subject name against Full ISPRO Watch list                                                   |
      | NAT_6_5_13_1_P01_ISPRO | Delta subject name against Full ISPRO Bad Guys                                                     |
      | NAT_6_5_14_1_P01_BIB   | Delta BIB Bad Guys name check                                                                      |
      | NAT_6_5_15_1_1_P01_CIB | Delta subject name without adress detection against CIB Bad Guys                                   |
      | NAT_6_5_15_2_1_P01_CIB | Delta subject name with adress detection against CIB Bad Guys                                      |
      | NAT_6_5_15_3_1_P01_CIB | Delta subject Tax or VAT number detection against CIB Bad Guys                                     |
      | NAT_6_5_15_3_1_P02_CIB | Delta subject Tax or VAT number detection against CIB Bad Guys                                     |
      | NAT_6_5_15_3_1_P03_CIB | Delta subject Tax or VAT number detection against CIB Bad Guys                                     |
      | NAT_6_5_16_1_P01_ISPRO | Delta ISPRO Clienti Risc Ridicat customer_id                                                       |
      | NAT_6_5_17_1_P01_BIB   | Delta subject address against Full BIB Shell Addresses                                             |
      | NAT_6_5_17_2_P02_BIB   | Delta subject address against Full BIB Shell Addresses                                             |
      | NAT_6_5_2_1_P01_PBZ    | Delta Subject Name against Bad guys all IntesaSanpaolo FP                                          |
      | NAT_6_5_2_1_P01_BIH    | Delta Subject Name against Bad guys all IntesaSanpaolo FP                                          |
      | NAT_6_5_2_1_P01_BIB    | Delta Subject Name against Bad guys all IntesaSanpaolo FP                                          |
      | NAT_6_5_2_1_P01_CIB    | Delta Subject Name against Bad guys all IntesaSanpaolo FP                                          |
      | NAT_6_5_2_1_P01_ISPRO  | Delta Subject Name against Bad guys all IntesaSanpaolo FP                                          |
      | NAT_6_5_2_1_P01_ISPSLO | Delta Subject Name against Bad guys all IntesaSanpaolo FP                                          |
      | NAT_6_5_3_1_P01_BIB    | Delta Entity Subject Name matches against ISP SLO - PBZ Group SAR                                  |
      | NAT_6_5_3_1_P01_CIB    | Delta Entity Subject Name matches against ISP SLO - PBZ Group SAR                                  |
      | NAT_6_5_3_1_P01_ISPRO  | Delta Entity Subject Name matches against ISP SLO - PBZ Group SAR                                  |
      | NAT_6_5_3_1_P01_ISPSLO | Delta Entity Subject Name matches against ISP SLO - PBZ Group SAR                                  |
      | NAT_6_5_3_1_P02_BIB    | Delta Entity Subject Name matches against ISP SLO - PBZ Group SAR                                  |
      | NAT_6_5_3_1_P02_CIB    | Delta Entity Subject Name matches against ISP SLO - PBZ Group SAR                                  |
      | NAT_6_5_3_1_P02_ISPRO  | Delta Entity Subject Name matches against ISP SLO - PBZ Group SAR                                  |
      | NAT_6_5_3_1_P02_ISPSLO | Delta Entity Subject Name matches against ISP SLO - PBZ Group SAR                                  |
      | NAT_6_5_3_3_P01_BIB    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_P01_CIB    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_P01_ISPRO  | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_P01_ISPSLO | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_P02_BIB    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_P02_CIB    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_P02_ISPRO  | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_P02_ISPSLO | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_4_1_P01_PBZ    | Delta Entity Subject Name against EU Frozen                                                        |
      | NAT_6_5_4_1_P01_BIH    | Delta Entity Subject Name against EU Frozen                                                        |
      | NAT_6_5_4_1_P01_BIB    | Delta Entity Subject Name against EU Frozen                                                        |
      | NAT_6_5_4_1_P01_CIB    | Delta Entity Subject Name against EU Frozen                                                        |
      | NAT_6_5_4_1_P01_ISPRO  | Delta Entity Subject Name against EU Frozen                                                        |
      | NAT_6_5_4_1_P01_ISPSLO | Delta Entity Subject Name against EU Frozen                                                        |
      | NAT_6_5_5_1_P01_PBZ    | Delta Subject Name against List of subjects with Note 18                                           |
      | NAT_6_5_5_1_P01_BIB    | Delta Subject Name against List of subjects with Note 18                                           |
      | NAT_6_5_5_1_P01_BIB    | Delta Subject Name against List of subjects with Note 18                                           |
      | NAT_6_5_5_1_P01_CIB    | Delta Subject Name against List of subjects with Note 18                                           |
      | NAT_6_5_5_1_P01_ISPRO  | Delta Subject Name against List of subjects with Note 18                                           |
      | NAT_6_5_5_1_P01_ISPSLO | Delta Subject Name against List of subjects with Note 18                                           |
      | NAT_6_5_6_1_P01_ISPSLO | Delta ISP SLO Bad Guys name check                                                                  |
      | NAT_6_5_7_1_P01_BIB    | Delta BIB Internal List check                                                                      |
      | NAT_6_5_8_1_P01_BIB    | Delta BIB List of Designated Persons check                                                         |
      | NAT_6_5_8_1_P02_BIB    | Delta BIB List of Designated Persons check                                                         |
      | NAT_6_5_9_1_P01_ISPRO  | Delta subject name against Full ISPRO BNR - Entitati cu risc list                                  |

  Scenario: 06 Verify if customer has relevant match against delta checks
    When I fetch the number of reasons for customers and reason groups and check they do not have any
      | NAT_6_3_1_3_N01_PBZ    | Delta Subject Name against WC Applicable Sanctions                                                 |
      | NAT_6_3_1_3_N01_BIH    | Delta Subject Name against WC Applicable Sanctions                                                 |
      | NAT_6_3_1_3_N01_BIB    | Delta Subject Name against WC Applicable Sanctions                                                 |
      | NAT_6_3_1_3_N01_CIB    | Delta Subject Name against WC Applicable Sanctions                                                 |
      | NAT_6_3_1_3_N01_RO     | Delta Subject Name against WC Applicable Sanctions                                                 |
      | NAT_6_3_1_3_N01_SLO    | Delta Subject Name against WC Applicable Sanctions                                                 |
      | NAT_6_3_1_4_N01_PBZ    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_N01_BIH    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_N01_BIB    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_N01_CIB    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_N01_RO     | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_N01_SLO    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_N02_PBZ    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_N02_BIH    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_N02_BIB    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_N02_CIB    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_N02_RO     | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_1_4_N02_SLO    | Delta Subject Name and DOBS against WC App Sanct                                                   |
      | NAT_6_3_2_1_3_N01_PBZ  | Delta Entity Subject Name without VAT number against WC Applicable Embargos                        |
      | NAT_6_3_2_1_3_N01_BIH  | Delta Entity Subject Name without VAT number against WC Applicable Embargos                        |
      | NAT_6_3_2_1_3_N01_BIB  | Delta Entity Subject Name without VAT number against WC Applicable Embargos                        |
      | NAT_6_3_2_1_3_N01_CIB  | Delta Entity Subject Name without VAT number against WC Applicable Embargos                        |
      | NAT_6_3_2_1_3_N01_RO   | Delta Entity Subject Name without VAT number against WC Applicable Embargos                        |
      | NAT_6_3_2_1_3_N01_SLO  | Delta Entity Subject Name without VAT number against WC Applicable Embargos                        |
      | NAT_6_3_2_1_4_N01_PBZ  | Delta Entity Subject Name without VAT number against WC Applicable AntiTerrorism                   |
      | NAT_6_3_2_1_4_N01_BIH  | Delta Entity Subject Name without VAT number against WC Applicable AntiTerrorism                   |
      | NAT_6_3_2_1_4_N01_BIB  | Delta Entity Subject Name without VAT number against WC Applicable AntiTerrorism                   |
      | NAT_6_3_2_1_4_N01_CIB  | Delta Entity Subject Name without VAT number against WC Applicable AntiTerrorism                   |
      | NAT_6_3_2_1_4_N01_RO   | Delta Entity Subject Name without VAT number against WC Applicable AntiTerrorism                   |
      | NAT_6_3_2_1_4_N01_SLO  | Delta Entity Subject Name without VAT number against WC Applicable AntiTerrorism                   |
      | NAT_6_3_2_1_7_N01_PBZ  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_N01_BIH  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_N01_BIB  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_N01_CIB  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_N01_RO   | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_7_N01_SLO  | Delta Entity Subject Name with VAT number against WC Applicable Embargos                           |
      | NAT_6_3_2_1_8_N01_PBZ  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_N01_BIH  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_N01_BIB  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_N01_CIB  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_N01_RO   | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_1_8_N01_SLO  | Delta Entity Subject Name with VAT number against WC Applicable AntiTerrorism                      |
      | NAT_6_3_2_2_11_N01_PBZ | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_N01_BIH | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_N01_BIB | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_N01_CIB | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_N01_RO  | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_11_N01_SLO | Delta Individual Subject name without DOB and with fiscal code against WC Applicable Embargos      |
      | NAT_6_3_2_2_12_N01_PBZ | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_N01_BIH | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_N01_BIB | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_N01_CIB | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_N01_RO  | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_12_N01_SLO | Delta Individual Subject name without DOB and with fiscal code against WC Applicable AntiTerrorism |
      | NAT_6_3_2_2_15_N01_PBZ | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_N01_BIH | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_N01_BIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_N01_CIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_N01_RO  | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_15_N01_SLO | Delta Individual Subject name with DOB and fiscal code against WC Applicable Embargos              |
      | NAT_6_3_2_2_16_N01_PBZ | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_N01_BIH | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_N01_BIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_N01_CIB | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_N01_RO  | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_16_N01_SLO | Delta Individual Subject name with DOB and fiscal code against WC Applicable AntiTerrorism         |
      | NAT_6_3_2_2_5_N01_PBZ  | Delta Individual No DOB Subject Name against WC Applicable Embargos                                |
      | NAT_6_3_2_2_5_N01_BIH  | Delta Individual No DOB Subject Name against WC Applicable Embargos                                |
      | NAT_6_3_2_2_5_N01_BIB  | Delta Individual No DOB Subject Name against WC Applicable Embargos                                |
      | NAT_6_3_2_2_5_N01_CIB  | Delta Individual No DOB Subject Name against WC Applicable Embargos                                |
      | NAT_6_3_2_2_5_N01_RO   | Delta Individual No DOB Subject Name against WC Applicable Embargos                                |
      | NAT_6_3_2_2_5_N01_SLO  | Delta Individual No DOB Subject Name against WC Applicable Embargos                                |
      | NAT_6_3_2_2_6_N01_PBZ  | Delta Individual No DOB Subject Name against WC Applicable AntiTerrorism                           |
      | NAT_6_3_2_2_6_N01_BIH  | Delta Individual No DOB Subject Name against WC Applicable AntiTerrorism                           |
      | NAT_6_3_2_2_6_N01_BIB  | Delta Individual No DOB Subject Name against WC Applicable AntiTerrorism                           |
      | NAT_6_3_2_2_6_N01_CIB  | Delta Individual No DOB Subject Name against WC Applicable AntiTerrorism                           |
      | NAT_6_3_2_2_6_N01_RO   | Delta Individual No DOB Subject Name against WC Applicable AntiTerrorism                           |
      | NAT_6_3_2_2_6_N01_SLO  | Delta Individual No DOB Subject Name against WC Applicable AntiTerrorism                           |
      | NAT_6_3_2_2_7_N01_PBZ  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_N01_BIH  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_N01_BIB  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_N01_CIB  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_N01_RO   | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_N01_SLO  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_N02_PBZ  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_N02_BIH  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_N02_BIB  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_N02_CIB  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_N02_RO   | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_7_N02_SLO  | Delta Individual DOB Subject Name against WC Applicable Embargos                                   |
      | NAT_6_3_2_2_8_N01_PBZ  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_N01_BIH  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_N01_BIB  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_N01_CIB  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_N01_RO   | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_N01_SLO  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_N02_PBZ  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_N02_BIH  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_N02_BIB  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_N02_CIB  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_N02_RO   | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_2_8_N02_SLO  | Delta Individual DOB Subject Name against WC Applicable AntiTerrorism                              |
      | NAT_6_3_2_3_3_N01_PBZ  | Delta Entity Subject Name against WC-Nonconviction_terror without VAT number                       |
      | NAT_6_3_2_3_3_N01_BIH  | Delta Entity Subject Name against WC-Nonconviction_terror without VAT number                       |
      | NAT_6_3_2_3_3_N01_BIB  | Delta Entity Subject Name against WC-Nonconviction_terror without VAT number                       |
      | NAT_6_3_2_3_3_N01_CIB  | Delta Entity Subject Name against WC-Nonconviction_terror without VAT number                       |
      | NAT_6_3_2_3_3_N01_RO   | Delta Entity Subject Name against WC-Nonconviction_terror without VAT number                       |
      | NAT_6_3_2_3_3_N01_SLO  | Delta Entity Subject Name against WC-Nonconviction_terror without VAT number                       |
      | NAT_6_3_2_3_4_N01_PBZ  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_N01_BIH  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_N01_BIB  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_N01_CIB  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_N01_RO   | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_3_4_N01_SLO  | Delta entity Subject Name against WC-Nonconviction_terror with VAT number                          |
      | NAT_6_3_2_4_4_N01_PBZ  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_N01_BIH  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_N01_BIB  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_N01_CIB  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_N01_RO   | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_N01_SLO  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_N02_PBZ  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_N02_BIH  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_N02_BIB  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_N02_CIB  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_N02_RO   | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_4_N02_SLO  | Delta individual Subject Name against WC-Nonconviction_terror without DOB and Fiscal Code          |
      | NAT_6_3_2_4_5_N01_PBZ  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_N01_BIH  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_N01_BIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_N01_CIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_N01_RO   | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_N01_SLO  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_N02_PBZ  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_N02_BIH  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_N02_BIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_N02_CIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_N02_RO   | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_5_N02_SLO  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and without Fiscal code     |
      | NAT_6_3_2_4_6_N01_PBZ  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N01_BIH  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N01_BIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N01_BIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N01_CIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N01_RO   | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N01_SLO  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N02_PBZ  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N02_BIH  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N02_BIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N02_CIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N02_RO   | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N02_SLO  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N03_PBZ  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N03_BIH  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N03_BIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N03_CIB  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N03_RO   | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_3_2_4_6_N03_SLO  | Delta individual Subject Name against WC-Nonconviction_terror with DOB and Fiscal code             |
      | NAT_6_4_1_5_N01_PBZ    | Delta Subject Name against WC PEP Resident                                                         |
      | NAT_6_4_1_5_N01_BIH    | Delta Subject Name against WC PEP Resident                                                         |
      | NAT_6_4_1_5_N01_BIB    | Delta Subject Name against WC PEP Resident                                                         |
      | NAT_6_4_1_5_N01_CIB    | Delta Subject Name against WC PEP Resident                                                         |
      | NAT_6_4_1_5_N01_RO     | Delta Subject Name against WC PEP Resident                                                         |
      | NAT_6_4_1_5_N01_SLO    | Delta Subject Name against WC PEP Resident                                                         |
      | NAT_6_4_1_6_N01_PBZ    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_N01_BIH    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_N01_BIB    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_N01_CIB    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_N01_RO     | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_6_N01_SLO    | Delta Subject Name against WC PEP Non Resident                                                     |
      | NAT_6_4_1_7_N01_PBZ    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_N01_BIH    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_N01_BIB    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_N01_CIB    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_N01_RO     | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_N01_SLO    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_N02_PBZ    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_N02_BIH    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_N02_BIB    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_N02_CIB    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_N02_RO     | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_7_N02_SLO    | Delta Subject Name and DOBS against WC PEP Resident                                                |
      | NAT_6_4_1_8_N01_PBZ    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_N01_BIH    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_N01_BIB    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_N01_CIB    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_N01_RO     | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_N01_SLO    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_N02_PBZ    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_N02_BIH    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_N02_BIB    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_N02_CIB    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_N02_RO     | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_4_1_8_N02_SLO    | Delta Subject Name and DOBS against WC PEP Non Resident                                            |
      | NAT_6_5_1_2_N01_PBZ    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_N01_BIH    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_N01_BIB    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_N01_CIB    | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_N01_ISPRO  | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_2_N01_ISPSLO | Delta Entity Subject Name against Internal List CFT                                                |
      | NAT_6_5_1_5_N01_PBZ    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_N01_BIH    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_N01_BIB    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_N01_CIB    | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_N01_ISPRO  | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_5_N01_ISPSLO | Delta Individual Subject name against Internal List CFT without DOB                                |
      | NAT_6_5_1_6_N01_PBZ    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N01_BIH    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N01_BIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N01_CIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N01_ISPRO  | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N01_ISPSLO | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N02_PBZ    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N02_BIH    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N02_BIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N02_CIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N02_ISPRO  | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N02_ISPSLO | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N03_PBZ    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N03_BIH    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N03_BIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N03_CIB    | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N03_ISPRO  | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_1_6_N03_ISPSLO | Delta Individual Subject name against Internal List CFT with DOB                                   |
      | NAT_6_5_10_1_N01_ISPRO | Delta subject name against Full ISPRO Grey List                                                    |
      | NAT_6_5_11_1_N01_ISPRO | Delta subject name against Full ISPRO Internal list Informatii Negative                            |
      | NAT_6_5_12_1_N01_ISPRO | Delta subject name against Full ISPRO Watch list                                                   |
      | NAT_6_5_13_1_N01_ISPRO | Delta subject name against Full ISPRO Bad Guys                                                     |
      | NAT_6_5_14_1_N01_BIB   | Delta BIB Bad Guys name check                                                                      |
      | NAT_6_5_15_1_1_N01_CIB | Delta subject name without adress detection against CIB Bad Guys                                   |
      | NAT_6_5_15_2_1_N01_CIB | Delta subject name with adress detection against CIB Bad Guys                                      |
      | NAT_6_5_15_3_1_N01_CIB | Delta subject Tax or VAT number detection against CIB Bad Guys                                     |
      | NAT_6_5_16_1_N01_ISPRO | Delta ISPRO Clienti Risc Ridicat customer_id                                                       |
      | NAT_6_5_2_1_N01_PBZ    | Delta Subject Name against Bad guys all IntesaSanpaolo FP                                          |
      | NAT_6_5_2_1_N01_BIH    | Delta Subject Name against Bad guys all IntesaSanpaolo FP                                          |
      | NAT_6_5_2_1_N01_BIB    | Delta Subject Name against Bad guys all IntesaSanpaolo FP                                          |
      | NAT_6_5_2_1_N01_CIB    | Delta Subject Name against Bad guys all IntesaSanpaolo FP                                          |
      | NAT_6_5_2_1_N01_ISPRO  | Delta Subject Name against Bad guys all IntesaSanpaolo FP                                          |
      | NAT_6_5_2_1_N01_ISPSLO | Delta Subject Name against Bad guys all IntesaSanpaolo FP                                          |
      | NAT_6_5_3_1_N01_PBZ    | Delta Entity Subject Name matches against ISP SLO - PBZ Group SAR                                  |
      | NAT_6_5_3_1_N01_BIH    | Delta Entity Subject Name matches against ISP SLO - PBZ Group SAR                                  |
      | NAT_6_5_3_1_N01_BIB    | Delta Entity Subject Name matches against ISP SLO - PBZ Group SAR                                  |
      | NAT_6_5_3_1_N01_CIB    | Delta Entity Subject Name matches against ISP SLO - PBZ Group SAR                                  |
      | NAT_6_5_3_1_N01_ISPRO  | Delta Entity Subject Name matches against ISP SLO - PBZ Group SAR                                  |
      | NAT_6_5_3_1_N01_ISPSLO | Delta Entity Subject Name matches against ISP SLO - PBZ Group SAR                                  |
      | NAT_6_5_3_3_N01_PBZ    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N01_BIH    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N01_BIB    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N01_CIB    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N01_ISPRO  | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N01_ISPSLO | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N02_PBZ    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N02_BIH    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N02_BIB    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N02_CIB    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N02_ISPRO  | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N02_ISPSLO | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N03_PBZ    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N03_BIH    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N03_BIB    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N03_CIB    | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N03_ISPRO  | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_3_3_N03_ISPSLO | Delta Individual Subject Name with DOB matches against ISP SLO - PBZ Group SAR                     |
      | NAT_6_5_4_1_N01_PBZ    | Delta Entity Subject Name against EU Frozen                                                        |
      | NAT_6_5_4_1_N01_BIH    | Delta Entity Subject Name against EU Frozen                                                        |
      | NAT_6_5_4_1_N01_BIB    | Delta Entity Subject Name against EU Frozen                                                        |
      | NAT_6_5_4_1_N01_CIB    | Delta Entity Subject Name against EU Frozen                                                        |
      | NAT_6_5_4_1_N01_ISPRO  | Delta Entity Subject Name against EU Frozen                                                        |
      | NAT_6_5_4_1_N01_ISPSLO | Delta Entity Subject Name against EU Frozen                                                        |
      | NAT_6_5_5_1_N01_PBZ    | Delta Subject Name against List of subjects with Note 18                                           |
      | NAT_6_5_5_1_N01_BIH    | Delta Subject Name against List of subjects with Note 18                                           |
      | NAT_6_5_5_1_N01_BIB    | Delta Subject Name against List of subjects with Note 18                                           |
      | NAT_6_5_5_1_N01_CIB    | Delta Subject Name against List of subjects with Note 18                                           |
      | NAT_6_5_5_1_N01_ISPRO  | Delta Subject Name against List of subjects with Note 18                                           |
      | NAT_6_5_5_1_N01_ISPSLO | Delta Subject Name against List of subjects with Note 18                                           |
      | NAT_6_5_6_1_N01_PBZ    | Delta ISP SLO Bad Guys name check                                                                  |
      | NAT_6_5_6_1_N01_BIH    | Delta ISP SLO Bad Guys name check                                                                  |
      | NAT_6_5_6_1_N01_BIB    | Delta ISP SLO Bad Guys name check                                                                  |
      | NAT_6_5_6_1_N01_CIB    | Delta ISP SLO Bad Guys name check                                                                  |
      | NAT_6_5_6_1_N01_ISPRO  | Delta ISP SLO Bad Guys name check                                                                  |
      | NAT_6_5_6_1_N01_ISPSLO | Delta ISP SLO Bad Guys name check                                                                  |
      | NAT_6_5_7_1_N01_BIB    | Delta BIB Internal List check                                                                      |
      | NAT_6_5_8_1_N01_BIB    | Delta BIB List of Designated Persons check                                                         |
      | NAT_6_5_8_1_N02_BIB    | Delta BIB List of Designated Persons check                                                         |
      | NAT_6_5_9_1_N01_ISPRO  | Delta subject name against Full ISPRO BNR - Entitati cu risc list                                  |
      | NAT_6_5_6_1_P01_PBZ    | Delta ISP SLO Bad Guys name check                                                                  |
      | NAT_6_5_6_1_P01_BIH    | Delta ISP SLO Bad Guys name check                                                                  |
      | NAT_6_5_6_1_P01_BIB    | Delta ISP SLO Bad Guys name check                                                                  |
      | NAT_6_5_6_1_P01_CIB    | Delta ISP SLO Bad Guys name check                                                                  |
      | NAT_6_5_6_1_P01_ISPRO  | Delta ISP SLO Bad Guys name check                                                                  |