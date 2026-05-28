#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-23 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# [PC] CUSTOMER_STATUS feed, https://netreveal.atlassian.net/browse/ISPREYLGEP-23
@ISPREYLGEP-23
@REYL_IFS


Feature: CUSTOMER_STATUS table verification

  Background:
    Given I open NetReveal Environment

  @TC-043
  Scenario Outline: Verify CUSTOMER_STATUS_CODE values are correctly populated in CUSTOMER_STATUS table
    Given I assert that record with "<customer_status_code>" in column "CUSTOMER_STATUS_CODE" has value "<value>" in column "CUSTOMER_STATUS_CODE" in "CUSTOMER_STATUS" table
    Examples:
      | customer_status_code | value      |
      | TC01_                | TC01_SCODE |
      | TC02_                | TC02_SCODE |
      | CCCCCCCCCC           | CCCCCCCCCC |

  @TC-044
  Scenario Outline: Verify CUSTOMER_STATUS_DESC values are correctly populated in CUSTOMER_STATUS table
    Given I assert that record with "<customer_status_code>" in column "CUSTOMER_STATUS_CODE" has value "<value>" in column "CUSTOMER_STATUS_DESC" in "CUSTOMER_STATUS" table
    Examples:
      | customer_status_code | value                          |
      | TC07_                | Individual                     |
      | TC08_                | DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD |
      | TC09_                | 0                              |


  @TC-045
  Scenario Outline: Verify that the CUSTOMER_STATUS table does not contain any unwanted records
    Given The "<value>" is not present in "CUSTOMER_STATUS_CODE" column in "CUSTOMER_STATUS" table
    Examples:
      | value |
      | TC04_ |
      | TC05_ |
      | TC06_ |
      | TC09_ |
      | TC10_ |
