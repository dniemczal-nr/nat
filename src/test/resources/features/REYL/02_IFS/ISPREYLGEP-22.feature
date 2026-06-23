#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-22 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# [PC] ACCOUNT_STATUS feed, https://netreveal.atlassian.net/browse/ISPREYLGEP-22
@ISPREYLGEP-22
@REYL_IFS


Feature: ACCOUNT_STATUS table verification

  Background:
    Given I open NetReveal Environment

  @TC-040
  Scenario Outline: Verify ACCOUNT_STATUS values are correctly populated in ACCOUNT_STATUS_CODE
    Given I assert that record with "<account_status_code>" in column "ACCOUNT_STATUS_CODE" has value "<value>" in column "ACCOUNT_STATUS_CODE" in "ACCOUNT_STATUS" table
    Examples:
      | account_status_code | value      |
      | TC01_               | TC01_AS112 |
      | TC02_               | TC02_AS111 |
      | AAAAAAAAAA          | AAAAAAAAAA |

  @TC-041
  Scenario Outline: Verify ACCOUNT_STATUS values are correctly populated in ACCOUNT_STATUS_DESC
    Given I assert that record with "<account_status_code>" in column "ACCOUNT_STATUS_CODE" has value "<value>" in column "ACCOUNT_STATUS_DESC" in "ACCOUNT_STATUS" table
    Examples:
      | account_status_code | value                          |
      | TC07_               | Active account                 |
      | TC08_               | DDDDDDDDDDDDDDDDDDDDDDDDDDDDDD |
      | TC09_               | 0                              |


  @TC-042
  Scenario Outline: Verify that the ACCOUNT_STATUS table does not contain any unwanted records
    Given The "<value>" is not present in "ACCOUNT_STATUS_CODE" column in "ACCOUNT_STATUS" table
    Examples:
      | value |
      | TC04_ |
      | TC05_ |
      | TC06_ |
      | TC10_ |
