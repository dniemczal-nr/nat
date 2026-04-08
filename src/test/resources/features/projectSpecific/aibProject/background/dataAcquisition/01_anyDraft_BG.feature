#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@anytest

Feature: Any test draft

  Scenario Outline: Any test draft
#    When I replace "" with "|" in file "CUSTOMERS_11111111.txt" from local "CUSTOMERS" test files directory
    And I match EntityType TRANSACTION default test file with headers from its filespec

    Examples:
      | user  |
      | admin |