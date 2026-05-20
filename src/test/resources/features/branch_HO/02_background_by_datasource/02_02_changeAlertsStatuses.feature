#mvn clean verify -Dcucumber.filter.tags=@T3_01_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_HO_02_background_by_datasource
@ISPT3_branch_HO_02_background_by_datasource_02_02

Feature: 02 Background - 02 - Change alerts statuses for testing purposes

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I update the alerts statuses for workflow tests
    When I update workflow statuses to "<status>" for customers of "<orgunit>" orgunit

    Examples:
      | status       | orgunit    |
      # New
      #      | S_WLM_WL_002 | 0306900000 |
      | S_WLM_WL_004 | 0306900000 |
      | S_WLM_WL_005 | 0306900000 |
      # Linked
      #      | S_WLM_WL_016 | 0306900000 |
      #      | S_WLM_WL_036 | 0306900000 |
      #      | S_WLM_WL_037 | 0306900000 |
      #Pending RFI
      # | S_WLM_WL_030 | 0306900000 |
      | S_WLM_WL_031 | 0306900000 |
      | S_WLM_WL_032 | 0306900000 |
      | S_WLM_WL_033 | 0306900000 |
      | S_WLM_WL_034 | 0306900000 |
      | S_WLM_WL_035 | 0306900000 |
      | S_WLM_WL_038 | 0306900000 |
      | S_WLM_WL_039 | 0306900000 |
      | S_WLM_WL_042 | 0306900000 |
      | S_WLM_WL_043 | 0306900000 |
      | S_WLM_WL_044 | 0306900000 |
      | S_WLM_WL_053 | 0306900000 |
      | S_WLM_WL_055 | 0306900000 |
      | S_WLM_WL_060 | 0306900000 |
      | S_WLM_WL_061 | 0306900000 |
      | S_WLM_WL_062 | 0306900000 |
      | S_WLM_WL_063 | 0306900000 |
