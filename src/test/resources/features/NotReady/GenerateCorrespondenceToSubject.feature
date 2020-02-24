#mvn clean verify -Dtags="@CWorkflow_20" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@PnC
#@CWorkflow
#@GenerateCorrespondence
Feature: Generate Correspondence to subject from case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"


#  @CWorkflow_20
  Scenario Outline: Investigator sends correspondence to subject from case
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I am searching default alerts
    And I open first not locked case on All Cases Page
    And I click on Subjects icon on Case Details Page
#    //generate correspondence

# verify correspondence log
    And I save date to CommonContainer
    And Success prompt is displayed on Any Page
    And I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Attach File Log by date on "<type>" Page
    Then I assert field action "<keyAction>" saved in "<type>" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "<type>" Audit Log
    And I assert field reason "<reason>" saved in "<type>" Audit Log
    And I assert that status did not changed
    And I assert field comment "<comment>" saved in "<type>" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out

    Examples:
      | type  | keyAction          | reason                  | comment |
      | Case  | Unlink an Subject  | Link No Longer Relevant |         |
