@all
@wlm
@P1
@ignore
@LOT3
@WLMListConfiguration
Feature: [WLM][P1][DNBPLATMIG-1047] Configuration - Check list configuration

#  @DNBPLATMIG-1047
#  Scenario: Check List to List Groups Assignments
#    Given I check list indexes

  @DNBPLATMIG-1047
  Scenario: Check List to List Groups Assignments
    Given I compare "conf_template_list_group.csv" file configuration with "SELECT_LIST_GROUP_ASSIGNMENT" SQL query results

  @DNBPLATMIG-1047
  Scenario: Check CUST Check Configuration
    Given I compare "conf_template_cust_check.csv" file configuration with "SELECT_CHECK_CUST_CONF" SQL query results

#  @DNBPLATMIG-1047
#  Scenario: Check DS_CDD Check Configuration
#    Given I compare "conf_template_ds_cdd_check.csv" file configuration with "SELECT_CHECK_DS_CDD_CONF" SQL query results

