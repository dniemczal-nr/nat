#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@NetReveal
@NetRevealSanity
@ManualTest

Feature: Check if initial CAT files Batch Acquisition is done and if WLM alerts from it exist in DB

  Scenario Outline: Test
    And I store current datetime in file "lastCustomersPutDate.txt" in "CUSTOMERS" test files directory
    And I store current datetime in file "lastAccountsPutDate.txt" in "ACCOUNTS" test files directory
    And I store current datetime in file "lastCustomerAccountLinksPutDate.txt" in "CUSTOMER_ACCOUNT_LINKS" test files directory
    And I store current datetime in file "lastTransactionPutDate.txt" in "TRANSACTIONS" test files directory
    And I put file "lastCustomersPutDate.txt" from "CUSTOMERS" local test files to SVN "Batch Acquisition" folder replacing it if exists
    And I put file "lastAccountsPutDate.txt" from "ACCOUNTS" local test files to SVN "Batch Acquisition" folder replacing it if exists
    And I put file "lastCustomerAccountLinksPutDate.txt" from "CUSTOMER_ACCOUNT_LINKS" local test files to SVN "Batch Acquisition" folder replacing it if exists
    And I put file "lastTransactionPutDate.txt" from "TRANSACTIONS" local test files to SVN "Batch Acquisition" folder replacing it if exists
    When I get and store the date of the last QA build from the DB
    And I get file "lastCustomersPutDate.txt" from SVN "Batch Acquisition" folder and put it locally in "CUSTOMERS" test files
    And I get file "lastAccountsPutDate.txt" from SVN "Batch Acquisition" folder and put it locally in "ACCOUNTS" test files
    And I get file "lastTransactionPutDate.txt" from SVN "Batch Acquisition" folder and put it locally in "TRANSACTIONS" test files
    And I get file "lastCustomerAccountLinksPutDate.txt" from SVN "Batch Acquisition" folder and put it locally in "CUSTOMER_ACCOUNT_LINKS" test files
    And I check if the initial CUSTOMER Batch Acquisition with date saved in "lastCustomersPutDate.txt" has already been done after the last QA build
    And I check if the initial ACCOUNT Batch Acquisition with date saved in "lastAccountsPutDate.txt" has already been done after the last QA build
    And I check if the initial TRANSACTION Batch Acquisition with date saved in "lastTransactionPutDate.txt" has already been done after the last QA build
    And I check if the initial CUSTOMER_ACCOUNT_LINK Batch Acquisition with date saved in "lastCustomerAccountLinksPutDate.txt" has already been done after the last QA build
    And I get file "CUSTOMERS_11111111.txt" from SVN "Batch Acquisition" folder, put it locally in "CUSTOMERS" test files and store its name
    And I replace "" with "|" in file "CUSTOMERS_11111111.txt" from local "CUSTOMERS" test files directory
    And I get from DB and store "full" WLM alerts generated from remembered CUSTOMERS file after date from "lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory - if initial Batch Acquisition is done
    And I get from DB and store "full" WLM alerts generated from remembered CUSTOMERS file after date from "lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory - if initial Batch Acquisition is done


    Examples:
      | user  |
      | admin |