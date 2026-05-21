#mvn clean verify -Dcucumber.filter.tags=@REYL_CDD -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_CDD

@ISPREYLGEP-30
Feature: 01 Customer and mandate scoping for cdd scoring

  Background:
    Given I open NetReveal Environment

  @TC-009
  Scenario: I verify customer inserted without category is assigned retail
    When I verify that the customer "2R26LMQOWUB1RWGIV2B78GJ6KB" has category "RETAIL"

  @TC-010
  Scenario Outline: Scoring respects customer category and status - positive "<category>", "<status>" case
    When I verify that customers with category "<category>", status "<status>" are scored

    Examples: # if empty then defaults to RETAIL on acquisition
      | category        | status   |
      | PROSPECT        | ACTIVE   |
      | RETAIL          | ACTIVE   |
      | CONNECTED_PARTY | ACTIVE   |
      | PROSPECT        | INACTIVE |
      | RETAIL          | INACTIVE |
      | CONNECTED_PARTY | INACTIVE |

  @TC-011
  Scenario Outline: Scoring respects customer category and status - negative "<category>", "<status>" case
    When I verify that customers with category "<category>", status "<status>" are not scored

    Examples:
      | category        | status   |
      | RESPONDENT      | ACTIVE   |
      | SUBCUSTOMER     | ACTIVE   |
      | CONDUCTOR       | ACTIVE   |
      | RESPONDENT      | INACTIVE |
      | SUBCUSTOMER     | INACTIVE |
      | CONDUCTOR       | INACTIVE |
      | PROSPECT        | REJECTED |
      | RETAIL          | REJECTED |
      | CONNECTED_PARTY | REJECTED |
      | PROSPECT        | CLOSED   |
      | RETAIL          | CLOSED   |
      | CONNECTED_PARTY | CLOSED   |
      | RESPONDENT      | REJECTED |
      | SUBCUSTOMER     | REJECTED |
      | CONDUCTOR       | REJECTED |
      | RESPONDENT      | CLOSED   |
      | SUBCUSTOMER     | CLOSED   |
      | CONDUCTOR       | CLOSED   |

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
