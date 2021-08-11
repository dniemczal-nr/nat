#mvn clean verify -Dtags="@33" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23

@33
@NetReveal
@Groups
@BasePlat

Feature: 33 User Group

  Background:
    Given I open NetReveal Environment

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
  @Sanity
  @Sanity33-1
  Scenario: Create a group and add members to it
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create Group"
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
  @Negative
  @Functional
  @Sepa
  @P2
  @EBE000320-2387
  Scenario: 33-2 Verify that the SEPA related group is no longer available
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    Then I assert that the following groups are not present in the Groups table on Group screen:
      | L1 TSS Investigator EE          |
      | L1 TSS Supervisor EE            |
      | L1 TSS Trainee EE               |
      | L2 TSS Investigator EE          |
      | L2 TSS Supervisor EE            |
      | L2 TSS Trainee EE               |
      | L3 TSS Supervisor EE            |
      | L3 TSS Fraud Trainee EE         |
      | L3 TSS Sanction Investigator EE |
      | L3 TSS Fraud Investigator EE    |
      | L1 TSS Investigator DE          |
      | L1 TSS Supervisor DE            |
      | L1 TSS Trainee DE               |
      | L2 TSS Investigator DE          |
      | L2 TSS Supervisor DE            |
      | L2 TSS Trainee DE               |
      | L3 TSS Supervisor DE            |
      | L3 TSS Fraud Trainee DE         |
      | L3 TSS Sanction Investigator DE |
      | L3 TSS Fraud Investigator DE    |
      | L1 TSS Investigator PL          |
      | L1 TSS Supervisor PL            |
      | L1 TSS Trainee PL               |
      | L2 TSS Investigator PL          |
      | L2 TSS Supervisor PL            |
      | L2 TSS Trainee PL               |
      | L3 TSS Supervisor PL            |
      | L3 TSS Fraud Trainee PL         |
      | L3 TSS Sanction Investigator PL |
      | L3 TSS Fraud Investigator PL    |
      | L3 TSS Investigator NO          |
    And I am on Main Menu
    And I log out

  @33-3
  @ignore
  @P2
  @Functional
  @Positive
  @Permissions
  @Administration
  @Authentication
  @CreateGroup
  Scenario Outline: 33-3 Verify that "<User>" can create a group through the "Create Group" menu option
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create Group"
    And I create a new user group with following data:
      | field       | value         |
      | Name        | <Name>        |
      | Description | <Description> |
    Then I assert that I do not see any error or warning message
    And I assert that the title of the page contains: "Group Details"
    And I am on Main Menu
    And I log out

  @EBE000320-3715
    Examples:
      | User                         | Name              | Description |
      | WLM User Administrator group | Create Group Test | Test        |

  @33-4
  @ignore
  @P3
  @Functional
  @Negative
  @Administration
  @Authentication
  @GroupUnavailable
  Scenario Outline: 33-4 Verify that the "<Group>" group is not present in the Groups table on the Groups screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    Then I assert that the following groups are not present in the Groups table on Group screen:
      | <Group> |
    And I am on Main Menu
    And I log out

  @EBE000320-3738
    Examples:
      | Group                 |
      | MLRO - Nordea Bank CN |
      | MLRO - Nordea Bank DE |
      | MLRO - Nordea Bank DK |
      | MLRO - Nordea Bank EE |
      | MLRO - Nordea Bank FI |
      | MLRO - Nordea Bank GB |
      | MLRO - Nordea Bank LU |
      | MLRO - Nordea Bank NO |
      | MLRO - Nordea Bank PL |
      | MLRO - Nordea Bank SE |
      | MLRO - Nordea Bank SG |
      | AML Supervisors Group |

  @33-5
  @ignore
  @P3
  @Functional
  @Positive
  @Administration
  @Authentication
  @GroupDisabled
  Scenario Outline: 33-5 Verify that the "<Group>" group is disabled in the Groups table on the Groups screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    Then I assert that the following groups are present in the Groups table on Group screen:
      | <Group> |
    When I select a group with name: "<Group>" on the Groups screen
    Then I assert that the title of the page contains: "Group Details"
    And I assert that button with label "Enable" is present on Common NetReveal screen
    And I am on Main Menu
    And I log out

  @EBE000320-3899
    Examples:
      | Group                                |
      | AML Investigator - Nordea Bank EE    |
      | MLRO - Nordea Bank EE                |
      | Local Administrator - Nordea Bank EE |
      | AML Read-Only - Nordea Bank EE       |
      | AML Employee EE                      |