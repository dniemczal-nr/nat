#mvn clean verify -Dcucumber.filter.tags="@000_Aml_LoadingData" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Detection_Aml
@000_Aml_LoadingData

Feature: Loading test data for AML detection

  # Remark for creating of test data: customers id have to consist of number of scenario and number of testing variant
  # i.e. SS001_P1, DS01a_N2 etc.

  # TODO: Fails on putting CUSTOMERS on batch due to java.lang.RuntimeException: No such file

  @test2
  Scenario Outline: Loading AML test data
    # Prerequirements
    When I rename all files in "<directory>" local batch directory by removing incremented endofday
    And I check if there are no undeleted calendar signals to proceed batch processing
    And I am changing ids in batch files for incrementing one in directory "<directory>"
    # Test
    And I check & store CURRENTDAY date in NetReveal DB
    And I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server
    And I increment the latest endofday from Acquisition Progress page by one
    And I change timestamp in "CUSTOMERS" file in "<directory>" local batch directory for endofday plus one
    And I change timestamp in "TRANSACTIONS" file in "<directory>" local batch directory for endofday plus one
    And I rename all files in "<directory>" local batch directory by adding incremented endofday
#    And I put test file "CUSTOMERS" from directory "<directory>" into a waiting folder
#    And I put test file "ACCOUNTS" from directory "<directory>" into a waiting folder
#    And I put test file "CUSTOMER_ACCOUNT_LINK" from directory "<directory>" into a waiting folder
#    And I put test file "TRANSACTIONS" from directory "<directory>" into a waiting folder
#    And I put new date in endofday file on BATCH server

    Examples:
      | directory     |
      | detection/aml |
