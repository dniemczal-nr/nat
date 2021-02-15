#mvn clean verify -Dtags="@42" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cases
@AML
@Screens
@42
Feature: 42 Customer Details Screen

  Background:
    Given I open NetReveal Environment

  @42-1
  @Positive
  @Disclosures
  @DisclosureScreens
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  @EBE000320-3402Regression
  @EBE000320-1872
  @EBE000320-1878
  Scenario: 42-1 Verify that Customer screens – Disclosures section contains expected elements
    When I log into NetReveal as "AML Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[42-1]  |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
    When I click on link with text: "Subjects"
    And I click on link with text: "Customers"
    And I click on link customer to case icon on Case Details screen
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field         | value    |
      | Customer Type | Personal |
      | Subject Type  | Customer |
    And I select first matched customer and save its id on EIM Search Subjects screen
    And I linked customer as "Main Subject" on Case Details screen
    And In Key Actions section I click on "Create Disclosure" button on Case Details screen
    And I click on link with text: "Continue"
    And I create disclosure with following data on Create Disclosure screen:
      | field                     | value              |
      | Script                    | Case Narrative     |
      | Explanation / Description | AutoTestDisc[42-1] |
    Then I assert that I can see saved customer ID in Main Subject column on Case Details screen
    When I click on link with text: "Subjects"
    And I open the first customer on Case Details screen
    And I click on link with text: "Disclosures"
    Then I assert that I can see following columns in disclosures table on Customer Details screen:
      | Date Filed    |
      | Disclosure ID |
      | Form          |
      | Status        |
    And I assert that I can see following data in disclosures section on Customer Details screen:
      | Status         | Form   |
      | New Disclosure | NORDEA |
    And I am on Main Menu
    And I log out

  @ignore
    @42-2
    @Screens
    @BasePlat
    @Positive
    @NetReveal
    @P1
  Scenario Outline: Verify that "<User>" can open customer details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field         | value    |
      | Customer Name | %a%      |
      | Subject Type  | Customer |
    And I select first matched customer and save its id on EIM Search Subjects screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    @42-2-1
    Examples:
      | User  |
      | admin |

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
