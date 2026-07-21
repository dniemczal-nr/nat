#mvn clean verify -Dcucumber.filter.tags=@REYL_CDD_WLM -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

# Note: WLM Risk factors contribute to the customer risk only as a result of WLM alert adjudication. It should be retested after implementation of WLM workflow. This test concentrated only on Risk Factors by updating CUSTOMER_DYNAMIC table. Tests needs to be rewrite then
@REYL_CDD
@REYL_CDD_WLM
@REYL-CDD-RISK-FACTORS
@REYL-CDD-RISK-FACTORS_WLM

Feature: 13 CDD - XX - Risk factor scenarios CDD WLM (REYL)

  @TC-RISKFACTORSWLM-LOAD
  Scenario: Load CDD WLM risk-factor test customers and process them
    Given I increment endofday by one for default orgunit
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for default orgunit
    And I save the current timestamp from the database
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/CDD/scenariosCDDWLM/CUSTOMERS_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    And I wait for the scoring to finish

  @TC-RISKFACTORSWLM-FLAGUPDATE
  Scenario Outline: I change flags for CDD Risk factors in CUSTOMER_DYNAMIC table
    And I update the customer with ID "<customerId>" to have "<flagName>" flag with value "<flagValue>" in table "CUSTOMER_DYNAMIC"
    Examples:
      | customerId                   | flagName                   | flagValue |
      | CUSTOMER_7.8.30_C1_4E9094551 | SANCTIONED_FLAG            | Y         |
      | CUSTOMER_7.8.30_C2_C71C8B9C6 | SANCTIONED_FLAG            | N         |
      | CUSTOMER_7.8.30_P1_D6BCD388A | SANCTIONED_FLAG            | Y         |
      | CUSTOMER_7.8.30_P2_775C40B56 | SANCTIONED_FLAG            | N         |
      | CUSTOMER_7.8.31_C1_4E9094551 | PEP_FLAG                   | Y         |
      | CUSTOMER_7.8.31_C2_C71C8B9C6 | PEP_FLAG                   | N         |
      | CUSTOMER_7.8.31_P1_D6BCD388A | PEP_FLAG                   | Y         |
      | CUSTOMER_7.8.31_P2_775C40B56 | PEP_FLAG                   | N         |
      | CUSTOMER_7.8.32_C1_4E9094551 | PEP_TYPE                   | DOMP      |
      | CUSTOMER_7.8.32_C2_C71C8B9C6 | PEP_TYPE                   | FORP      |
      | CUSTOMER_7.8.32_P1_D6BCD388A | PEP_TYPE                   | DOMP      |
      | CUSTOMER_7.8.32_P2_775C40B56 | PEP_TYPE                   | FORP      |
      | CUSTOMER_7.8.33_C1_4E9094551 | RCA_FLAG                   | Y         |
      | CUSTOMER_7.8.33_C2_C71C8B9C6 | RCA_FLAG                   | N         |
      | CUSTOMER_7.8.33_P1_D6BCD388A | RCA_FLAG                   | Y         |
      | CUSTOMER_7.8.33_P2_775C40B56 | RCA_FLAG                   | N         |
      | CUSTOMER_7.8.34_C1_4E9094551 | ON_INTERNAL_WATCHLIST_FLAG | Y         |
      | CUSTOMER_7.8.34_C2_C71C8B9C6 | ON_INTERNAL_WATCHLIST_FLAG | N         |
      | CUSTOMER_7.8.34_P1_D6BCD388A | ON_INTERNAL_WATCHLIST_FLAG | Y         |
      | CUSTOMER_7.8.34_P2_775C40B56 | ON_INTERNAL_WATCHLIST_FLAG | N         |

  @TC-RISKFACTORSWLM-NRFUPDATE
  Scenario Outline: I change NEED_RESCORE_FLAG for customers to rescore them
    Given I update the customer with ID "<customerId>" to have "NEED_RESCORE_FLAG" flag with value "Y" in table "CUSTOMER_DYNAMIC"
    Examples:
      | customerId                   |
      | CUSTOMER_7.8.30_C1_4E9094551 |
      | CUSTOMER_7.8.30_C2_C71C8B9C6 |
      | CUSTOMER_7.8.30_P1_D6BCD388A |
      | CUSTOMER_7.8.30_P2_775C40B56 |
      | CUSTOMER_7.8.31_C1_4E9094551 |
      | CUSTOMER_7.8.31_C2_C71C8B9C6 |
      | CUSTOMER_7.8.31_P1_D6BCD388A |
      | CUSTOMER_7.8.31_P2_775C40B56 |
      | CUSTOMER_7.8.32_C1_4E9094551 |
      | CUSTOMER_7.8.32_C2_C71C8B9C6 |
      | CUSTOMER_7.8.32_P1_D6BCD388A |
      | CUSTOMER_7.8.32_P2_775C40B56 |
      | CUSTOMER_7.8.33_C1_4E9094551 |
      | CUSTOMER_7.8.33_C2_C71C8B9C6 |
      | CUSTOMER_7.8.33_P1_D6BCD388A |
      | CUSTOMER_7.8.33_P2_775C40B56 |
      | CUSTOMER_7.8.34_C1_4E9094551 |
      | CUSTOMER_7.8.34_C2_C71C8B9C6 |
      | CUSTOMER_7.8.34_P1_D6BCD388A |
      | CUSTOMER_7.8.34_P2_775C40B56 |

  Scenario: Wait for rescore
    And I wait here for: "200" seconds


  ###########################################################################
  # SCENARIO 1 – WLM Sanctioned Risk (7.8.30)
  ###########################################################################
  @TC-WLM-SANCTIONED
  Scenario: WLM Sanctioned Risk factor contributions are calculated as expected
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName      | expectedContribution |
      | CUSTOMER_7.8.30_C1_4E9094551 | WLM Sanctioned Risk | 55000                |
      | CUSTOMER_7.8.30_C2_C71C8B9C6 | WLM Sanctioned Risk | 0                    |
      | CUSTOMER_7.8.30_P1_D6BCD388A | WLM Sanctioned Risk | 55000                |
      | CUSTOMER_7.8.30_P2_775C40B56 | WLM Sanctioned Risk | 0                    |

  ###########################################################################
  # SCENARIO 2 – WLM PEP Risk (7.8.31)
  ###########################################################################
  @TC-WLM-PEPRISK
  Scenario: WLM PEP Risk factor contributions are calculated as expected
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName | expectedContribution |
      | CUSTOMER_7.8.31_P1_D6BCD388A | WLM PEP Risk   | 1000                    |
      | CUSTOMER_7.8.31_P2_775C40B56 | WLM PEP Risk   | 0                 |

  ###########################################################################
  # SCENARIO 3 – WLM PEP Type Risk (7.8.32)
  ###########################################################################
  @TC-WLM-PEPTYPE
  Scenario: WLM PEP Type Risk factor contributions are calculated as expected
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName    | expectedContribution |
      | CUSTOMER_7.8.32_P1_D6BCD388A | WLM PEP Type Risk | 70                   |
      | CUSTOMER_7.8.32_P2_775C40B56 | WLM PEP Type Risk | 80                   |

  ###########################################################################
  # SCENARIO 4 – WLM RCA Risk (7.8.34)
  ###########################################################################
  @TC-WLM-RCA
  Scenario: WLM RCA Risk factor contributions are calculated as expected
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName | expectedContribution |
      | CUSTOMER_7.8.33_C1_4E9094551 | WLM RCA Risk   | 55000                |
      | CUSTOMER_7.8.33_C2_C71C8B9C6 | WLM RCA Risk   | 0                    |
      | CUSTOMER_7.8.33_P1_D6BCD388A | WLM RCA Risk   | 55000                |
      | CUSTOMER_7.8.33_P2_775C40B56 | WLM RCA Risk   | 0                    |

  ###########################################################################
  # SCENARIO 5 – WLM Internal List Risk (7.8.34)
  ###########################################################################
  @TC-WLM-INTERNALLIST
  Scenario: WLM Internal List Risk factor contributions are calculated as expected
    Then the following CDD risk-factor contributions are present:
      | customerId                   | riskFactorName         | expectedContribution |
      | CUSTOMER_7.8.34_C1_4E9094551 | WLM Internal List Risk | 10050                |
      | CUSTOMER_7.8.34_C2_C71C8B9C6 | WLM Internal List Risk | 0                    |
      | CUSTOMER_7.8.34_P1_D6BCD388A | WLM Internal List Risk | 10050                |
      | CUSTOMER_7.8.34_P2_775C40B56 | WLM Internal List Risk | 0                    |

  ###########################################################################################################
  # Check whether the WLM Pep Risk and WLM PEP Type Risk contributors are generated for Corporate
  ###########################################################################################################
  @TC-WLM-PEPNOTPRESENT
  Scenario: WLM Internal List Risk factor contributions are calculated as expected
    Then the following CDD risk-factor contributions are not present:
      | customerId                   | riskFactorName    |
      | CUSTOMER_7.8.31_C1_4E9094551 | WLM PEP Risk      |
      | CUSTOMER_7.8.31_C2_C71C8B9C6 | WLM PEP Risk      |
      | CUSTOMER_7.8.32_C1_4E9094551 | WLM PEP Type Risk |
      | CUSTOMER_7.8.32_C2_C71C8B9C6 | WLM PEP Type Risk |
