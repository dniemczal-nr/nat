#mvn clean verify -Dcucumber.filter.tags="@02productRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspRtde
@IspCdd
@02productRisk

Feature: 02 Verification of the product risk scenario through batch

  Scenario Outline: Verify that the product risk scenario contributes for a given customer
    Given I create a customer with "PROD_01_" from template, for "80026", edit it with "0:20220531000000" and put it into the file
    And I create an account with "_ACC_01" from template, edit it with "18:80026-1000403470"
    And I create an account with "_ACC_02" from template, edit it with "18:80026-10001"
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    And I create accounts file "ACCOUNTS_YYYYMMDD.txt" and save it
    And I create CAL file "CUSTOMER_ACCOUNT_LINK_YYYYMMDD.txt" and save it
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I increment endofday by one for orgUnit code: "80026"
    And I read and store date from endofday file from BATCH server for orgUnit code: "80026"
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into "80026" orgunit directory
    And I insert file "ACCOUNTS_YYYYMMDD.txt" from "./" with correct end of day into "80026" orgunit directory
    And I insert file "CUSTOMER_ACCOUNT_LINK_YYYYMMDD.txt" from "./" with correct end of day into "80026" orgunit directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    And I delete the file "ACCOUNTS_YYYYMMDD.txt" from "./"
    And I delete the file "CUSTOMER_ACCOUNT_LINK_YYYYMMDD.txt" from "./"
    And I wait here for: "180" seconds
    Then The saved customer is present in Customers table
    And I wait for the saved customer to be out of the view V_CDD_CUSTOMER_INSCOPE
    And I assert that "<checkName1>" is contributing for saved customer with "<value1>" using database
    And I assert that "<checkName2>" is contributing for saved customer with "<value2>" using database
    And I assert that "<checkName3>" is contributing for saved customer with "<value3>" using database

    Examples:
      | checkName1    | value1 | checkName2              | value2 | checkName3               | value3 |
      | Products Risk | 150    | Relationship Scope Risk | 3      | Relationship Nature Risk | 5000   |

