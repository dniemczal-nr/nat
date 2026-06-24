@REYL_IFS_INIT
@REYL_SMOKE
  # for now in smoke test set, but to be removed later on
Feature: Insert env data needed for later processing

  Background:
    Given I open NetReveal Environment

  Scenario: I put all of the batch files needed for processing into the acquisition directory
    Given I increment endofday by one for default orgunit
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/IFS/init/ACCOUNT_STATUS_YYYYMMDD.txt          |
      | ./testFiles/IFS/init/BRANCH_YYYYMMDD.txt                  |
      | ./testFiles/IFS/init/BUSINESS_CLASSIFICATION_YYYYMMDD.txt |
      | ./testFiles/IFS/init/COUNTRY_YYYYMMDD.txt                 |
      | ./testFiles/IFS/init/CURRENCY_YYYYMMDD.txt                |
      | ./testFiles/IFS/init/CUSTOMER_CATEGORY_YYYYMMDD.txt       |
      | ./testFiles/IFS/init/CUSTOMER_STATUS_YYYYMMDD.txt         |
      | ./testFiles/IFS/init/CUSTOMER_TYPE_YYYYMMDD.txt           |
      | ./testFiles/IFS/init/PRODUCT_SOURCE_TYPE_YYYYMMDD.txt     |
      | ./testFiles/IFS/init/PRODUCT_YYYYMMDD.txt                 |

  Scenario: I import QA users
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I copy file "./testFiles/config/base-qa-users.xml" into remote directory "/opt/netreveal_batch/configuration/Base-BP"
    And I copy file "./testFiles/config/import_REYL_QA_users.lst" into remote directory "/opt/netreveal_batch/conf/importexport"
    When I open connection with the "BATCH" and send the "touch /opt/netreveal_batch/conf/importexport/import_REYL_QA_users.lst.flag"
