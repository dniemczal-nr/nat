#mvn clean verify -Dcucumber.filter.tags=@T3_01_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_FR_IMI_CIB_01_background
@ISPT3_branch_FR_IMI_CIB_01_background_01_06

Feature: 01 Background - 06 - Change Transaction Filtering Alert Statuses

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I update the alerts statuses for workflow tests
    When I update workflow statuses to "<status>" for customers of "<orgunit>" orgunit

    Examples:
      | status       | orgunit    |
