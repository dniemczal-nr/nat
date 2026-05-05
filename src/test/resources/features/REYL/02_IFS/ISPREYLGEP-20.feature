#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-12 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# [Base Platform] Create org units, https://netreveal.atlassian.net/browse/ISPREYLGEP-12
@ISPREYLGEP-20
@REYL_IFS


Feature: Customers meeting details validation

  Scenario Outline: Verify meeting details for customer
    Given Customer with CUSTOMER_SOURCE_UNIQUE_ID "<customer_id>" exists in CUSTOMERS table
    Then "<column>" in CUSTOMERS table contains value "<value>"

    Examples:
      | customer_id     | column         | value    |
      | TC287_CUSTOMER  | MET_ON         | 20240501 |
      | TC287_CUSTOMER  | MEETING_PLACE | Geneva   |
