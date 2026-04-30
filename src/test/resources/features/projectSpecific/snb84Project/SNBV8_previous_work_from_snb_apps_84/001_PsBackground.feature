#mvn clean verify -Dcucumber.filter.tags="@SNBV8_QAsinglelookup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PsBackground
@SNBV8_QAsinglelookup

Feature: SNBV8-QA Data - Generate Single Lookup Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Generate Single Lookup Alerts for QA environment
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
    And I wait here for: "3" seconds
    And I click popup field by id: "popup_WLM_SingleLookupResults_EimInt"
    And I click element by id: "WLM_SingleLookup_AlertsListPopUprow0"
    Then I see value: "Assemble and View Alert Information" in text field: "EIM_AssembleViewAlertInformationtab"

    Examples:
      | users | values                       | role     |
      | admin | Alexey Vasilyevich GORDEYEV  | Customer |
      | admin | Vladimir Vladimirovich PUTIN | Customer |
      | admin | Sanctqa Persalert            | Customer |
      | admin | Custcpqa Validlinktype       | Customer |
      | admin | Grace MUGABE                 | Customer |
      | admin | Samaqa Trail                 | Customer |
      | admin | Miłosz Elias                 | Customer |
      | admin | Eric Kambs-Tröst             | Customer |
      | admin | pani Nela Pachla             | Customer |
      | admin | Ioan MURESAN                 | Customer |
