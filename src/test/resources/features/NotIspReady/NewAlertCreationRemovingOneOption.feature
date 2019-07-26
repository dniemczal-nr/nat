#mvn clean verify -Dtags="@EBE000283-283" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetReveal
#@NetRevealCai
#@EBE000283-283
#@P2
#@Alerts

Feature: New alert creation - Removing one option.

  Background:
    Given I open NetReveal Environment

  Scenario: Checking Create New Alert dropdown options as investigator_ch
    When I log into NetReveal as "investigator_ch"
    And I am on Main Menu
    And I open menu item: "Mon travail->Page d'accueil"
    Then I assert that the "AML - Activité suspecte" option is "visible" on the label Create New Alert drop down list on Home Page
    And I assert that the "AML" option is "not visible" on the label Create New Alert drop down list on Home Page
    And I am on Main Menu
    And I am logging out

  Scenario: Checking Create New Alert dropdown options as investigator_ch
    When I log into NetReveal as "supervisor_ch"
    And I am on Main Menu
    And I open menu item: "Mon travail->Page d'accueil"
    Then I assert that the "AML - Activité suspecte" option is "visible" on the label Create New Alert drop down list on Home Page
    And I assert that the "AML" option is "not visible" on the label Create New Alert drop down list on Home Page
    And I am on Main Menu
    And I am logging out
