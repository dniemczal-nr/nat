#mvn clean verify -Dcucumber.filter.tags=@REYL_CDD -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@REYL_CDD
@ISPREYLGEP-32

Feature: REYL Risk Model Configuration and Risk Level Transitions (DEL05 5.1 - 5.2)
  Tests cover:
  - Risk level assignment via incorporation_country_code + country_of_origin (T1..T4)
  - Alert generation/update based on the risk level transition


  ###########################################################################
  # SCENARIO 1 - ASSIGNMENT
  ###########################################################################

  @TC-013
  Scenario: Individual risk level is assigned properly
    When I verify the customers have expected risk level and score
      | customerId         | expectedRiskLevel | expectedRiskScore |
      | CT_T014_T1_T1      | Low               | 1499              |
      | CT_T014_T2_T2      | Medium-Low        | 4999              |
      | CT_T014_T3_T3      | Medium-High       | 54999             |
      | CT_T014_T4_T4      | High              | 55000             |


  ###########################################################################
  # SCENARIO 2 - FULL TRANSITION MATRIX
  ###########################################################################

  @TC-014
  Scenario: I verify that risk levels are reassigned after customer update and rescore (full matrix)
    Given I increment endofday by one for default orgunit
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I save the current timestamp from the database
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/IFS/CDD/04-32/update/CUSTOMERS_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    And I wait for the scoring to finish

    Then I verify the customers have expected risk levels
      | customerId       | expectedRiskLevel |
      | CT_T014_T1_T1    | Low               |
      | CT_T014_T1_T2    | Medium-Low        |
      | CT_T014_T1_T3    | Medium-High       |
      | CT_T014_T1_T4    | High              |
      | CT_T014_T2_T1    | Low               |
      | CT_T014_T2_T2    | Medium-Low        |
      | CT_T014_T2_T3    | Medium-High       |
      | CT_T014_T2_T4    | High              |
      | CT_T014_T3_T1    | Low               |
      | CT_T014_T3_T2    | Medium-Low        |
      | CT_T014_T3_T3    | Medium-High       |
      | CT_T014_T3_T4    | High              |
      | CT_T014_T4_T1    | Low               |
      | CT_T014_T4_T2    | Medium-Low        |
      | CT_T014_T4_T3    | Medium-High       |
      | CT_T014_T4_T4    | High              |
