#mvn clean verify -Dcucumber.filter.tags=@REYL_CDD -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_CDD

@ISPREYLGEP-30
Feature: 01 Customer and mandate scoping for cdd scoring

  Background:
    Given I open NetReveal Environment

  @TC-009
  Scenario: I verify customer inserted without category is assigned retail
    When I verify that the customer "C02_30_NOCAT" has category "RETAIL"

  @TC-010
  Scenario Outline: Scoring respects customer category and status - positive "<category>", "<status>" case
    When I verify that customers with category "<category>", status "<status>" are scored
    And I verify that customer "<customerId>" has risk factor "<riskFactorName>" contribution of "<expectedContribution>"

    Examples: # if empty then defaults to RETAIL on acquisition
      | category        | status   | customerId      | riskFactorName | expectedContribution |
      | PROSPECT        | ACTIVE   | C02_30_P_ACT    | Bad News Risk  | 1000                 |
      | RETAIL          | ACTIVE   | C02_30_R_ACT    | Bad News Risk  | 1000                 |
      | CONNECTED_PARTY | ACTIVE   | C02_30_CP_ACT   | Bad News Risk  | 1000                 |
      | PROSPECT        | INACTIVE | C02_30_P_INA    | Bad News Risk  | 1000                 |
      | RETAIL          | INACTIVE | C02_30_R_INA    | Bad News Risk  | 1000                 |
      | CONNECTED_PARTY | INACTIVE | C02_30_CP_INA   | Bad News Risk  | 1000                 |

  @TC-011
  Scenario Outline: Customers with category "<category>" and status "<status>" are excluded from scoring
    When I verify that customer "<customerId>" is not scored
    And I verify that customer "<customerId>" has risk factor "<riskFactorName>" contribution of "<expectedContribution>" or is not present

    Examples:
      | customerId      | category         | status    | riskFactorName | expectedContribution |
      | C02_30_P_REJ    | PROSPECT         | REJECTED  | Bad News Risk  | 0                    |
      | C02_30_R_REJ    | RETAIL           | REJECTED  | Bad News Risk  | 0                    |
      | C02_30_CP_REJ   | CONNECTED_PARTY  | REJECTED  | Bad News Risk  | 0                    |
      | C02_30_P_CLS    | PROSPECT         | CLOSED    | Bad News Risk  | 0                    |
      | C02_30_R_CLS    | RETAIL           | CLOSED    | Bad News Risk  | 0                    |
      | C02_30_CP_CLS   | CONNECTED_PARTY  | CLOSED    | Bad News Risk  | 0                    |
      | C02_30_RESP_REJ | RESPONDENT       | REJECTED  | Bad News Risk  | 0                    |
      | C02_30_RESP_CLS | RESPONDENT       | CLOSED    | Bad News Risk  | 0                    |
      | C02_30_SUBC_REJ | SUBCUSTOMER      | REJECTED  | Bad News Risk  | 0                    |
      | C02_30_SUBC_CLS | SUBCUSTOMER      | CLOSED    | Bad News Risk  | 0                    |
      | C02_30_COND_REJ | CONDUCTOR        | REJECTED  | Bad News Risk  | 0                    |
      | C02_30_COND_CLS | CONDUCTOR        | CLOSED    | Bad News Risk  | 0                    |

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