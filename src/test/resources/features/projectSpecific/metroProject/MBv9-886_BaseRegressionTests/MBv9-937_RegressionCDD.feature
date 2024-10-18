#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_CDD" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_CDD
@MBv9-886
@MBv9-937

  # Remaining Steps:
  # counting risk model
#running RT message with High risk PROSPECT data - score created, alert created
#Batch re-score

Feature: Regression testing CDD

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Confirmation that configuration is loaded correctly - Processing model
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click on the Configuration in Production on CDD Scenario Manager Page
    And I click on the "Overview" tab on CDD Configuration Page
    Then I assert that scenarios are on or off on CDD Configuration Page
      | field                       | value |
      | Channel Risk                | on    |
      | Company Form Risk           | on    |
      | Country of Residence Risk   | on    |
      | Customer Account Types Risk | on    |
      | Customer Type Risk          | on    |
      | Individual Customer Score   | on    |
      | Industry Segment Risk       | on    |
      | IU Cash In Volume           | on    |
      | Nationality Risk            | on    |
      | Occupation Risk             | on    |
      | Operational History Risk    | on    |
      | PEP Risk                    | on    |
      | PEP Type Risk               | on    |
      | Source of Funds Risk        | on    |
    And I logout

    Examples:
      | user  |
      | admin |

  Scenario Outline: Confirmation that configuration is loaded correctly - Risk Model
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD"
    And I click on the Risk Model Currently in Production on Risk Model Manager CDD Page
    And I get the Risk Model Currently in Production text on Risk Model Manager CDD Page
    Then I assert that below Risk Model Table is present on Risk Model Manager CDD Page
      | Org Unit | Customer Type | Entity Name | Risk Level Name | Low Score | High Score | Review Period (days) |
      | Shared   |               | CustomerCDD | Low             | 0.0       | 174.0      | 0                    |
      | Shared   |               | CustomerCDD | Medium          | 174.0     | 224.0      | 0                    |
      | Shared   |               | CustomerCDD | High            | 224.0     | 9000.0     | 0                    |
      | Metro    |               | CustomerCDD | Low             | 0.0       | 174.0      | 0                    |
      | Metro    |               | CustomerCDD | Medium          | 174.0     | 224.0      | 0                    |
      | Metro    |               | CustomerCDD | High            | 224.0     | 9000.0     | 0                    |
    And I logout

    Examples:
      | user  |
      | admin |

    Scenario Outline: On-demand run confirming that customers are scored correctly
      When I log into NetReveal as "<user>"
      And I am on Main Menu
      And I open menu item: "Back Office->Subjects->Customers"
      And I am searching for all customers on Customers Page
      And I submit customer for rescore with "tests" reason on Customer Details Page
      # TO FINISH
      Examples:
        | user |