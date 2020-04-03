#mvn clean verify -Dtags="@CWorkflow_01" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

  @PnC
  @CWorkflow
  @CreateCase
Feature: Create New Case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

    @CWorkflow_01
    Scenario Outline: Create Case from menu bar
      When I am on Main Menu
      And I open menu item: "My Work->My Cases->Create Case"
      And I fill all fields in create new case page:
        | field                | value            |
        | Name                 | Test_name        |
        | Description          | Automatic Test   |
        | Type/Sub-Type        | Personal Motor   |
        | Organization Unit    | Group            |
        | Alternate Identifier | Other_name       |
      And I click on save button on create new case page
      Then Success prompt is displayed on Any Page
      And I assert assigned to field in Case Page "Motor Claim Investigator"
      When I click on Audit Log on Case Detail section on Case Page
      And I sort the results of Audit Log by date
      Then I assert field action "<keyAction>" saved in "Case" Audit Log
      And I assert field performed by "Motor Claim Investigator" saved in "Case" Audit Log
      And I assert field reason "<reason>" saved in "Case" Audit Log
      And I assert field comment "<comment>" saved in "Case" Audit Log
      And I assert field date with dated added to comment at moment of action saved in "Case" Audit Log
      And I assert field status from "<fromStatus>" saved in "Case" Audit Log
      And I assert field to status "<toStatus>"saved in "Case" Audit Log
      And I am on Main Menu
      And I am logging out

      Examples:
        | fromStatus | toStatus            | keyAction      | reason                         | comment       |
        | No Status  | Under Investigation | Create Case    | Further Investigation on Case  | Creating Case |




