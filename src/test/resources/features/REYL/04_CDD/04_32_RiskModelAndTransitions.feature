#mvn clean verify -Dcucumber.filter.tags=@REYL_CDD -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@REYL_CDD
@ISPREYLGEP-32
@ignore 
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
Feature: REYL Risk Model Configuration and Risk Level Transitions (DEL05 5.1 - 5.2)
  Tests cover:
  - Risk level assignment via incorporation_country_code + country_of_origin (T1..T4)
  - Alert generation/update based on the risk level transition


  ###########################################################################
  # SCENARIO 1 - ASSIGNMENT
  ###########################################################################

  Scenario: Individual risk level is assigned properly
    When I verify the customers have expected risk level and score
      | customerId                    | expectedRiskLevel | expectedRiskScore |
      | 99173F9F627C7EC26FCC53854D    | Low               | 1499              |
      | 70C0738E2D315AC4AD491AC580    | Low               | 1499              |
      | FEBDAC080DC5563E3666C7CAF6    | Medium-Low        | 4999              |
      | BDB423A6512161A5B313092364    | Medium-Low        | 4999              |
      | AC58A1D8AD1476124F673FDD9A    | Medium-High       | 54999             |
      | AE6913DEF8D7001E1E6B4F47F0    | Medium-High       | 54999             |
      | 71751165A377FC95E1782A8A02    | High              | 55000             |


  ###########################################################################
  # SCENARIO 2 - FULL TRANSITION MATRIX
  ###########################################################################

  Scenario: I verify that risk levels are reassigned after customer update and rescore (full matrix)
    Given I increment endofday by one for default orgunit
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I save the current timestamp from the database
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/CDD/04-32/reassignment/CUSTOMERS_YYYYMMDD_PRE.txt  |
      | ./testFiles/CDD/04-32/reassignment/CUSTOMERS_YYYYMMDD_POST.txt |
    And I wait for the acquisition to finish
    And I wait for the scoring to finish

    Then I verify the customers have expected risk levels
      | customerId                    | expectedRiskLevel |
      | 99173F9F627C7EC26FCC53854D    | Low               |
      | 453EDDD653F112732FAE3C8B4F    | Medium-Low        |
      | 7DF89A485595C8BF0B585FB9B4    | Medium-High       |
      | 07EDACC0335E60E124D2441783    | High              |
      | 275ADC2421A6CEB2647F97F886    | Low               |
      | FEBDAC080DC5563E3666C7CAF6    | Medium-Low        |
      | CEF2D0A489D17594C1E9F0382F    | Medium-High       |
      | 443F139C79773C200270A3EDDE    | High              |
      | B3F8C38991609620F22696078D    | Low               |
      | CAC3F3BAE3EAFF07CEE4E08606    | Medium-Low        |
      | AC58A1D8AD1476124F673FDD9A    | Medium-High       |
      | 17731592E6A40E850047AB93AB    | High              |
      | 84E29ABCF0CCCE6C1E85EFCFB7    | Low               |
      | 20DFFB73A030D1097DF09601BA    | Medium-Low        |
      | 1B20F8F1E3CBFD957C6B0E9105    | Medium-High       |
      | 71751165A377FC95E1782A8A02    | High              |
      | 70C0738E2D315AC4AD491AC580    | Low               |
      | 10C3B02517696A6527232192AC    | Medium-Low        |
      | 9C50570B8CDA66C98EDE7089D9    | Medium-High       |
      | 6C6DB76BBE2EA744329112D5B2    | High              |
      | B7B83712DDDF0FB6DE5AF85AE6    | Low               |
      | BDB423A6512161A5B313092364    | Medium-Low        |
      | 029FB839B7594A77477D1C9048    | Medium-High       |
      | A44A8C11528C85CAC8CEEE8079    | High              |
      | CC284A677CDFC242B1E2090084    | Low               |
      | 9903F409929BD2A478937E5BB6    | Medium-Low        |
      | AE6913DEF8D7001E1E6B4F47F0    | Medium-High       |
      | 46177E02D8E990A675396A8196    | High              |
      | 47D87747693949AE2F10502EAC    | Low               |
      | 9FCF1EB0AE9750DE26BE748A76    | Medium-Low        |
      | 89CA1A491901A3C619FFB7D644    | Medium-High       |
      | 05A274CE0E612ADDC16208E944    | High              |