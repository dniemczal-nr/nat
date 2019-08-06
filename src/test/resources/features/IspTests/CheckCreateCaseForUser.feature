#mvn clean verify -Dtags="@CreateCaseForUserWithoutPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases


Feature: Create Case Per User

  Background:
    Given I open NetReveal Environment

  @CreateCaseForUserWithPermission
  Scenario Outline:Checking if user can create case depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create case with following data and save:
      | field         | value                     |
      | Name          | BEAST-TEST TC03.001       |
      | Description   | BEAST-TEST TC03.001       |
      | Type/Sub-Type | AML - Suspicious Activity |
    Then I see successfully created Case
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |


  @CreateCaseForUserWithoutPermission
  Scenario Outline: Checking if user can not create case depending on the permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I not able to create case

    Examples:
      | user                           |
      | aml_governance                 |
      | reviewer                       |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |
      | aml_governance2                |
      | group_delegate                 |
      | quality_assurance              |