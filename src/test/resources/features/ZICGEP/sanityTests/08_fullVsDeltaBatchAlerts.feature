#mvn clean verify -Dcucumber.filter.tags="@NetRevealFullVsDeltaAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealFullVsDeltaAlertFromBatch

Feature: Check if Batch alerts were generated as expected

  #asercje ze customerzyz pliku dla orgunitu danego istnieją w bazie

  @NetRevealFullVsDeltaAlertFromBatch_DbCheck_ITA
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastSetCronScheduleDatetime.txt" from SVN automationTestsWorkspace folder and put it locally in "WATCHLIST" test files
    And I get from DB and store "full" alerts generated from remembered CUSTOMERS file after date from "lastSetCronScheduleDatetime.txt" file located in "WATCHLIST" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit |
      | ITA     |

  @NetRevealFullVsDeltaAlertFromBatch_DbCheck_CAN
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastSetCronScheduleDatetime.txt" from SVN automationTestsWorkspace folder and put it locally in "WATCHLIST" test files
    And I get from DB and store "full" alerts generated from remembered CUSTOMERS file after date from "lastSetCronScheduleDatetime.txt" file located in "WATCHLIST" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit |
      | CAN     |

  @NetRevealFullVsDeltaAlertFromBatch_DbCheck_ARG
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastSetCronScheduleDatetime.txt" from SVN automationTestsWorkspace folder and put it locally in "WATCHLIST" test files
    And I get from DB and store "full" alerts generated from remembered CUSTOMERS file after date from "lastSetCronScheduleDatetime.txt" file located in "WATCHLIST" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit |
      | ARG     |

  @NetRevealFullVsDeltaAlertFromBatch_DbCheck_USA
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastSetCronScheduleDatetime.txt" from SVN automationTestsWorkspace folder and put it locally in "WATCHLIST" test files
    And I get from DB and store "full" alerts generated from remembered CUSTOMERS file after date from "lastSetCronScheduleDatetime.txt" file located in "WATCHLIST" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit |
      | USA     |

  @NetRevealFullVsDeltaAlertFromBatch_DbCheck_LUX
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB for orgUnit code: "<orgUnit>"
    When I get CUSTOMERS file with orgUnit "<orgUnit>" from SVN automationTestsWorkspace folder, remember its name and put it locally
    And I get file "lastSetCronScheduleDatetime.txt" from SVN automationTestsWorkspace folder and put it locally in "WATCHLIST" test files
    And I get from DB and store "full" alerts generated from remembered CUSTOMERS file after date from "lastSetCronScheduleDatetime.txt" file located in "WATCHLIST" test files directory
    Then I assert that data for generated Batch alerts in DB is correct

    Examples:
      | orgUnit |
      | LUX     |