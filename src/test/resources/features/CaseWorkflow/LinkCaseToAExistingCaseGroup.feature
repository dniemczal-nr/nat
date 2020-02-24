#mvn clean verify -Dtags="@CWorkflow_19" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@LinkToExistingCG
Feature: Link Case to existing case group

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_05
  Scenario Outline: Link To Existing Case Group Action from status - KA
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Cases:
      | field                | value        |
      | Created Between From | 01/01/2010   |
      | active/inactive      | Active       |
      | Status               | <fromStatus> |
    And I open first not locked case on All Cases Page
    And I chose key action "<action>" from the Case Details Page
    And I am providing and submitting a search criteria on Select Cases Group:
      | field                | value        |
      | Created between from | 01/01/2010   |
    And I select first not locked case on Select Cases Group Page
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<auditAction>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert that status did not changed
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out
# status do not changes in App
    Examples:
      | type | fromStatus          | auditAction                    | reason                              | path                  | comment           | performedBy              | action                      |
      | Case | Under Investigation | Link to an Existing Case Group | Case is part of wider investigation | Group Work->All Cases | Linked Case Group | Motor Claim Investigator | link to existing case group |

  @CWorkflow_07
  Scenario Outline: Link To Existing Case Group Action from status - MA
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Cases:
      | field                | value        |
      | Created Between From | 01/01/2010   |
      | active/inactive      | Active       |
      | Status               | <fromStatus> |
    And I check more then one not lock case on all cases page
    And I perform mass action "<action>" on All Cases Page
    And I am providing and submitting a search criteria on Select Cases Group:
      | field                | value        |
      | Created between from | 01/01/2010   |
    And I select first not locked case on Select Cases Group Page
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for case with ID "case_1" on all case page
    And I open first Case on All Cases List
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<auditAction>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "<type>" Audit Log
#second case
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for case with ID "case_2" on all case page
    And I open first Case on All Cases List
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<auditAction>" saved in "<type>" Audit Log
    And I assert field performed by "<performedBy>" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert field status from "<fromStatus>" saved in "<type>" Audit Log
    And I assert field to status "<toStatus>"saved in "<type>" Audit Log
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "<type>" Audit Log
    And I am on Main Menu
    And I am logging out
#status should be changed but is not in App
    Examples:
      | type | fromStatus          | toStatus            | auditAction                    | reason                              | path                  | comment           | performedBy              | action                      |
      | Case | Under Investigation | Under Investigation |Link to an Existing Case Group | Case is part of wider investigation | Group Work->All Cases | Linked Case Group | Motor Claim Investigator | link to existing case group |
