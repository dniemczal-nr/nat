#mvn clean verify -Dtags="@ZurichNetRevealUserGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@NetReveal
@NetRevealSanity
@ZurichNetRevealUserGroup

Feature: Test of existence User Groups as expected

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify that the "<group>" group is enabled in the Groups table on the Groups screen
    When I log into NetReveal as "test_fcrs_superadmin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I search group "<group>" on Groups Page
    Then I assert that group "<group>" is present in the Groups table on Groups Page
    When I select a group with name: "<group>" on Groups Page
    Then I assert that the title of the page contains: "Group Details"
    And I assert that button with label "Disable" is present on Common NetReveal screen

    Examples:
      | group                      |
      | HKG 2nd Line Compliance    |
      | UY_858 2nd Line Compliance |
      | AE_SMART_INVSTGTR_STG      |
      | AE_SMART_INVSTGTR_UAT      |
      | AR_AIS_CPF_CMPLNC_PRD      |
      | AR_AIS_CPF_CMPLNC_STG      |
      | AR_AIS_CPF_CMPLNC_UAT      |
      | AR_AIS_CPF_INVSTGTR_PRD    |
      | AR_AIS_CPF_INVSTGTR_STG    |
      | AR_AIS_CPF_INVSTGTR_UAT    |
      | AR_AIS_CPJ_CMPLNC_PRD      |
      | AR_AIS_CPJ_CMPLNC_STG      |