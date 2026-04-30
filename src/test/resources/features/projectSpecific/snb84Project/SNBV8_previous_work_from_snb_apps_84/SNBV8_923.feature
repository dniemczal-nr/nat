#mvn clean verify -Dcucumber.filter.tags=@SNBV8_923 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_923

Feature: SNBV8-923 - Generating Adhoc lookup alert for SNB Users

  Background:
    Given I open NetReveal Environment

  Scenario Outline: SNB users are not able to generate ad hoc lookup alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    And I select value: "Subject" from dropdown list with name: "DS_ID"
    And I click button with label: "Change"
    And I enter value: "Y" to text field with Id: "sys_singlelookup_section_DSFields__delta_record_flag_mvf_0"
    And I enter value: "<values>" to text field with Id: "sys_singlelookup_section_DSFields__subject_name_mvf_0"
    ## subject_role was introduced across all WLM detection checks for Payment Template CR.
    And I enter value: "<role>" to text field with Id: "sys_singlelookup_section_DSFields__subject_role_mvf_0"
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click popup field by id: "popup_WLM_SingleLookupResults_EimInt"
    And I click element by id: "WLM_SingleLookup_AlertsListPopUprow0"
    And I click element by id: "WLM_Subject_ParsedFieldstab"
    Then I see value: "<values>" in field: "platformHighlighted"

    Examples:
      | users             | values            | role     |
      | opsinvestigator   | Nikola GRUEVSKI   | Customer |
      | opssupervisor     | Lynda Pickering   | Customer |
      | sanctinvestigator | Jack Davidson     | Customer |
      | sanctsupervisor   | Viktor MEDVEDCHUK | Customer |
