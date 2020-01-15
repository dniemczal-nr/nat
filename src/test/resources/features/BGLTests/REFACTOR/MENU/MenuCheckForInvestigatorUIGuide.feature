#mvn clean verify -Dtags="@MenuCheckForEIMInvestigatorUIGuide" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MenuCheckForEIMInvestigatorUIGuide
@EBE000407-57
@BGL
@FORTIS_CLONE
@MENU


Feature: Menu Check For EIM Investigator UI Guide

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if EIM Investigator UI Guide is available for L1 Analyst
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that EIM Investigator UI Guide PDF is available
    And I am on Main Menu
    And I am logging out

    Examples:
      | user                       | page                            |
      | l1_analyst_commercial      | Help->EIM Investigator UI Guide |
      | l1_analyst_merchant        | Help->EIM Investigator UI Guide |
      | l1_analyst_retail_banking  | Help->EIM Investigator UI Guide |
      | l1_analyst_private_banking | Help->EIM Investigator UI Guide |

  Scenario Outline: Check if EIM Investigator UI Guide is available for L2 Investigator
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that EIM Investigator UI Guide PDF is available
    And I am on Main Menu
    And I am logging out

    Examples:
      | user                            | page                            |
      | l2_investigator_commercial      | Help->EIM Investigator UI Guide |
      | l2_investigator_merchant        | Help->EIM Investigator UI Guide |
      | l2_investigator_retail_banking  | Help->EIM Investigator UI Guide |
      | l2_investigator_private_banking | Help->EIM Investigator UI Guide |
      | l2_investigator_employee        | Help->EIM Investigator UI Guide |


  Scenario Outline: Check if EIM Investigator UI Guide is available for L2 Senior Investigator
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that EIM Investigator UI Guide PDF is available
    And I am on Main Menu
    And I am logging out

    Examples:
      | user                                   | page                            |
      | l2_senior_investigator_commercial      | Help->EIM Investigator UI Guide |
      | l2_senior_investigator_merchant       | Help->EIM Investigator UI Guide |
      | l2_senior_investigator_retail_banking  | Help->EIM Investigator UI Guide |
      | l2_senior_investigator_private_banking | Help->EIM Investigator UI Guide |
      | l2_senior_investigator_employee        | Help->EIM Investigator UI Guide |


  Scenario Outline: Check if EIM Investigator UI Guide is available for L3 Investigator
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that EIM Investigator UI Guide PDF is available
    And I am on Main Menu
    And I am logging out

    Examples:
      | user                            | page                            |
      | l3_investigator_commercial      | Help->EIM Investigator UI Guide |
      | l3_investigator_merchant        | Help->EIM Investigator UI Guide |
      | l3_investigator_retail_banking  | Help->EIM Investigator UI Guide |
      | l3_investigator_private_banking | Help->EIM Investigator UI Guide |
      | l3_investigator_employee        | Help->EIM Investigator UI Guide |

  Scenario Outline: Check if EIM Investigator UI Guide is available for L3 Senior Investigator
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that EIM Investigator UI Guide PDF is available
    And I am on Main Menu
    And I am logging out

    Examples:
      | user                                   | page                            |
      | l3_senior_investigator_commercial      | Help->EIM Investigator UI Guide |
      | l3_senior_investigator_merchant        | Help->EIM Investigator UI Guide |
      | l3_senior_investigator_retail_banking  | Help->EIM Investigator UI Guide |
      | l3_senior_investigator_private_banking | Help->EIM Investigator UI Guide |
      | l3_senior_investigator_employee        | Help->EIM Investigator UI Guide |


