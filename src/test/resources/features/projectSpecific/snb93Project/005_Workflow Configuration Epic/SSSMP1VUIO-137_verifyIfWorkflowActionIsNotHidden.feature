#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-137 -Dheadless=false





@snb_apps_93
@SSSMP1VUIO-137
@snb_apps_93_1.8.0

Feature: SSSMP1VUIO-137-Confirm if the workflow actions are in proper state hidden/not hidden

  Background:
    Given I open NetReveal Environment

#OOTB actions that needs to be hidden, because they are not mentioned in the specification
  Scenario Outline: Verify if WorkflowAction is Hidden
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Workflow Configurator->Workflows"
    And I enter value: "A_WLM_WL_549E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_551E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_543E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_489E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_503E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_529E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_492E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_552E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_550E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_522E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_521E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_527E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_505E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_502E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_493E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I am logging out
    Examples:
      | users |
      | admin |
#OOTB actions that are related with cases (which we not support right now)
  Scenario Outline: Verify if WorkflowAction is Hidden
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Workflow Configurator->Workflows"
    And I enter value: "A_WLM_WL_510E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_513E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_518E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_508E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_519E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_516E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_515E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_517E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_511E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_512E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I am logging out
    Examples:
      | users |
      | admin |

#OOTB Mass Actions - which we do not support right now
  Scenario Outline: Verify if WorkflowAction is Hidden
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Workflow Configurator->Workflows"
    And I enter value: "A_WLM_WL_534E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_545E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_509E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_526E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_717" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_506E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_514E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_532E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_523E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I enter value: "A_WLM_WL_520E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "Y"
    Then I am logging out
    Examples:
      | users |
      | admin |

#Actions used by SNB - that should be left unhidden
  Scenario Outline: Verify if WorkflowAction is NOT Hidden
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Workflow Configurator->Workflows"
    And I enter value: "A_WLM_WL_533E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "N"
    Then I enter value: "A_WLM_WL_486E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "N"
    Then I enter value: "A_SNB_WLM_AL_04U" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "N"
    Then I enter value: "A_WLM_WL_525E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "N"
    Then I enter value: "A_SNB_WLM_AL_02U" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "N"
    Then I enter value: "A_WLM_WL_544E" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "N"
    Then I enter value: "A_SNB_WLM_AL_08U" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "N"
    Then I enter value: "A_SNB_WLM_AL_01U" to text field with Id: "sys_workflow_element_filter__sys_workflow_element_code_field"
    And I click button with label: "Filter"
    And I wait for end of the processing
    And I check if Workflow Action Name Hidden Attribute is marked as: "N"
    Then I am logging out
    Examples:
      | users |
      | admin |