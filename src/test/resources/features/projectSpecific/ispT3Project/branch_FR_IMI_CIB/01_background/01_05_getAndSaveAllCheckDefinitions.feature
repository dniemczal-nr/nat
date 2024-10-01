#mvn clean verify -Dcucumber.filter.tags=@T3_01_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_FR_IMI_CIB_01_background
@ISPT3_branch_FR_IMI_CIB_01_background_05_getAllCheckDefinitions


Feature: 01 Background - 05 - Get and save all Check Definitions for testing purposes

  Scenario Outline: Get and save all "<checkType>" Check Definitions for testing purposes
    When I get and store all "<checkType>" WLM Alert Check Definition Ids from DB
    And I get and store in "Delta Detection" local folder with name "deltaDetectionCheckListConditions.txt" all "delta" WLM Alert Check Conditions Ids from DB

    Examples:
      | checkType |
      | delta     |