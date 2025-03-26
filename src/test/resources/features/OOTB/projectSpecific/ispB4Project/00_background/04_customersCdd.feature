#mvn clean verify -Dcucumber.filter.tags="@IspCddCustomers" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspBackground
@IspCddCustomers
@Background04

Feature: 04 Processing customers data for CDD testing

  Scenario Outline: I put all of the batch files needed for processing into the acquisition directory
    Given I increment endofday by one for orgUnit code: "<orgunit>"
    And I open NetReveal Environment
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for orgUnit code: "<orgunit>"
    And I insert file "<filename>" from "<filepath>" with correct end of day into "<orgunit>" orgunit directory

    Examples:
      | filename               | filepath                   | orgunit |
      | CUSTOMERS_YYYYMMDD.txt | ./testFiles/isp/cdd/00038/ | 00038   |
      | CUSTOMERS_YYYYMMDD.txt | ./testFiles/isp/cdd/80031/ | 80031   |
      | CUSTOMERS_YYYYMMDD.txt | ./testFiles/isp/cdd/80007/ | 80007   |
      | CUSTOMERS_YYYYMMDD.txt | ./testFiles/isp/cdd/80026/ | 80026   |

#  template for dynamic data preparation
#Feature: 04 Processing customers data for CDD testing (dynamic
#
#  Scenario: I prapare CUSTOMERS batch file and process into acquistion directory for 80026
#    When I create a customer with "C01P01_" from template, for "80026", edit it with "0:20220531000000" and put it into the file
#    When I create an account with "_ACC_01" from template, edit it with "18:80026-1000403470"
#    When I create a customer with "C01P02_" from template, for "80026", edit it with "0:20220531000000" and put it into the file
#    When I create an account with "_ACC_01" from template, edit it with "18:80026-1000403470"
#    When I create a customer with "C01N01_" from template, for "80026", edit it with "0:20220531000000" and put it into the file
#    When I create an account with "_ACC_01" from template, edit it with "18:80026-1000403470"
#    When I create a customer with "C01N02_" from template, for "80026", edit it with "0:20220531000000" and put it into the file
#    When I create an account with "_ACC_01" from template, edit it with "18:80026-1000403470"
#    When I create a customer with "C02N01_" from template, for "80026", edit it with "0:20220531000000" and put it into the file
#    When I create an account with "_ACC_01" from template, edit it with "18:80026-1000403470"
#    When I create a customer with "C02N02_" from template, for "80026", edit it with "0:20220531000000" and put it into the file
#    When I create an account with "_ACC_01" from template, edit it with "18:80026-1000403470"
#    When I create a customer with "C02N02_" from template, for "80026", edit it with "0:20220531000000" and put it into the file
#    When I create an account with "_ACC_01" from template, edit it with "18:80026-1000403470"
#    When I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
#    When I create accounts file "ACCOUNTS_YYYYMMDD.txt" and save it
#    When I create CAL file "CUSTOMER_ACCOUNT_LINK_YYYYMMDD.txt" and save it
#    And I open NetReveal Environment
#    And I set connection with BATCH server
#    And I set SFTP Channel connection with BATCH server
#    Given I increment endofday by one for orgUnit code: "80026"
#    When I read and store date from endofday file from BATCH server for orgUnit code: "80026"
#    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into "80026" orgunit directory
#    Given I increment endofday by one for orgUnit code: "80026"
#    And I insert file "ACCOUNTS_YYYYMMDD.txt" from "./" with correct end of day into "80026" orgunit directory
#    Given I increment endofday by one for orgUnit code: "80026"
#    And I insert file "CUSTOMER_ACCOUNT_LINK_YYYYMMDD.txt" from "./" with correct end of day into "80026" orgunit directory
#    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
#    And I delete the file "ACCOUNTS_YYYYMMDD.txt" from "./"
#    And I delete the file "CUSTOMER_ACCOUNT_LINK_YYYYMMDD.txt" from "./"
#

