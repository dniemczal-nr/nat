# Generated data expected from:
#   python_scripts/batch_data/GEP-69-customers.py
# Generated files used by this feature:
#   ./python_scripts/batch_data/out/CUSTOMERS_YYYYMMDD_GEP69_PRE.txt
#   ./python_scripts/batch_data/out/CUSTOMERS_YYYYMMDD_GEP69_POST.txt

@REYL_CDD
@ISPREYLGEP-69
@ignore

Feature: 09 CDD - 69 - Customer fingerprint and rescore markers

  Background:
    Given I open NetReveal Environment

  @TC-127
  Scenario: Fingerprint field changes update FP_CDD and set need rescore markers
    Given I increment endofday by one for default orgunit
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert file "./python_scripts/batch_data/out/CUSTOMERS_YYYYMMDD_GEP69_PRE.txt" as "CUSTOMERS_YYYYMMDD.txt" with correct end of day into default orgunit directory
    And I wait for the acquisition to finish
    And I remember all GEP-69 positive case fingerprint states
    And I increment endofday by one for default orgunit
    And I save the current timestamp from the database
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert file "./python_scripts/batch_data/out/CUSTOMERS_YYYYMMDD_GEP69_POST.txt" as "CUSTOMERS_YYYYMMDD.txt" with correct end of day into default orgunit directory
    And I wait for the acquisition to finish
    Then all GEP-69 positive cases have updated fingerprint, rescore flag and timestamp

  @TC-128
  Scenario: Non-fingerprint field changes do not update FP_CDD or rescore markers
    Given I increment endofday by one for default orgunit
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert file "./python_scripts/batch_data/out/CUSTOMERS_YYYYMMDD_GEP69_PRE.txt" as "CUSTOMERS_YYYYMMDD.txt" with correct end of day into default orgunit directory
    And I wait for the acquisition to finish
    And I remember all GEP-69 negative case fingerprint states
    And I increment endofday by one for default orgunit
    And I save the current timestamp from the database
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert file "./python_scripts/batch_data/out/CUSTOMERS_YYYYMMDD_GEP69_POST.txt" as "CUSTOMERS_YYYYMMDD.txt" with correct end of day into default orgunit directory
    And I wait for the acquisition to finish
    Then all GEP-69 negative cases keep fingerprint and rescore markers unchanged

