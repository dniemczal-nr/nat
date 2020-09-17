#mvn clean verify -Dtags="@33" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23


@33
@Groups
@BasePlat
Feature: 33 Users Groups

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @33-1
  @ignore
  @OpenJDK
  @NetRevealSanity
  @Authentication
  @CreateGroup
  @Administration
  @Groups
  @Functional
  @P2
  Scenario: Create a group and add members to it
    When I open menu item: "Administration->Authentication->Create Group"
    And I create a new user group with following data:
      | field       | value                |
      | Name        | Test User Group 33-1 |
      | Description | test                 |
    And I click on link with text: "Group Members"
    And I add user "wlminvestigator" to group on Group Details screen
    Then I assert that I see user "wlminvestigator" in Member Of list
    And I am on Main Menu
    And I log out

  @ignore
  @33-2
  @BasePlat
  @Groups
  @Roles
  @Negative
  @Functional
  @NetReveal
  @Sepa
  @P2
  @EBE000320-2387
  Scenario: 33-2 Verify that the SEPA related group is no longer available
    And I open menu item: "Administration->Authentication->Groups"
    Then I assert that the following groups are not present in the Groups table on Group screen:
      | L1 TSS Investigator EE              |
      | L1 TSS Supervisor EE                |
      | L1 TSS Trainee EE                   |
      | L2 TSS Investigator EE              |
      | L2 TSS Supervisor EE                |
      | L2 TSS Trainee EE                   |
      | L3 TSS Supervisor EE                |
      | L3 TSS Fraud Trainee EE             |
      | L3 TSS Sanction Trainee EE          |
      | L3 TSS Sanction Investigator EE     |
      | L3 TSS Fraud Investigator EE        |
      | L1 TSS Investigator DE              |
      | L1 TSS Supervisor DE                |
      | L1 TSS Trainee DE                   |
      | L2 TSS Investigator DE              |
      | L2 TSS Supervisor DE                |
      | L2 TSS Trainee DE                   |
      | L3 TSS Supervisor DE                |
      | L3 TSS Fraud Trainee DE             |
      | L3 TSS Sanction Trainee DE          |
      | L3 TSS Sanction Investigator DE     |
      | L3 TSS Fraud Investigator DE        |
      | L1 TSS Investigator PL              |
      | L1 TSS Supervisor PL                |
      | L1 TSS Trainee PL                   |
      | L2 TSS Investigator PL              |
      | L2 TSS Supervisor PL                |
      | L2 TSS Trainee PL                   |
      | L3 TSS Supervisor PL                |
      | L3 TSS Fraud Trainee PL             |
      | L3 TSS Sanction Trainee PL          |
      | L3 TSS Sanction Investigator PL     |
      | L3 TSS Fraud Investigator PL        |
    And I am on Main Menu
    And I log out