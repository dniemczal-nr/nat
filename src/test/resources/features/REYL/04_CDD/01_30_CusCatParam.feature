#mvn clean verify -Dcucumber.filter.tags=@REYL_CDD -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_CDD

@ISPREYLGEP-30
Feature: 01 Customer and mandate scoping for cdd scoring

  Background:
    Given I open NetReveal Environment


  Scenario Outline: Scoring respects customer category and status - positive "<category>", "<status>" case
    When I verify that customers with category "<category>", status "<status>" are scored

    Examples:
      | category        | status   |
      | PROSPECT        | ACTIVE   |
      | RETAIL          | ACTIVE   |
      | CONNECTED_PARTY | ACTIVE   |
      |                 | ACTIVE   |
      | PROSPECT        | INACTIVE |
      | RETAIL          | INACTIVE |
      | CONNECTED_PARTY | INACTIVE |
      |                 | INACTIVE |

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
      |                 | REJECTED |
      | PROSPECT        | CLOSED   |
      | RETAIL          | CLOSED   |
      | CONNECTED_PARTY | CLOSED   |
      |                 | CLOSED   |
      | RESPONDENT      | REJECTED |
      | SUBCUSTOMER     | REJECTED |
      | CONDUCTOR       | REJECTED |
      | RESPONDENT      | CLOSED   |
      | SUBCUSTOMER     | CLOSED   |
      | CONDUCTOR       | CLOSED   |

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
