#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-20 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# [Base Platform] Create org units, https://netreveal.atlassian.net/browse/ISPREYLGEP-20
@ISPREYLGEP-20
@REYL_IFS


Feature: Customers meeting details validation

  Scenario Outline: Verify meeting details for customer
    Given The "<customer_id>" is present in Customers table
    Then I assert that "<customer_id>" has value "<value>" in column "<column>"

    Examples:
      | customer_id                      | column       | value |
      | 12798E0169E549AEB42B120A6035AB54 | ORGUNIT_CODE | 11    |
