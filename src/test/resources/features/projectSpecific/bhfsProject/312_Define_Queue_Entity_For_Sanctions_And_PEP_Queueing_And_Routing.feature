#mvn clean verify -Dcucumber.filter.tags="@PRO_312_Define_Queue_Entity_For_Sanctions_And_PEP_Queueing_And_Routing"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_312_Define_Queue_Entity_For_Sanctions_And_PEP_Queueing_And_Routing
@BHFSGEP-3613
@screenshot

Feature: Project Specific - 312 - Define Queue Entity for Sanctions and PEP Queueing and Routing

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Define Queue Entity for Sanctions and PEP Queueing and Routing
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Workflow Configurator->Workflows"
    And I click on link with text: "Entities"
    And I enter value: "BHFS Alert" to text field with ValueName: "ELEMENT_NAME"
    And I click element by id: "Filter"
    And I click on link with text: "BHFS Alert"
    Then I see link with title: "Name: AlertTag"
    And I see link with title: "Name: WLML1QueuePriority"
    And I see link with title: "Name: WLML2QueuePriority"
    And I see link with title: "Name: WLMQueueAlertType"
    When I click element by id: "popup_sys_workflow_entity_field_list_sectionrow3__sys_workflow_edit_field_operator_sets_icon_field__sys_workflow_entity_field_operator_set_list_popup_section"
    Then I see value: "BHFS__qWLMAlertTag - field.BHFS__qWLMAlertTag.caption" in dropdown list with name: "VALUE_FIELD_ID"
    And I click element by id: "submitListButton"
    When I click element by id: "popup_sys_workflow_entity_field_list_sectionrow16__sys_workflow_edit_field_operator_sets_icon_field__sys_workflow_entity_field_operator_set_list_popup_section"
    Then I see value: "BHFS__qWLML1QueuePriority - field.BHFS__qWLML1QueuePriority.caption" in dropdown list with name: "VALUE_FIELD_ID"
    And I click element by id: "submitListButton"
    When I click element by id: "popup_sys_workflow_entity_field_list_sectionrow17__sys_workflow_edit_field_operator_sets_icon_field__sys_workflow_entity_field_operator_set_list_popup_section"
    Then I see value: "BHFS__qWLML2QueuePriority - field.BHFS__qWLML2QueuePriority.caption" in dropdown list with name: "VALUE_FIELD_ID"
    And I click element by id: "submitListButton"
    When I click element by id: "popup_sys_workflow_entity_field_list_sectionrow18__sys_workflow_edit_field_operator_sets_icon_field__sys_workflow_entity_field_operator_set_list_popup_section"
    Then I see value: "BHFS__qWLMQueueAlertType - field.BHFS__qWLMQueueAlertType.caption" in dropdown list with name: "VALUE_FIELD_ID"
    And I click element by id: "submitListButton"

    Examples:
      | user  |
      | admin |