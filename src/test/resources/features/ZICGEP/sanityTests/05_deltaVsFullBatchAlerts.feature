#mvn clean verify -Dcucumber.filter.tags="@NetRevealDeltaVsFullAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealDeltaVsFullAlertFromBatch

Feature: Check if Batch alerts were generated as expected

  @NetRevealDeltaVsFullAlertsFromBatch_DbCheck_ITA
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastCustomersPutDate.txt" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I get from DB and store "delta" alerts generated from remembered CUSTOMERS file after date from "lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory
    And I verify data in DB for generated Batch alerts and store results
    And I save stored alerts in csv file with "deltaVsFullAlertsFromBatch_<orgUnit>" name, put it locally in "Batch Alerts History" test files and remember as "batchAlertsFile"
    And I create new directory with current Jenkins Build Info as name in SVN "Batch Alerts History" folder
    And I put file "remembered:batchAlertsFile" from "Batch Alerts History" local test files to SVN "inJenkinsBuildFolder:Batch Alerts History" folder replacing it if exists
    And I assert that data for generated Batch alerts in DB is correct
    Examples:
      | orgUnit |
      | ITA     |

  @NetRevealDeltaVsFullAlertsFromBatch_DbCheck_CAN
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastCustomersPutDate.txt" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I get from DB and store "delta" alerts generated from remembered CUSTOMERS file after date from "lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory
    And I verify data in DB for generated Batch alerts and store results
    And I save stored alerts in csv file with "deltaVsFullAlertsFromBatch_<orgUnit>" name, put it locally in "Batch Alerts History" test files and remember as "batchAlertsFile"
    And I create new directory with current Jenkins Build Info as name in SVN "Batch Alerts History" folder
    And I put file "remembered:batchAlertsFile" from "Batch Alerts History" local test files to SVN "inJenkinsBuildFolder:Batch Alerts History" folder replacing it if exists
    And I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit |
      | CAN     |

  @NetRevealDeltaVsFullAlertsFromBatch_DbCheck_ARG
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastCustomersPutDate.txt" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I get from DB and store "delta" alerts generated from remembered CUSTOMERS file after date from "lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory
    And I verify data in DB for generated Batch alerts and store results
    And I save stored alerts in csv file with "deltaVsFullAlertsFromBatch_<orgUnit>" name, put it locally in "Batch Alerts History" test files and remember as "batchAlertsFile"
    And I create new directory with current Jenkins Build Info as name in SVN "Batch Alerts History" folder
    And I put file "remembered:batchAlertsFile" from "Batch Alerts History" local test files to SVN "inJenkinsBuildFolder:Batch Alerts History" folder replacing it if exists
    And I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit |
      | ARG     |

  @NetRevealDeltaVsFullAlertsFromBatch_DbCheck_USA
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastCustomersPutDate.txt" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I get from DB and store "delta" alerts generated from remembered CUSTOMERS file after date from "lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory
    And I verify data in DB for generated Batch alerts and store results
    And I save stored alerts in csv file with "deltaVsFullAlertsFromBatch_<orgUnit>" name, put it locally in "Batch Alerts History" test files and remember as "batchAlertsFile"
    And I create new directory with current Jenkins Build Info as name in SVN "Batch Alerts History" folder
    And I put file "remembered:batchAlertsFile" from "Batch Alerts History" local test files to SVN "inJenkinsBuildFolder:Batch Alerts History" folder replacing it if exists
    And I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit |
      | USA     |

  @NetRevealDeltaVsFullAlertsFromBatch_DbCheck_LUX
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastCustomersPutDate.txt" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I get from DB and store "delta" alerts generated from remembered CUSTOMERS file after date from "lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory
    And I verify data in DB for generated Batch alerts and store results
    And I save stored alerts in csv file with "deltaVsFullAlertsFromBatch_<orgUnit>" name, put it locally in "Batch Alerts History" test files and remember as "batchAlertsFile"
    And I create new directory with current Jenkins Build Info as name in SVN "Batch Alerts History" folder
    And I put file "remembered:batchAlertsFile" from "Batch Alerts History" local test files to SVN "inJenkinsBuildFolder:Batch Alerts History" folder replacing it if exists
    And I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit |
      | LUX     |