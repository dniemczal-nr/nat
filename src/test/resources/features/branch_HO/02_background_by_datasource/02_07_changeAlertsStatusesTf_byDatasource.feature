#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_01_background_01_06 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_HO_02_background_by_datasource
@ISPT3_branch_HO_02_background_by_datasource_02_07

Feature: 02 Background - 07 - Change Transaction Filtering Alert Statuses

  Background:
    Given I open NetReveal Environment

  @ISPT3_branch_FR_HO_02_background_TF_by_datasource
  @ISPT3_branch_FR_HO_02_background_TF_by_datasource_02_07
  Scenario Outline: I update the alerts statuses for workflow tests by datasource
    When I update workflow statuses to "<status>" for datasource "<datasource>"


    @ds_money_transfer
    Examples: Money Transfer statuses
      | datasource     | status        |
  # Match Excluded
      | Money Transfer | S_WLM_WL_109  |
  # Released (ME)
      | Money Transfer | S_WLM_WL_110  |
  # Assigned
      | Money Transfer | S_WLM_WL_005  |
  # Pending RFI
     # | Money Transfer | S_WLM_WL_030  |
        # Blocked L1
      | Money Transfer | S_WLM_WL_106  |
  # Released L1
      | Money Transfer | S_WLM_WL_033  |
  # QA Review
      | Money Transfer | S_WLM_WL_108  |
  # Closed - Massive closure
      | Money Transfer | S_WLM_WL_089  |

    @ds_ip2p
    Examples: IP2P statuses
      | datasource | status  |
  # Match Excluded
      | IP2P       | S_WLM_WL_109  |
  # Released (ME)
      | IP2P       | S_WLM_WL_110  |
  # Assigned
      | IP2P       | S_WLM_WL_005  |
  # Pending RFI
     #  | IP2P | S_WLM_WL_030  |
        # Blocked L1
      | IP2P       | S_WLM_WL_106  |
  # Released L1
      | IP2P       | S_WLM_WL_033  |
  # QA Review
      | IP2P       | S_WLM_WL_108  |
  # Closed - Massive closure
      | IP2P       | S_WLM_WL_089  |


    @ds_western_union
    Examples: Western Union statuses
      | datasource    | status        |
  # Match Excluded
      | Western Union | S_WLM_WL_109  |
  # Released (ME)
      | Western Union | S_WLM_WL_110  |
  # Assigned
      | Western Union | S_WLM_WL_005  |
  # Pending RFI
    #   | Western Union | S_WLM_WL_030  |
        # Blocked L1
      | Western Union | S_WLM_WL_106  |
  # Released L1
      | Western Union | S_WLM_WL_033  |
  # QA Review
      | Western Union | S_WLM_WL_108  |
  # Closed - Massive closure
      | Western Union | S_WLM_WL_089  |


    @ds_transaction_filtering_pelikan
    Examples: Transaction Filtering Pelikan statuses
      | datasource            | status       |
      #Match Excluded
      | Transaction Filtering | S_WLM_WL_109 |
      #Released (ME)
      | Transaction Filtering | S_WLM_WL_110 |
      #Assigned
      | Transaction Filtering | S_WLM_WL_005 |
      #Released L1
      | Transaction Filtering | S_WLM_WL_033 |
      #Released L1 (M)
      | Transaction Filtering | S_WLM_WL_061 |
      #QA Review (WLM TF)
      | Transaction Filtering | S_WLM_WL_081 |
      #QA Review (WLM TF) (M)
      | Transaction Filtering | S_WLM_WL_073 |
      #QA Review (WLM TF) (L2)
      | Transaction Filtering | S_WLM_WL_099 |
      #Blocked L1 (M)
      | Transaction Filtering | S_WLM_WL_063 |
      #To Be Escalated To L2
      | Transaction Filtering | S_WLM_WL_041 |
      #Under Investigation L2
      | Transaction Filtering | S_WLM_WL_043 |
      #Block Proposed L2 (M)
      | Transaction Filtering | S_WLM_WL_091 |
      #Block Investigation L2
      | Transaction Filtering | S_WLM_WL_120 |
      #Blocked L2
      | Transaction Filtering | S_WLM_WL_055 |
      #Released L2
      | Transaction Filtering | S_WLM_WL_044 |
      #Release Proposed L2 (M)
      | Transaction Filtering | S_WLM_WL_079 |
      #Closed - Massive closure
      | Transaction Filtering | S_WLM_WL_089 |
      #Blocked and Rejected L1 (M)
      | Transaction Filtering | S_WLM_WL_072 |
      #Blocked and Rejected L2
      | Transaction Filtering | S_WLM_WL_121 |
      #Blocked and Freezed L2
      | Transaction Filtering | S_WLM_WL_122 |
      #Linked
   #   | Transaction Filtering | S_WLM_WL_016 |
      #Linked - Released L2
      #| Transaction Filtering | S_WLM_WL_036 |
      #Linked - Blocked L2
     #  | Transaction Filtering | S_WLM_WL_037 |
    #  | Transaction Filtering | S_WLM_WL_002 | #New
#      | Transaction Filtering | S_WLM_WL_030 | #Pending RFI

