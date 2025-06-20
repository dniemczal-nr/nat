#mvn clean verify -Dcucumber.filter.tags="@54accountRelatedRisks" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@54accountRelatedRisks

Feature: Product Risk, Relationship Nature Risk, Relationship Scope Risk

  Scenario Outline: I send an OB message and verify that product risks do not contribute in RT
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    And I create an account with "_ACC_01" from template, edit it with "18:ALEXBANKCB-1000403470"
    And I create accounts file "ACCOUNTS_YYYYMMDD.txt" and save it
    And I create CAL file "CUSTOMER_ACCOUNT_LINK_YYYYMMDD.txt" and save it
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I increment endofday by one for orgUnit code: "ALEXBANKCB"
    And I read and store date from endofday file from BATCH server for orgUnit code: "ALEXBANKCB"
    And I insert file "ACCOUNTS_YYYYMMDD.txt" from "./" with correct end of day into "ALEXBANKCB" orgunit directory
    And I insert file "CUSTOMER_ACCOUNT_LINK_YYYYMMDD.txt" from "./" with correct end of day into "ALEXBANKCB" orgunit directory
    And I delete the file "ACCOUNTS_YYYYMMDD.txt" from "./"
    And I delete the file "CUSTOMER_ACCOUNT_LINK_YYYYMMDD.txt" from "./"
    And I wait here for: "240" seconds
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Products Risk" is contributing for saved customer with "<value>"
    And I assert that "Relationship Nature Risk" is contributing for saved customer with "<value>"
    And I assert that "Relationship Scope Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit    | expected      | value | Type |
      | ALEXBANKCB | KAFKA-REQUEST | 0     | P    |
      | ALEXBANKCB | KAFKA-REQUEST | 0     | C    |
