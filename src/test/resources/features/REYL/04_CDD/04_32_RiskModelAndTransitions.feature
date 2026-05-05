#mvn clean verify -Dcucumber.filter.tags=@REYL_CDD -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@REYL_CDD
@ISPREYLGEP-32
@ignore 
  # TODO: PREPARE CUSTOMERS
  # TODO: PREPARE INFOLISTS
  # TODO: UPDATE ON FLAG IMPLEMENTATION (05-05 Teams chat with M.R.)
Feature: REYL Risk Model Configuration and Risk Level Transitions (DEL05 5.1 - 5.2)
  Tests cover:
  - Risk score and risk level assign
  - Alert generation/update based on the risk level transition

    #### DRAFT
  Scenario: Individual risk level is assigned properly
    When I verify the customers have expected risk level and score
      | customerId          | expectedRiskLevel | expectedRiskScore |
      | CUSTOMERPLACEHOLDER | Low               | 0                 |
      | CUSTOMERPLACEHOLDER | Low               | 1499              |
      | CUSTOMERPLACEHOLDER | Low               | 1500              |
      | CUSTOMERPLACEHOLDER | Medium-Low        | 4999              |
      | CUSTOMERPLACEHOLDER | Medium-High       | 5000              |
      | CUSTOMERPLACEHOLDER | Medium-High       | 54999             |
      | CUSTOMERPLACEHOLDER | High              | 55000             |


  Scenario: I verify that risk levels are reassigned after customer update and rescore
    Given I increment endofday by one for default orgunit
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I save the current timestamp from the database
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/CDD/04-32/reassignment/CUSTOMERS_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    And I wait for the scoring to finish
    Then I verify the customers have expected risk levels
      | customerId          | expectedRiskLevel |
      | CUSTOMERPLACEHOLDER | Low               |
      | CUSTOMERPLACEHOLDER | Medium-Low        |
      | CUSTOMERPLACEHOLDER | Medium-High       |
      | CUSTOMERPLACEHOLDER | High              |
    And I verify the customers have new or updated CDD alerts as expected
      | customerId          |
      | CUSTOMERPLACEHOLDER |
    
    # This one has to be replaces with complete customer matrix. Here we verify also the transition matrix. 
