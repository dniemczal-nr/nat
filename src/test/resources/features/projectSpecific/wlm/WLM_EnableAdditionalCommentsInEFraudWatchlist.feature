@all
#@wlm
@P2
@WLM_EnableCommentsIneFraudWatchlist

Feature: [DNBPLATMIG-5397][POC] Enable additional comments (fields) in eFraud Watchlist

  Background:
    Given I open environment

  @DNBPLATMIG-5397
  Scenario: Checking if eFraudWatchlistAML is added and add it if not
    When I run DB update from file: "DNBPLATMIG-5397.sql"

  @DNBPLATMIG-5397
  Scenario Outline: Checking if eFraudWatchlistAML is added - GUI
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
    And I enter value: "<listName>" to filter field: "List Name"
    Then I see link with field: "" and text: "<listName>"

    Examples:
      | listName           |
      | eFraudWatchlistAML |

  @DNBPLATMIG-5397
  Scenario: Loading eFraud files
    #When I set connection with BATCH server
    #And I set SFTP Channel connection with BATCH server
    #And I put file "DNB_EFRAUD_WATCHLIST_AML_20230101115958_full.txt" into "/opt/netreveal/dnb_qa_batch_1/InBox/CAT" remote server folder
    #And I put file "DNB_EFRAUD_WATCHLIST_AML_20230101115958_delta.txt" into "/opt/netreveal/dnb_qa_batch_1/InBox/CAT" remote server folder
    #And I disconnect SFTP Channel from BATCH server
    And I send ssh command: "cd /opt/netreveal/dnb_qa_batch_1/PF_Scripts/"
    And I send ssh command: "sh ./LOAD-EFRAUDWATCHLIST.sh 20230101115958 EFRAUD_FULL"
    #And I send ssh command: "sh ./LOAD-EFRAUDWATCHLIST.sh 20230101115958 EFRAUD_DELTA"
    And I disconnect EXEC Channel from BATCH server
    And I disconnect from BATCH server