#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-25 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# [PC] CUSTOMER_TYPE feed, https://netreveal.atlassian.net/browse/ISPREYLGEP-25
@ISPREYLGEP-25
@REYL_IFS


Feature: CUSTOMER_TYPE table verification

  Background:
    Given I open NetReveal Environment

  @TC-048
  Scenario Outline: Verify CUSTOMER_TYPE_CODE values are correctly populated in CUSTOMER_TYPE table
    Given I assert that record with "<customer_type_code>" in column "CUSTOMER_TYPE_CODE" has value "<value>" in column "CUSTOMER_TYPE_CODE" in "CUSTOMER_TYPE" table
    Examples:
      | customer_type_code   | value                |
      | TC01_                | TC01_CTYPE           |
      | TC02_                | TC02_P               |
      | TC03_                | TC03_C               |
      | TC04_                | TC04_M               |
      | TTTTTTTTTTTTTTTTTTTT | TTTTTTTTTTTTTTTTTTTT |

  @TC-049
  Scenario Outline: Verify CUSTOMER_TYPE_DESC values are correctly populated in CUSTOMER_TYPE table
    Given I assert that record with "<customer_type_code>" in column "CUSTOMER_TYPE_CODE" has value "<value>" in column "CUSTOMER_TYPE_DESC" in "CUSTOMER_TYPE" table
    Examples:
      | customer_type_code | value                                              |
      | TC09_              | Personal                                           |
      | TC10_              | Corporate                                          |
      | TC11_              | Mandate                                            |
      | TC12_              | DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD |


  @TC-050
  Scenario Outline: Verify that the CUSTOMER_TYPE table does not contain any unwanted records
    Given The "<value>" is not present in "CUSTOMER_TYPE_CODE" column in "CUSTOMER_TYPE" table
    Examples:
      | value |
      | TC07_ |
      | TC08_ |
      | TC13_ |
      | TC14_ |
