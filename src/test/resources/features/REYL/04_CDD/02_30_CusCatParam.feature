#mvn clean verify -Dcucumber.filter.tags=@REYL_CDD -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_CDD

@ISPREYLGEP-30
Feature: 01 Customer and mandate scoping for cdd scoring

  Background:
    Given I open NetReveal Environment
    And CDD risk-factor scenarios are ready for testing

  @TC-009
  Scenario: I verify customer inserted without category is assigned retail
    When I verify that the customer "C02_30_NOCAT" has category "RETAIL"

  @TC-010
  @TC-011
  Scenario Outline: Scoring respects customer category and status - positive "<category>", "<status>" case
    When I verify that the customer "<customerId>" has category "<category>"
    And I verify that the customer "<customerId>" has status "<status>"
    And I verify that customer "<customerId>" is scored with "<expectedContribution>"
    And I verify that customer "<customerId>" has risk factor "<riskFactorName>" contribution of "<expectedContribution>"

    Examples: # if empty then defaults to RETAIL on acquisition
      | category        | status   | customerId      | riskFactorName | expectedContribution |
      | PROSPECT        | ACTIVE   | C02_30_P_ACT    | Bad News Risk  | 0                    |
      | RETAIL          | ACTIVE   | C02_30_R_ACT    | Bad News Risk  | 0                    |
      | CONNECTED_PARTY | ACTIVE   | C02_30_CP_ACT   | Bad News Risk  | 1000                 |
      | PROSPECT        | INACTIVE | C02_30_P_INACT  | Bad News Risk  | 0                    |
      | RETAIL          | INACTIVE | C02_30_R_INACT  | Bad News Risk  | 0                    |
      | CONNECTED_PARTY | INACTIVE | C02_30_CP_INACT | Bad News Risk  | 1000                 |
      | CONNECTED_PARTY | REJECTED | C02_30_CP_REJ   | Bad News Risk  | 0                    |
      | CONNECTED_PARTY | CLOSED   | C02_30_CP_CLS   | Bad News Risk  | 0                    |
      | PROSPECT        | CLOSED   | C02_30_P_CLS    | Bad News Risk  | 0                    |
      | RETAIL          | CLOSED   | C02_30_R_CLS    | Bad News Risk  | 0                    |
      | RESPONDENT      | REJECTED | C02_30_RESP_REJ | Bad News Risk  | 0                    |
      | RESPONDENT      | CLOSED   | C02_30_RESP_CLS | Bad News Risk  | 0                    |
      | SUBCUSTOMER     | REJECTED | C02_30_SUBC_REJ | Bad News Risk  | 0                    |
      | SUBCUSTOMER     | CLOSED   | C02_30_SUBC_CLS | Bad News Risk  | 0                    |
      | CONDUCTOR       | REJECTED | C02_30_COND_REJ | Bad News Risk  | 0                    |
      | CONDUCTOR       | CLOSED   | C02_30_COND_CLS | Bad News Risk  | 0                    |


  @TC-012
  Scenario: Application parameters unit test
    When I verify that application that the following parameter is set as expected
      | name                                           | value_string    | deleted |
      | CDD_CustomerCategoryCodeForPeriodicRescore     | RETAIL          | Y       |
      | CDD_CustomerCategoryCodeForPeriodicRescore     | CONNECTED_PARTY | N       |
      | CDD_Inactive_Customer_Status_Code              | INACTIVE        | Y       |
      | CDD_Inactive_Customer_Status_Code              | CLOSED          | N       |
      | CDD_Inactive_Customer_Status_Code              | REJECTED        | N       |
      | CDD_CustomerCategoryCodeForAggScoreAndAlerting | RETAIL          | N       |
      | CDD_CustomerCategoryCodeForAggScoreAndAlerting | PROSPECT        | N       |
      | EIM_CustomerCategoryCodeForRescore             | PROSPECT        | N       |
      | EIM_CustomerCategoryCodeForRescore             | RETAIL          | N       |
      | EIM_CustomerCategoryCodeForRescore             | CONNECTED_PARTY | N       |