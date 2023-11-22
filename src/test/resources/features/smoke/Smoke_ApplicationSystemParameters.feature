#@all
#@common
#@P2
#@ApplicationSystemParameters
#Feature: [BACKEND][P2] - Check application and system parameters
#
#  @DNBPLATMIG-1086
#  Scenario: Check system parameters for WLM Subject Batch and SL Alert Saver
#    Then I compare "WLM_SubjectBatchSL_AlertSaver_param.csv" file configuration with "SELECT_WLM_SubjectBatchSL_AlertSaver_param" SQL query results
