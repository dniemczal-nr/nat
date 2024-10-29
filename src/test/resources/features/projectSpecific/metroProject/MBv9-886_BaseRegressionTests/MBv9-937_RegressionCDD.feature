#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_CDD" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
#@MetroBaseRegression_CDD
@MBv9-886
@MBv9-937

Feature: Regression testing CDD

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Confirmation that configuration is loaded correctly - Processing model
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click on the Configuration in Production on CDD Scenario Manager Page
    And I get number of configuration currently in Production on CDD Configuration Page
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
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I submit customer for rescore with "Customer data modified" reason and "Test auto MBv9-937" comment on Customer Details Page
    Then I assert that last rescore appeared on Customer Details Page
    And I make sure that customer has the same risk model than currently in production on Customer Details Page
    And I make sure that customer has the same configuration than currently in production on Customer Details Page
    And I logout

    Examples:
      | user  |
      | admin |

  Scenario Outline: Running RT message with High risk PROSPECT data
    When I send xml RT messages via REST API from file "<messageName>" and store Response Info
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for customer with id "<customerId>" on Customers Page
    And I select the first available Customer on Customers Page
     # Is correct risk model and correct configuration id?
    And I navigate to "CDD Risk" tab on Customer Details Page
    Then I make sure that customer has the same risk model than currently in production on Customer Details Page
    And I make sure that customer has the same configuration than currently in production on Customer Details Page
    # Is alert generated?
    When I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "Open CDD/KYC Alerts" tab in Alerts tab on Customer Details Page
    Then I assert that in Open CDD/KYC Alerts Tab has at least one record on Customer Page
    When I select the first available alert on Customer Page
    Then I assert that score dashboard is present on Cdd Alert Details Page
    And I logout

    Examples:
      | user  | messageName           | customerId  |
      | admin | Customer_MBv9-937.txt | TA_MBv9_937 |

  @MetroBaseRegression_CDD
  Scenario Outline: Batch Rescore
    When I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server
    #And I put test file "<directory>/<fileName>" into a waiting folder
    And I read and store the latest endofday from envelope log files from BATCH server
    And I increment the latest endofday from envelope log files by one
    # adding this date on the beggining of the file?
    And I rename all files in "MBv9-937" local batch directory by adding incremented endofday
    And I pack all files in "MBv9-937" local batch directory into Envelope Zip File


    Examples:
      | directory | fileName              |
      | MBv9-937  | envelope_20161025.zip |
