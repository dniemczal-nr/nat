#mvn clean verify -Dcucumber.filter.tags=@T3_01_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Background
@ISPT3_branch_FR_IMI_CIB_01_background
@ISPT3_branch_FR_IMI_CIB_01_background_01_02

Feature: 01 Background - 02 - Change alerts statuses for testing purposes

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I update the alerts statuses for workflow tests
    When I update workflow statuses to "<status>" for customers of "<orgunit>" orgunit

    Examples:
      | status       | orgunit    |
      | S_WLM_WL_005 | 0306900871 |
      | S_WLM_WL_046 | 0306900871 |
      | S_WLM_WL_045 | 0306900871 |
      | S_WLM_WL_047 | 0306900871 |
      | S_WLM_WL_053 | 0306900871 |
      | S_WLM_WL_032 | 0306900871 |
#      | S_WLM_WL_016 | 0306900871 |
#      Use only linked alerts - workflow does not work if no case is linked
      | S_WLM_WL_037 | 0306900871 |
      | S_WLM_WL_036 | 0306900871 |
      | S_WLM_WL_004 | 0306900871 |
      | S_WLM_WL_030 | 0306900871 |
      | S_WLM_WL_031 | 0306900871 |
      | S_WLM_WL_038 | 0306900871 |
      | S_WLM_WL_039 | 0306900871 |
      | S_WLM_WL_040 | 0306900871 |
      | S_WLM_WL_033 | 0306900871 |
      | S_WLM_WL_035 | 0306900871 |
      | S_WLM_WL_044 | 0306900871 |
      | S_WLM_WL_050 | 0306900871 |
      | S_WLM_WL_051 | 0306900871 |
      | S_WLM_WL_052 | 0306900871 |
      | S_WLM_WL_041 | 0306900871 |
      | S_WLM_WL_042 | 0306900871 |
      | S_WLM_WL_048 | 0306900871 |
      | S_WLM_WL_034 | 0306900871 |
      | S_WLM_WL_043 | 0306900871 |
      | S_WLM_WL_049 | 0306900871 |

  @ISPT3_branch_FR_IMI_CIB_01_background_OOSH
  @ISPT3_branch_FR_IMI_CIB_01_background_OOSH_01_02
  Scenario Outline: I update the alerts statuses for workflow tests
    When I update workflow statuses to "<status>" for customers of "<orgunit>" orgunit

    Examples:
            | status       | orgunit    |
            | S_WLM_WL_005 | 0306900871 | 
            | S_WLM_WL_031 | 0306900871 | 
            | S_WLM_WL_032 | 0306900871 | 
            | S_WLM_WL_004 | 0306900871 | 
            | S_WLM_WL_033 | 0306900871 | 
            | S_WLM_WL_034 | 0306900871 | 
            | S_WLM_WL_035 | 0306900871 | 
            | S_WLM_WL_038 | 0306900871 | 
            | S_WLM_WL_039 | 0306900871 | 
            | S_WLM_WL_041 | 0306900871 | 
            | S_WLM_WL_042 | 0306900871 | 
            | S_WLM_WL_043 | 0306900871 | 
            | S_WLM_WL_044 | 0306900871 | 
            | S_WLM_WL_055 | 0306900871 | 
