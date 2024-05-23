#mvn clean verify -Dcucumber.filter.tags="@NetRevealFullVsDeltaAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealFullVsDeltaAlertFromBatch

Feature: Check if Batch alerts were generated as expected

  @NetRevealFullVsDeltaAlertFromBatch_DbCheck_ITA
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "<lastSetCronScheduleDatetimeSaveFile>" from SVN automationTestsWorkspace folder and put it locally in "WATCHLIST" test files
    And I wait for 3 minutes to elapse after the set CRON trigger time stored in file "<lastSetCronScheduleDatetimeSaveFile>"
    And I get from DB and store "full" alerts generated from remembered CUSTOMERS file after date from "<lastSetCronScheduleDatetimeSaveFile>" file located in "WATCHLIST" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit | lastSetCronScheduleDatetimeSaveFile |
      | ITA     | lastSetCronScheduleDatetime.txt     |

  @NetRevealFullVsDeltaAlertFromBatch_DbCheck_CAN
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "<lastSetCronScheduleDatetimeSaveFile>" from SVN automationTestsWorkspace folder and put it locally in "WATCHLIST" test files
    And I get from DB and store "full" alerts generated from remembered CUSTOMERS file after date from "<lastSetCronScheduleDatetimeSaveFile>" file located in "WATCHLIST" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit | lastSetCronScheduleDatetimeSaveFile |
      | CAN     | lastSetCronScheduleDatetime.txt     |

  @NetRevealFullVsDeltaAlertFromBatch_DbCheck_ARG
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "<lastSetCronScheduleDatetimeSaveFile>" from SVN automationTestsWorkspace folder and put it locally in "WATCHLIST" test files
    And I get from DB and store "full" alerts generated from remembered CUSTOMERS file after date from "<lastSetCronScheduleDatetimeSaveFile>" file located in "WATCHLIST" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit | lastSetCronScheduleDatetimeSaveFile |
      | ARG     | lastSetCronScheduleDatetime.txt     |

  @NetRevealFullVsDeltaAlertFromBatch_DbCheck_USA
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "<lastSetCronScheduleDatetimeSaveFile>" from SVN automationTestsWorkspace folder and put it locally in "WATCHLIST" test files
    And I get from DB and store "full" alerts generated from remembered CUSTOMERS file after date from "<lastSetCronScheduleDatetimeSaveFile>" file located in "WATCHLIST" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit | lastSetCronScheduleDatetimeSaveFile |
      | USA     | lastSetCronScheduleDatetime.txt     |

  @NetRevealFullVsDeltaAlertFromBatch_DbCheck_LUX
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "<lastSetCronScheduleDatetimeSaveFile>" from SVN automationTestsWorkspace folder and put it locally in "WATCHLIST" test files
    And I get from DB and store "full" alerts generated from remembered CUSTOMERS file after date from "<lastSetCronScheduleDatetimeSaveFile>" file located in "WATCHLIST" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit | lastSetCronScheduleDatetimeSaveFile |
      | LUX     | lastSetCronScheduleDatetime.txt     |