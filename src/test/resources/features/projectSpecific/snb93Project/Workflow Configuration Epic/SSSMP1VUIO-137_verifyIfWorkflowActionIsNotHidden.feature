#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-137 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background


@Background
# Yaro and Radek turning off as confing not yet implemented
#@snb_apps_93
@SSSMP1VUIO-137
#@snb_apps_93_1.1.0

Feature: SSSMP1VUIO-137-Confirm if the workflow action is not hidden

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if WorkflowAction is Not Hidden
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Workflow Configurator->Workflows"
    And I enter value: "<Code>" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "<Hidden>"

    Examples:
      | users | Code          | Hidden |
      | admin | A_WLM_WL_533E | N      |
      | admin | A_WLM_WL_533E | N      |
      | admin | A_WLM_WL_486E | N      |
      | admin | A_WLM_WL_604E | N      |
      | admin | A_WLM_WL_603E | N      |
      | admin | A_WLM_WL_525E | N      |
      | admin | A_WLM_WL_602E | N      |
      | admin | A_WLM_WL_530E | N      |
      | admin | A_WLM_WL_544E | N      |
      | admin | A_WLM_WL_548E | N      |
      | admin | A_WLM_WL_553E | N      |
      | admin | A_WLM_WL_491E | N      |
      | admin | A_WLM_WL_605E | N      |
      | admin | A_WLM_WL_601E | N      |
      | admin | A_WLM_WL_531E | N      |

