#mvn clean verify -Dtags="@69" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AssociatedParties
@69
Feature: 69 Associated Parties Details Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @69-1
  @Screens
  @BasePlat
  @Positive
  @NetReveal
  @P1
  Scenario Outline: Verify that "<User>" can open associated parties details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field                 | value            |
      | Associated Party Name | k%               |
      | Subject Type          | Associated Party |
    And I select first matched associated party on EIM Search Subjects screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

  @EBE000320-1630
    Examples:
      | User                         |
      | TSS L2 Investigator          |
      | TSS L2 Trainee               |
      | TSS L3 Sanction Investigator |
      | TSS L3 Fraud Investigator    |
      | TSS L3 Sanction Trainee      |
      | TSS L3 Fraud Trainee         |

  @EBE000320-1652
    Examples:
      | User                                          |
      | TSS L2 Investigator DK group                  |
      | TSS L2 Trainee DK group                       |
      | Sanctions Response Unit Investigator DK group |
      | Fraud Response Unit Investigator DK group     |
      | TSS L3 Sanction Trainee DK group              |
      | TSS L3 Fraud Trainee DK group                 |
      | International Units Investigator GB group     |
      | International Units Investigator CN group     |
