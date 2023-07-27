#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealAlertFromBatch

Feature: Check if Batch alerts were generated as expected

  @NetRevealAlertFromBatch_DbCheck_ITA
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for file: "<file>"
    When I get from DB and store list of alerts that have been generated on date of last QA build from CUSTOMERS file "<file>"
    Then I assert that data for generated Batch alerts in DB are correct for file "<file>"

    Examples:
      | file  |
      | CUSTOMERS_ITA_YYYYMMDD.txt |

  @NetRevealAlertFromBatch_DbCheck_ARG
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for file: "<file>"
    When I get from DB and store list of alerts that have been generated on date of last QA build from CUSTOMERS file "<file>"
    Then I assert that data for generated Batch alerts in DB are correct for file "<file>"

    Examples:
      | file  |
      | CUSTOMERS_ARG_YYYYMMDD.txt |

  @NetRevealAlertFromBatch_DbCheck_CAN
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for file: "<file>"
    When I get from DB and store list of alerts that have been generated on date of last QA build from CUSTOMERS file "<file>"
    Then I assert that data for generated Batch alerts in DB are correct for file "<file>"

    Examples:
      | file  |
      | CUSTOMERS_CAN_YYYYMMDD.txt |

  @NetRevealAlertFromBatch_DbCheck_USA
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for file: "<subject_id>"
    When I get from DB and store list of alerts that have been generated on date of last QA build from CUSTOMERS file "<file>"
    Then I assert that data for generated Batch alerts in DB are correct for file "<file>"

    Examples:
      | file  |
      | CUSTOMERS_USA_YYYYMMDD.txt |

  @NetRevealAlertFromBatch_DbCheck_LUX
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for file: "<file>"
    When I get from DB and store list of alerts that have been generated on date of last QA build from CUSTOMERS file "<file>"
    Then I assert that data for generated Batch alerts in DB are correct for file "<file>"

    Examples:
      | file  |
      | CUSTOMERS_LUX_YYYYMMDD.txt |
