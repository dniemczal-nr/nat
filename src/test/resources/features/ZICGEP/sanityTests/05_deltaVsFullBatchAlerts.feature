#mvn clean verify -Dcucumber.filter.tags="@NetRevealDeltaVsFullAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealDeltaVsFullAlertFromBatch

Feature: Check if Batch alerts were generated as expected

  @NetRevealDeltaVsFullAlertFromBatch_DbCheck_ITA
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastCustomersPutDate.txt" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I get from DB and store "delta" alerts generated from remembered CUSTOMERS file after date from "lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit |
      | ITA     |

  @NetRevealDeltaVsFullAlertFromBatch_DbCheck_CAN
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastCustomersPutDate.txt" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I get from DB and store "delta" alerts generated from remembered CUSTOMERS file after date from "lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit |
      | CAN     |

  @NetRevealDeltaVsFullAlertFromBatch_DbCheck_ARG
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastCustomersPutDate.txt" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I get from DB and store "delta" alerts generated from remembered CUSTOMERS file after date from "lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit |
      | ARG     |

  @NetRevealDeltaVsFullAlertFromBatch_DbCheck_USA
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastCustomersPutDate.txt" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I get from DB and store "delta" alerts generated from remembered CUSTOMERS file after date from "lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit |
      | USA     |

  @NetRevealDeltaVsFullAlertFromBatch_DbCheck_LUX
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastCustomersPutDate.txt" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I get from DB and store "delta" alerts generated from remembered CUSTOMERS file after date from "lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit |
      | LUX     |