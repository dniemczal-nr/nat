#mvn clean verify -Dcucumber.filter.tags="@BFD" -Dbrowser=chrome -Dapplication.environment=QA2 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@BFD

Feature: BFD triggering for different orgunits

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario Outline: NetReveal BFD trigger and status check
    When I trigger BFD extraction for orgunit: "<orgunit>"
    And I wait here for: "<thatMany>" seconds
    Then I assert that that there are no failed exports for tested "<orgunit>"
    And all expected files from the latest export should exist:
      | ALERTS                                            |
      | AUDIT_LOGS                                        |
      | ACCOUNTS                                          |
      | WORKFLOWS                                         |
      | CUSTOMERS                                         |
      | SCORE_CONTRIBUTIONS                               |
      | RISK_LEVELS                                       |
      | RISK_LEVEL_TRANSITIONS                            |
      | CDD_CHECKS                                        |
      | CDD_LOOKUP_LISTS                                  |
      | CUSTOMER_UBOS                                     |
      | WLM_CHECKS                                        |
      | WLM_WORLDCHECK_EXCLUSION_LIST                     |
      | WLM_INTERNAL_EXCLUSION_LIST                       |
      | WLM_EXTERNAL_LISTS                                |
      | WLM_MATCHES                                       |
      | WLM_EU_FROZEN                                     |
      | WLM_BADGUYS_ALL_INTESASANPAOLO_FP                 |
      | INTERNAL_LIST_CFT                                 |
      | WLM_SUBJECTS_WITH_NOTE18                          |
      | WLM_MOODYS_WATCHLIST                              |
      | WLM_SOCIETA_CLUSTER_MUNITIONS_ANTI_PERSONNEL_MINES|
      | REYL_WC_SANCTIONS_KEYWORDS_LIST                   |

    And all status files should contain DONE

    Examples:
      | orgunit | thatMany |
      | 44      | 300      |