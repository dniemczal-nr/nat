#mvn clean verify -Dcucumber.filter.tags=@REYL_CDD -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@REYL_CDD
@REYL-CDD-RISK-FACTORS
@REYL-CDD-RISK-FACTORS-BATCH
Feature: 11 CDD - XX - Risk factor scenarios (REYL)
  Tests cover:
  - One-time loading and processing of dedicated CDD test customers
  - Verification of specific risk factor contributions via DB assertions
  - One scenario per risk factor (starting with PEP)

  Background: Wait for the tests to be ready
  ###########################################################################
  # SCENARIO 0 – LOAD AND PROCESS CUSTOMERS (SETS GLOBAL READY FLAG)
  ###########################################################################

  @TC-RISKFACTORS-LOAD
  @TC-RISKFACTORS-NAMES
  Scenario: Load CDD risk-factor test customers and process them
    Given I increment endofday by one for default orgunit
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for default orgunit
    And I save the current timestamp from the database
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/CDD/scenarios/CUSTOMERS_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    And I wait for the scoring to finish
    Then I mark CDD risk-factor scenarios as ready for testing

   ###########################################################################
   # SCENARIO NAMES – STRICT VERIFICATION FOR P AND C CUSTOMERS
   ###########################################################################

  @TC-RISKFACTORS-NAMES
  @ISPREYLGEP-XX
  Scenario: CDD risk factor names assigned to customers match configuration strictly
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor names are present for the customers:
      | customerId                   | riskFactorName                                       |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Bad news                                             |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Business relations with main customers and providers |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Class of beneficiaries                               |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Main place of business                               |
      | CUSTOMER_7.8.1_C1_948021F9D5 | RCA Status                                           |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Relationship Nature                                  |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Relationship scope                                   |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Relevant links                                       |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Source of funds                                      |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Source of wealth                                     |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Market sensitive information                         |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Suspicious Activity Report (SAR)                     |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Number of safe-deposit boxes                         |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Country of incorporation                             |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Presence of public funds                             |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Links to high-risk sectors                           |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Criminal legal proceeding                            |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Companies issuing bearer shares                      |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Armaments flag                                       |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Complex Structure                                    |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Contact With Customer                                |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Legal Form                                           |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Commercial Account type (OPCO)                       |
      | CUSTOMER_7.8.1_C1_948021F9D5 | WLM Sanctioned                                       |
      | CUSTOMER_7.8.1_C1_948021F9D5 | WLM RCA                                              |
      | CUSTOMER_7.8.1_C1_948021F9D5 | WLM Internal List                                    |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Manual Risk Adjustment[1]                            |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Internal Rejected Subjects                           |
      | CUSTOMER_7.8.1_P1_05A01A174F | Bad news                                             |
      | CUSTOMER_7.8.1_P1_05A01A174F | Main place of business                               |
      | CUSTOMER_7.8.1_P1_05A01A174F | PEP Self Declaration                                 |
      | CUSTOMER_7.8.1_P1_05A01A174F | Other PEP/RCA                                        |
      | CUSTOMER_7.8.1_P1_05A01A174F | RCA Status                                           |
      | CUSTOMER_7.8.1_P1_05A01A174F | Relationship Nature                                  |
      | CUSTOMER_7.8.1_P1_05A01A174F | Relationship scope                                   |
      | CUSTOMER_7.8.1_P1_05A01A174F | Relevant links                                       |
      | CUSTOMER_7.8.1_P1_05A01A174F | Source of funds                                      |
      | CUSTOMER_7.8.1_P1_05A01A174F | Source of wealth                                     |
      | CUSTOMER_7.8.1_P1_05A01A174F | Market sensitive information                         |
      | CUSTOMER_7.8.1_P1_05A01A174F | Suspicious Activity Report (SAR)                     |
      | CUSTOMER_7.8.1_P1_05A01A174F | Number of safe-deposit boxes                         |
      | CUSTOMER_7.8.1_P1_05A01A174F | Country of origin                                    |
      | CUSTOMER_7.8.1_P1_05A01A174F | Employment status                                    |
      | CUSTOMER_7.8.1_P1_05A01A174F | Presence of public funds                             |
      | CUSTOMER_7.8.1_P1_05A01A174F | Links to high-risk sectors                           |
      | CUSTOMER_7.8.1_P1_05A01A174F | Nationality                                          |
      | CUSTOMER_7.8.1_P1_05A01A174F | Residence                                            |
      | CUSTOMER_7.8.1_P1_05A01A174F | Criminal legal proceeding                            |
      | CUSTOMER_7.8.1_P1_05A01A174F | Armaments flag                                       |
      | CUSTOMER_7.8.1_P1_05A01A174F | Complex Structure                                    |
      | CUSTOMER_7.8.1_P1_05A01A174F | Contact With Customer                                |
      | CUSTOMER_7.8.1_P1_05A01A174F | Commercial Account type (OPCO)                       |
      | CUSTOMER_7.8.1_P1_05A01A174F | WLM Sanctioned                                       |
      | CUSTOMER_7.8.1_P1_05A01A174F | WLM PEP Type                                         |
      | CUSTOMER_7.8.1_P1_05A01A174F | WLM PEP                                              |
      | CUSTOMER_7.8.1_P1_05A01A174F | WLM RCA                                              |
      | CUSTOMER_7.8.1_P1_05A01A174F | WLM Internal List                                    |
      | CUSTOMER_7.8.1_P1_05A01A174F | Manual Risk Adjustment                               |
      | CUSTOMER_7.8.1_P1_05A01A174F | Internal Rejected Subjects                           |
      | CUSTOMER_7.8.1_P1_05A01A174F | Class of beneficiaries Risk                          |

   ###########################################################################
   # SCENARIO 1 – BAD NEWS RISK (7.8.1)
   ###########################################################################

  @TC-096
  @ISPREYLGEP-46
  Scenario: Bad News risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName | expectedContribution |
      | CUSTOMER_7.8.1_P1_05A01A174F | Bad News Risk  | 1000                 |
      | CUSTOMER_7.8.1_P2_8837A97578 | Bad News Risk  | 1                    |
      | CUSTOMER_7.8.1_P3_E0B128C404 | Bad News Risk  | 0                    |
      | CUSTOMER_7.8.1_C1_948021F9D5 | Bad News Risk  | 1000                 |
      | CUSTOMER_7.8.1_C2_04C75B8628 | Bad News Risk  | 1                    |
      | CUSTOMER_7.8.1_C3_DDFD85F6A4 | Bad News Risk  | 0                    |

  ###########################################################################
  # SCENARIO 2 – BUSINESS RELATIONS RISK (7.8.2)
  ###########################################################################

  @TC-097
  @ISPREYLGEP-47
  Scenario: Business relations with main customers and providers risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName                                            | expectedContribution |
      | CUSTOMER_7.8.2_C1_1868EC27E9 | Business relations with main customers and providers Risk | 0                    |
      | CUSTOMER_7.8.2_C2_83145A0622 | Business relations with main customers and providers Risk | 4                    |
      | CUSTOMER_7.8.2_C3_9E0792C147 | Business relations with main customers and providers Risk | 10                   |
      | CUSTOMER_7.8.2_C4_66A99F50FD | Business relations with main customers and providers Risk | 5                    |
      | CUSTOMER_7.8.2_C5_7C90EBE01D | Business relations with main customers and providers Risk | 8                    |
      | CUSTOMER_7.8.2_P1_3D3F58F819 | Business relations with main customers and providers Risk | 0                    |
      | CUSTOMER_7.8.2_P2_66019F131A | Business relations with main customers and providers Risk | 0                    |
      | CUSTOMER_7.8.2_P3_B8AF54C8EC | Business relations with main customers and providers Risk | 0                    |
      | CUSTOMER_7.8.2_P4_1FE9E031A7 | Business relations with main customers and providers Risk | 0                    |
      | CUSTOMER_7.8.2_P5_86A809641B | Business relations with main customers and providers Risk | 0                    |

  ###########################################################################
  # SCENARIO 3 – CLASS OF BENEFICIARIES RISK (7.8.3)
  ###########################################################################

  @TC-098
  @ISPREYLGEP-48
  Scenario: Class of beneficiaries risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName              | expectedContribution |
      | CUSTOMER_7.8.3_C1_317A862DBF | Class of beneficiaries Risk | 0                    |
      | CUSTOMER_7.8.3_C2_8D30521621 | Class of beneficiaries Risk | 83                   |
      | CUSTOMER_7.8.3_C3_7D7BD8C38A | Class of beneficiaries Risk | 26                   |
      | CUSTOMER_7.8.3_C4_8B8EF45EC6 | Class of beneficiaries Risk | 69                   |
      | CUSTOMER_7.8.3_C5_E40391E1BD | Class of beneficiaries Risk | 51                   |
      | CUSTOMER_7.8.3_P1_7910935BA5 | Class of beneficiaries Risk | 0                    |
      | CUSTOMER_7.8.3_P2_8029285B27 | Class of beneficiaries Risk | 0                    |
      | CUSTOMER_7.8.3_P3_D608186276 | Class of beneficiaries Risk | 0                    |
      | CUSTOMER_7.8.3_P4_C167F0AAAA | Class of beneficiaries Risk | 0                    |
      | CUSTOMER_7.8.3_P5_85F4527CFA | Class of beneficiaries Risk | 0                    |

  ###########################################################################
  # SCENARIO 4 – MAIN PLACE OF BUSINESS RISK (7.8.4)
  ###########################################################################

  @TC-099
  @ISPREYLGEP-49
  Scenario: Main place of Business risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName              | expectedContribution |
      | CUSTOMER_7.8.4_C1_D3D18A21E7 | Main place of Business risk | 0                    |
      | CUSTOMER_7.8.4_C2_26595FCE7B | Main place of Business risk | 123                  |
      | CUSTOMER_7.8.4_C3_CD168D5472 | Main place of Business risk | 345                  |
      | CUSTOMER_7.8.4_C4_15851BFF04 | Main place of Business risk | 410                  |
      | CUSTOMER_7.8.4_C5_9AA3996279 | Main place of Business risk | 56                   |
      | CUSTOMER_7.8.4_P1_B00DEE63E3 | Main place of Business risk | 0                    |
      | CUSTOMER_7.8.4_P2_97E427ED0C | Main place of Business risk | 275                  |
      | CUSTOMER_7.8.4_P3_0EC6174C87 | Main place of Business risk | 500                  |
      | CUSTOMER_7.8.4_P4_AA296A4CFE | Main place of Business risk | 88                   |
      | CUSTOMER_7.8.4_P5_00C004C1F3 | Main place of Business risk | 345                  |

  ###########################################################################
  # SCENARIO 5 – PEP SELF DECLARATION RISK (7.8.5)
  ###########################################################################

  @TC-100
  @ISPREYLGEP-50
  Scenario: PEP Self Declaration risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName            | expectedContribution |
      | CUSTOMER_7.8.5_C1_AC47A6F3A9 | PEP Self Declaration Risk | 0                    |
      | CUSTOMER_7.8.5_C2_350DF72384 | PEP Self Declaration Risk | 0                    |
      | CUSTOMER_7.8.5_C3_D64683E8D0 | PEP Self Declaration Risk | 0                    |
      | CUSTOMER_7.8.5_P1_2D17776A93 | PEP Self Declaration Risk | 0                    |
      | CUSTOMER_7.8.5_P2_7DBB121BD1 | PEP Self Declaration Risk | 55                   |
      | CUSTOMER_7.8.5_P3_7A45E2061A | PEP Self Declaration Risk | 1                    |

  ###########################################################################
  # SCENARIO 6 – OTHER PEP/RCA RISK (7.8.6)
  ###########################################################################

  # TICKET ON HOLD
  @ignore
  @TC-OTHER-PEP-RCA
  Scenario: Other PEP/RCA risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName     | expectedContribution |
      | CUSTOMER_7.8.6_C1_E754B8950A | Other PEP/RCA Risk | 0                    |
      | CUSTOMER_7.8.6_C2_B2325215D9 | Other PEP/RCA Risk | 0                    |
      | CUSTOMER_7.8.6_C3_D5DA9367DA | Other PEP/RCA Risk | 0                    |
      | CUSTOMER_7.8.6_P1_CC91131658 | Other PEP/RCA Risk | 0                    |
      | CUSTOMER_7.8.6_P2_2803B21970 | Other PEP/RCA Risk | 100                  |
      | CUSTOMER_7.8.6_P3_0E0DE2C8FC | Other PEP/RCA Risk | 1                    |

  ###########################################################################
  # SCENARIO 7 – RCA STATUS RISK (7.8.7)
  ###########################################################################

  @TC-131
  @ISPREYLGEP-78
  Scenario: RCA Status risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName  | expectedContribution |
      | CUSTOMER_7.8.7_C1_2EBF35787D | RCA Status Risk | 0                    |
      | CUSTOMER_7.8.7_C2_0D7168D10C | RCA Status Risk | 88                   |
      | CUSTOMER_7.8.7_C3_3A137BF940 | RCA Status Risk | 1                    |
      | CUSTOMER_7.8.7_P1_E85591844A | RCA Status Risk | 0                    |
      | CUSTOMER_7.8.7_P2_A6ABC52D95 | RCA Status Risk | 88                   |
      | CUSTOMER_7.8.7_P3_AE8D770D50 | RCA Status Risk | 1                    |

  ###########################################################################
  # SCENARIO 8 – RELATIONSHIP NATURE RISK (7.8.8)
  ###########################################################################

  @TC-102
  @ISPREYLGEP-52
  Scenario: Relationship Nature risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName           | expectedContribution |
      | CUSTOMER_7.8.8_C1_DF117F9298 | Relationship Nature Risk | 0                    |
      | CUSTOMER_7.8.8_C2_49ACBA46BB | Relationship Nature Risk | 6                    |
      | CUSTOMER_7.8.8_C3_2F8C8B64CF | Relationship Nature Risk | 7                    |
      | CUSTOMER_7.8.8_C4_71F56E0EB2 | Relationship Nature Risk | 3                    |
      | CUSTOMER_7.8.8_C5_3D439200F8 | Relationship Nature Risk | 1                    |
      | CUSTOMER_7.8.8_P1_EE2332BD5A | Relationship Nature Risk | 0                    |
      | CUSTOMER_7.8.8_P2_C327E5FB49 | Relationship Nature Risk | 5                    |
      | CUSTOMER_7.8.8_P3_76F8C9AC70 | Relationship Nature Risk | 7                    |
      | CUSTOMER_7.8.8_P4_F9412412AF | Relationship Nature Risk | 2                    |
      | CUSTOMER_7.8.8_P5_2C73224E4B | Relationship Nature Risk | 2                    |

  ###########################################################################
  # SCENARIO 9 – RELATIONSHIP SCOPE (CDD1) RISK (7.8.9)
  ###########################################################################

  @TC-103
  @ISPREYLGEP-53
  Scenario: Relationship Scope (CDD1) risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName          | expectedContribution |
      | CUSTOMER_7.8.9_C1_249E675E42 | Relationship Scope Risk | 0                    |
      | CUSTOMER_7.8.9_C2_08C65017EB | Relationship Scope Risk | 15                   |
      | CUSTOMER_7.8.9_C3_03F318E867 | Relationship Scope Risk | 21                   |
      | CUSTOMER_7.8.9_C4_C4B184E273 | Relationship Scope Risk | 4                    |
      | CUSTOMER_7.8.9_C5_98FFBC4FBE | Relationship Scope Risk | 19                   |
      | CUSTOMER_7.8.9_P1_13A09226C6 | Relationship Scope Risk | 0                    |
      | CUSTOMER_7.8.9_P2_FBFB73E753 | Relationship Scope Risk | 7                    |
      | CUSTOMER_7.8.9_P3_A8BF847CBE | Relationship Scope Risk | 12                   |
      | CUSTOMER_7.8.9_P4_12F9DDE21E | Relationship Scope Risk | 4                    |
      | CUSTOMER_7.8.9_P5_726E06823A | Relationship Scope Risk | 21                   |

  ###########################################################################
  # SCENARIO 10 – RELEVANT LINKS RISK (7.8.10)
  ###########################################################################

  @TC-104
  @ISPREYLGEP-54
  Scenario: Relevant Links risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName      | expectedContribution |
      | CUSTOMER_7.8.10_C1_C8109ECC2 | Relevant Links Risk | 0                    |
      | CUSTOMER_7.8.10_C2_AEB15489B | Relevant Links Risk | 234                  |
      | CUSTOMER_7.8.10_C3_27E9F101C | Relevant Links Risk | 410                  |
      | CUSTOMER_7.8.10_C4_BFDB83DDF | Relevant Links Risk | 88                   |
      | CUSTOMER_7.8.10_C5_F6204AAEF | Relevant Links Risk | 275                  |
      | CUSTOMER_7.8.10_P1_B3DF740DA | Relevant Links Risk | 0                    |
      | CUSTOMER_7.8.10_P2_5EB3F2B08 | Relevant Links Risk | 500                  |
      | CUSTOMER_7.8.10_P3_741101F90 | Relevant Links Risk | 410                  |
      | CUSTOMER_7.8.10_P4_5B8A88DC5 | Relevant Links Risk | 234                  |
      | CUSTOMER_7.8.10_P5_CE2D61BAE | Relevant Links Risk | 7                    |

  ###########################################################################
  # SCENARIO 11 – SOURCE OF FUNDS RISK (7.8.11)
  ###########################################################################

  @TC-132
  @ISPREYLGEP-79
  Scenario: Source Of Funds risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName       | expectedContribution |
      | CUSTOMER_7.8.11_C1_FD199D688 | Source of Funds Risk | 0                    |
      | CUSTOMER_7.8.11_C2_394F8A5DE | Source of Funds Risk | 87                   |
      | CUSTOMER_7.8.11_C3_988EE4047 | Source of Funds Risk | 78                   |
      | CUSTOMER_7.8.11_C4_4CD9B6EA0 | Source of Funds Risk | 13                   |
      | CUSTOMER_7.8.11_C5_DD5B1A941 | Source of Funds Risk | 47                   |
      | CUSTOMER_7.8.11_P1_0E405DF8C | Source of Funds Risk | 0                    |
      | CUSTOMER_7.8.11_P2_BEF9F5E95 | Source of Funds Risk | 63                   |
      | CUSTOMER_7.8.11_P3_290D0BF01 | Source of Funds Risk | 87                   |
      | CUSTOMER_7.8.11_P4_B874D43EF | Source of Funds Risk | 78                   |
      | CUSTOMER_7.8.11_P5_062B7513F | Source of Funds Risk | 1                    |

  ###########################################################################
  # SCENARIO 12 – SOURCE OF WEALTH RISK (7.8.12)
  ###########################################################################

  @TC-105
  @ISPREYLGEP-55
  Scenario: Source Of Wealth risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName        | expectedContribution |
      | CUSTOMER_7.8.12_C1_4AA554E29 | Source Of Wealth Risk | 0                    |
      | CUSTOMER_7.8.12_C2_94E3B80A6 | Source Of Wealth Risk | 77                   |
      | CUSTOMER_7.8.12_C3_29E134959 | Source Of Wealth Risk | 68                   |
      | CUSTOMER_7.8.12_C4_2F182A2AD | Source Of Wealth Risk | 52                   |
      | CUSTOMER_7.8.12_C5_23450F181 | Source Of Wealth Risk | 80                   |
      | CUSTOMER_7.8.12_P1_CBF985E70 | Source Of Wealth Risk | 0                    |
      | CUSTOMER_7.8.12_P2_E8AC8473F | Source Of Wealth Risk | 34                   |
      | CUSTOMER_7.8.12_P3_3B5BD2388 | Source Of Wealth Risk | 77                   |
      | CUSTOMER_7.8.12_P4_062B7EF76 | Source Of Wealth Risk | 23                   |
      | CUSTOMER_7.8.12_P5_4AB9FB908 | Source Of Wealth Risk | 12                   |

  ###########################################################################
  # SCENARIO 13 – MARKET SENSITIVE INFORMATION RISK (7.8.13)
  ###########################################################################

  @TC-106
  @ISPREYLGEP-56
  Scenario: Market sensitive Information risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName                    | expectedContribution |
      | CUSTOMER_7.8.13_C1_5AB495ED4 | Market sensitive Information Risk | 0                    |
      | CUSTOMER_7.8.13_C2_9E22EE2F0 | Market sensitive Information Risk | 100                  |
      | CUSTOMER_7.8.13_C3_A25765D25 | Market sensitive Information Risk | 5                    |
      | CUSTOMER_7.8.13_P1_7A641A0C5 | Market sensitive Information Risk | 0                    |
      | CUSTOMER_7.8.13_P2_891A6FB39 | Market sensitive Information Risk | 100                  |
      | CUSTOMER_7.8.13_P3_5452ED570 | Market sensitive Information Risk | 5                    |

  ###########################################################################
  # SCENARIO 14 – SUSPICIOUS ACTIVITY REPORT (SAR) RISK (7.8.14)
  ###########################################################################

  # TICKET ON HOLD
  @ignore
  @TC-SAR
  Scenario: Suspicious Activity Report (SAR) risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName                        | expectedContribution |
      | CUSTOMER_7.8.14_C1_852BD4C92 | Suspicious Activity Report (SAR) Risk | 0                    |
      | CUSTOMER_7.8.14_C2_2BCAF4179 | Suspicious Activity Report (SAR) Risk | 1000                 |
      | CUSTOMER_7.8.14_C3_2053BD503 | Suspicious Activity Report (SAR) Risk | 1                    |
      | CUSTOMER_7.8.14_P1_5FFC8B84A | Suspicious Activity Report (SAR) Risk | 0                    |
      | CUSTOMER_7.8.14_P2_B3875591D | Suspicious Activity Report (SAR) Risk | 1                    |
      | CUSTOMER_7.8.14_P3_6EE4FF3AF | Suspicious Activity Report (SAR) Risk | 1000                 |

  ###########################################################################
  # SCENARIO 15 – NUMBER OF SAFE-DEPOSIT BOXES RISK (7.8.15)
  ###########################################################################

  @TC-108
  @ISPREYLGEP-58
  Scenario: Number of safe-deposit boxes risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName                    | expectedContribution |
      | CUSTOMER_7.8.15_C1_7857A5FFA | Number of safe-deposit boxes Risk | 0                    |
      | CUSTOMER_7.8.15_C2_D7C8DD8CD | Number of safe-deposit boxes Risk | 0                    |
      | CUSTOMER_7.8.15_C3_DA1CDA8B1 | Number of safe-deposit boxes Risk | 1                    |
      | CUSTOMER_7.8.15_C4_2CCE74CC4 | Number of safe-deposit boxes Risk | 2                    |
      | CUSTOMER_7.8.15_C5_8926B9FF1 | Number of safe-deposit boxes Risk | 3                    |
      | CUSTOMER_7.8.15_P1_4A018AED6 | Number of safe-deposit boxes Risk | 0                    |
      | CUSTOMER_7.8.15_P2_EC91FB8DB | Number of safe-deposit boxes Risk | 2                    |
      | CUSTOMER_7.8.15_P3_D510DE830 | Number of safe-deposit boxes Risk | 3                    |
      | CUSTOMER_7.8.15_P4_EBDE0099A | Number of safe-deposit boxes Risk | 0                    |
      | CUSTOMER_7.8.15_P5_AC1E4AC34 | Number of safe-deposit boxes Risk | 1                    |

  ###########################################################################
  # SCENARIO 16 – COUNTRY OF INCORPORATION RISK (7.8.16)
  ###########################################################################

  @TC-109
  @ISPREYLGEP-59
  Scenario: Country of incorporation risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName                | expectedContribution |
      | CUSTOMER_7.8.16_C1_14F1093E8 | Country of Incorporation Risk | 0                    |
      | CUSTOMER_7.8.16_C2_0C87BC19A | Country of Incorporation Risk | 230                  |
      | CUSTOMER_7.8.16_C3_DC8FD67F9 | Country of Incorporation Risk | 160                  |
      | CUSTOMER_7.8.16_P1_0639F20D0 | Country of Incorporation Risk | 0                    |

  ###########################################################################
  # SCENARIO 17 – COUNTRY OF ORIGIN RISK (7.8.17)
  ###########################################################################

  @TC-125
  @ISPREYLGEP-76
  Scenario: Country of Origin risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName         | expectedContribution |
      | CUSTOMER_7.8.17_C1_F099D565C | Country of Origin Risk | 0                    |
      | CUSTOMER_7.8.17_P1_82099FCC0 | Country of Origin Risk | 98                   |
      | CUSTOMER_7.8.17_P2_739826E4F | Country of Origin Risk | 230                  |
      | CUSTOMER_7.8.17_P3_659D68F05 | Country of Origin Risk | 93                   |
      | CUSTOMER_7.8.17_P4_F9A349A2A | Country of Origin Risk | 5                    |

  ###########################################################################
  # SCENARIO 18 – EMPLOYMENT STATUS RISK (7.8.18)
  ###########################################################################

  @TC-126
  @ISPREYLGEP-77
  Scenario: Employment Status risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName         | expectedContribution |
      | CUSTOMER_7.8.18_C1_CA0BE66A2 | Employment Status Risk | 0                    |
      | CUSTOMER_7.8.18_P1_E2789A844 | Employment Status Risk | 0                    |
      | CUSTOMER_7.8.18_P2_AA1318567 | Employment Status Risk | 80                   |
      | CUSTOMER_7.8.18_P3_06ED62B0D | Employment Status Risk | 100                  |
      | CUSTOMER_7.8.18_P4_0366800D4 | Employment Status Risk | 1                    |
      | CUSTOMER_7.8.18_P5_36BBAC914 | Employment Status Risk | 20                   |

  ###########################################################################
  # SCENARIO 19 – PRESENCE OF PUBLIC FUNDS RISK (7.8.19)
  ###########################################################################

  # TICKET ON HOLD
  @ignore
  @TC-PUBLIC-FUNDS
  Scenario: Presence of Public Funds risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName                | expectedContribution |
      | CUSTOMER_7.8.19_C1_FCD3987C7 | Presence of Public Funds Risk | 0                    |
      | CUSTOMER_7.8.19_C2_B3E7BBAF9 | Presence of Public Funds Risk | 20                   |
      | CUSTOMER_7.8.19_C3_4E5DD3506 | Presence of Public Funds Risk | 40                   |
      | CUSTOMER_7.8.19_C4_9E5DBAEAC | Presence of Public Funds Risk | 60                   |
      | CUSTOMER_7.8.19_C5_08E0368AC | Presence of Public Funds Risk | 100                  |
      | CUSTOMER_7.8.19_P1_ABAD7E84F | Presence of Public Funds Risk | 0                    |
      | CUSTOMER_7.8.19_P2_1AC9074D4 | Presence of Public Funds Risk | 10                   |
      | CUSTOMER_7.8.19_P3_4CFF5BC93 | Presence of Public Funds Risk | 30                   |
      | CUSTOMER_7.8.19_P4_13A890DF6 | Presence of Public Funds Risk | 50                   |
      | CUSTOMER_7.8.19_P5_CC9567792 | Presence of Public Funds Risk | 70                   |

  ###########################################################################
  # SCENARIO 20 – LINKS TO HIGH-RISK SECTORS RISK (7.8.20)
  ###########################################################################

  @TC-111
  @ISPREYLGEP-61
  Scenario: Links to high-risk sectors risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName                  | expectedContribution |
      | CUSTOMER_7.8.20_C1_8588B6DF4 | Links to high-risk sectors Risk | 0                    |
      | CUSTOMER_7.8.20_C2_397534C19 | Links to high-risk sectors Risk | 60                   |
      | CUSTOMER_7.8.20_C3_0F008FE18 | Links to high-risk sectors Risk | 45                   |
      | CUSTOMER_7.8.20_C4_5037F1822 | Links to high-risk sectors Risk | 20                   |
      | CUSTOMER_7.8.20_C5_67B6F6085 | Links to high-risk sectors Risk | 0                    |
      | CUSTOMER_7.8.20_P1_16CB022DD | Links to high-risk sectors Risk | 0                    |
      | CUSTOMER_7.8.20_P2_238257B5F | Links to high-risk sectors Risk | 55                   |
      | CUSTOMER_7.8.20_P3_B33FE8488 | Links to high-risk sectors Risk | 35                   |
      | CUSTOMER_7.8.20_P4_E559A0137 | Links to high-risk sectors Risk | 40                   |
      | CUSTOMER_7.8.20_P5_418E98A0A | Links to high-risk sectors Risk | 10                   |

  ###########################################################################
  # SCENARIO 21 – NATIONALITY RISK (7.8.21)
  ###########################################################################

  @TC-133
  @ISPREYLGEP-80
  Scenario: Nationality risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName   | expectedContribution |
      | CUSTOMER_7.8.21_C1_B2F6F4CF7 | Nationality Risk | 0                    |
      | CUSTOMER_7.8.21_P1_23FD016E2 | Nationality Risk | 9                    |
      | CUSTOMER_7.8.21_P2_DC8C81AFA | Nationality Risk | 145                  |
      | CUSTOMER_7.8.21_P3_B3C76FEBE | Nationality Risk | 61                   |
      | CUSTOMER_7.8.21_P4_438E5F5C7 | Nationality Risk | 100                  |

  ###########################################################################
  # SCENARIO 22 – RESIDENCE RISK (7.8.22)
  ###########################################################################

  @TC-134
  @ISPREYLGEP-81
  Scenario: Residence risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName | expectedContribution |
      | CUSTOMER_7.8.22_C1_565D29CA8 | Residence Risk | 0                    |
      | CUSTOMER_7.8.22_P1_41C40D483 | Residence Risk | 79                   |
      | CUSTOMER_7.8.22_P2_F14EED371 | Residence Risk | 210                  |
      | CUSTOMER_7.8.22_P3_9F316E3D5 | Residence Risk | 135                  |
      | CUSTOMER_7.8.22_P4_FFA969FD0 | Residence Risk | 25                   |

  ###########################################################################
  # SCENARIO 23 – CRIMINAL LEGAL PROCEEDING RISK (7.8.23)
  ###########################################################################

  # TICKET ON HOLD
  @ignore
  @TC-CRIMINAL-LEGAL-PROCEEDING
  Scenario: Criminal Legal Proceeding risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName                 | expectedContribution |
      | CUSTOMER_7.8.23_C1_837CCFFFC | Criminal Legal Proceeding Risk | 0                    |
      | CUSTOMER_7.8.23_C2_4079F31A4 | Criminal Legal Proceeding Risk | 10050                |
      | CUSTOMER_7.8.23_C3_64D0B64F3 | Criminal Legal Proceeding Risk | 1                    |
      | CUSTOMER_7.8.23_P1_2B63F6AC2 | Criminal Legal Proceeding Risk | 0                    |
      | CUSTOMER_7.8.23_P2_D9ED111A1 | Criminal Legal Proceeding Risk | 10050                |
      | CUSTOMER_7.8.23_P3_7C706C932 | Criminal Legal Proceeding Risk | 1                    |

  ###########################################################################
  # SCENARIO 24 – COMPANIES ISSUING BEARER SHARES RISK (7.8.24)
  ###########################################################################

  @TC-113
  @ISPREYLGEP-63
  Scenario: Companies issuing bearer shares risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName                       | expectedContribution |
      | CUSTOMER_7.8.24_C1_6E66A1DBF | Companies issuing bearer shares Risk | 0                    |
      | CUSTOMER_7.8.24_C2_45605B936 | Companies issuing bearer shares Risk | 10050                |
      | CUSTOMER_7.8.24_C3_17E1A9CE2 | Companies issuing bearer shares Risk | 1                    |
      | CUSTOMER_7.8.24_P1_C25F66B40 | Companies issuing bearer shares Risk | 0                    |

  ###########################################################################
  # SCENARIO 25 – ARMAMENTS FLAG RISK (7.8.25)
  ###########################################################################

  @TC-114
  @ISPREYLGEP-64
  Scenario: Armaments Flag risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName      | expectedContribution |
      | CUSTOMER_7.8.25_C1_BD676AC51 | Armaments Flag Risk | 0                    |
      | CUSTOMER_7.8.25_C2_D97B7DB17 | Armaments Flag Risk | 1000                 |
      | CUSTOMER_7.8.25_C3_9517AAF22 | Armaments Flag Risk | 1                    |
      | CUSTOMER_7.8.25_P1_AC2B39C8B | Armaments Flag Risk | 0                    |
      | CUSTOMER_7.8.25_P2_A8EDCBF86 | Armaments Flag Risk | 1000                 |
      | CUSTOMER_7.8.25_P3_7D2175BA2 | Armaments Flag Risk | 1                    |

  ###########################################################################
  # SCENARIO 26 – COMPLEX STRUCTURE RISK (7.8.26)
  ###########################################################################

  # TICKET ON HOLD
  @ignore
  @TC-COMPLEX-STRUCTURE
  Scenario: Complex Structure risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName         | expectedContribution |
      | CUSTOMER_7.8.26_C1_DA6A1BABF | Complex Structure Risk | 0                    |
      | CUSTOMER_7.8.26_C2_A27E8C099 | Complex Structure Risk | 10                   |
      | CUSTOMER_7.8.26_C3_A74008231 | Complex Structure Risk | 1                    |
      | CUSTOMER_7.8.26_P1_1698BB0BB | Complex Structure Risk | 0                    |
      | CUSTOMER_7.8.26_P2_8B526D6E2 | Complex Structure Risk | 10                   |
      | CUSTOMER_7.8.26_P3_5BD238572 | Complex Structure Risk | 1                    |

  ###########################################################################
  # SCENARIO 27 – CONTACT WITH CUSTOMER RISK (7.8.27)
  ###########################################################################

  @TC-136
  @ISPREYLGEP-83
  Scenario: Contact With Customer risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName             | expectedContribution |
      | CUSTOMER_7.8.27_C1_24FA7663E | Contact With Customer Risk | 0                    |
      | CUSTOMER_7.8.27_C2_E5444D4F8 | Contact With Customer Risk | 30                   |
      | CUSTOMER_7.8.27_C3_181A5934E | Contact With Customer Risk | 1                    |
      | CUSTOMER_7.8.27_P1_2F7439A3A | Contact With Customer Risk | 0                    |
      | CUSTOMER_7.8.27_P2_8DD141396 | Contact With Customer Risk | 30                   |
      | CUSTOMER_7.8.27_P3_40E5C0C59 | Contact With Customer Risk | 1                    |

  ###########################################################################
  # SCENARIO 28 – LEGAL FORM RISK (7.8.28)
  ###########################################################################

  @TC-115
  @ISPREYLGEP-65
  Scenario: Legal Form risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName  | expectedContribution |
      | CUSTOMER_7.8.28_C1_01EC43266 | Legal Form Risk | 0                    |
      | CUSTOMER_7.8.28_C2_CF14E6337 | Legal Form Risk | 20                   |
      | CUSTOMER_7.8.28_C3_48F5F9918 | Legal Form Risk | 25                   |
      | CUSTOMER_7.8.28_P1_A2A61272B | Legal Form Risk | 0                    |
      | CUSTOMER_7.8.28_P2_E51F07CA8 | Legal Form Risk | 0                    |
      | CUSTOMER_7.8.28_P3_BAC10E30F | Legal Form Risk | 0                    |

  ###########################################################################
  # SCENARIO 29 – COMMERCIAL ACCOUNT TYPE (OPCO) RISK (7.8.29)
  ###########################################################################

  # TICKET ON HOLD
  @ignore
  @TC-OPCO
  Scenario: Commercial Account Type (OPCO) risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName                      | expectedContribution |
      | CUSTOMER_7.8.29_C1_341C3C7CE | Commercial Account Type (OPCO) Risk | 0                    |
      | CUSTOMER_7.8.29_C2_3933F9F48 | Commercial Account Type (OPCO) Risk | 500                  |
      | CUSTOMER_7.8.29_C3_0547A1BF8 | Commercial Account Type (OPCO) Risk | 300                  |
      | CUSTOMER_7.8.29_P1_54DA24792 | Commercial Account Type (OPCO) Risk | 0                    |
      | CUSTOMER_7.8.29_P2_F446D9B1B | Commercial Account Type (OPCO) Risk | 0                    |
      | CUSTOMER_7.8.29_P3_CC029F5B9 | Commercial Account Type (OPCO) Risk | 0                    |

  ###########################################################################
  # SCENARIO 30 – INTERNAL REJECTED SUBJECTS RISK (7.8.36)
  ###########################################################################

  # TICKET ON HOLD
  @ignore
  @TC-INTERNAL-REJECTED-SUBJECTS
  Scenario: Internal Rejected Subjects risk factor contributions are calculated as expected
    Given CDD risk-factor scenarios are ready for testing
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName                  | expectedContribution |
      | CUSTOMER_7.8.36_C1_4E9094551 | Internal Rejected Subjects Risk | 0                    |
      | CUSTOMER_7.8.36_C2_C71C8B9C6 | Internal Rejected Subjects Risk | 1000                 |
      | CUSTOMER_7.8.36_C3_C2BB541B5 | Internal Rejected Subjects Risk | 1                    |
      | CUSTOMER_7.8.36_P1_D6BCD388A | Internal Rejected Subjects Risk | 0                    |
      | CUSTOMER_7.8.36_P2_775C40B56 | Internal Rejected Subjects Risk | 1000                 |
      | CUSTOMER_7.8.36_P3_E69E0329D | Internal Rejected Subjects Risk | 1                    |