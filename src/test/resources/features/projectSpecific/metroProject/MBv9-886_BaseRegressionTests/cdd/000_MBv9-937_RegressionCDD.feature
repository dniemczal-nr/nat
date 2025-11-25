#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_CDD" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_CDD
@Metro_CDD
  # Grouping tickets
@MBv9-886
@MBv9-1144
@MBv9-1366
  # Regression CDD tickets
@MBv9-937
@MBv9-1149
@MBv9-1372
  # Zephyr
@MBV9-1205

  # DB steps commented until connection with Adminervo prepared

Feature: Regression testing CDD

  Background:
    Given I open NetReveal Environment

  @MetroBaseRegression_CDD_Action
  Scenario Outline: Confirmation that configuration is loaded correctly - Processing model
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I wait here for: "5" seconds
    Then I assert that Configuration in Status Entering Production is not present on CDD Scenario Manager Page
    When I click on the Configuration in Production on CDD Scenario Manager Page
    And I click on the "Overview" tab on CDD Configuration Page
    Then I assert that scenarios are on or off on CDD Configuration Page
      | field                       | value |
      | Beneficial Owner Risk       | on    |
      | Channel Risk                | on    |
      | Company Form Risk           | on    |
      | Customer Account Types Risk | on    |
      | Customer Type Risk          | on    |
      | Individual Customer Score   | on    |
      | Industry Segment Risk       | on    |
      | IU Cash In Volume           | on    |
      # MBV9-1496
      | Nationality Risk            | off   |
      # MBv9-1128
      | Occupation Risk             | off   |
      | Operational History Risk    | on    |
      | PEP Risk                    | on    |
      # MBV9-1496
      | PEP Type Risk               | off   |
    And I logout

    Examples:
      | user  |
      | admin |

  @MetroBaseRegression_CDD_Action
  Scenario Outline: Confirmation that configuration is loaded correctly - Risk Model
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD"
    And I click on the Risk Model Currently in Production on Risk Model Manager CDD Page
    Then I assert that below Risk Model Table is present on Risk Model Manager CDD Page
    # MBv9-2440 - Corporate Customers
      | Org Unit | Customer Type | Entity Name | Risk Level Name | Low Score | High Score | Review Period (days) |
      | Shared   | Personal      | CustomerCDD | Low             | 0.0       | 174.0      | 0                    |
      | Shared   | Corporate     | CustomerCDD | Low             | 0.0       | 199.0      | 0                    |
      | Shared   | Personal      | CustomerCDD | Medium          | 174.0     | 224.0      | 0                    |
      | Shared   | Corporate     | CustomerCDD | Medium          | 199.0     | 249.0      | 0                    |
      | Shared   | Personal      | CustomerCDD | High            | 224.0     | 9000.0     | 0                    |
      | Shared   | Corporate     | CustomerCDD | High            | 249.0     | 9000.0     | 0                    |
      | Metro    | Corporate     | CustomerCDD | Low             | 0.0       | 199.0      | 0                    |
      | Metro    | Personal      | CustomerCDD | Low             | 0.0       | 174.0      | 0                    |
      | Metro    | Personal      | CustomerCDD | Medium          | 174.0     | 224.0      | 0                    |
      | Metro    | Corporate     | CustomerCDD | Medium          | 199.0     | 249.0      | 0                    |
      | Metro    | Personal      | CustomerCDD | High            | 224.0     | 9000.0     | 0                    |
      | Metro    | Corporate     | CustomerCDD | High            | 249.0     | 9000.0     | 0                    |
    And I logout

    Examples:
      | user  |
      | admin |

  @MetroBaseRegression_CDD_Action
  Scenario Outline: On-demand run confirming that customers are scored correctly
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I submit customer for rescore with "Customer data modified" reason and "<comment>" comment on Customer Details Page
    Then I assert that last rescore appeared on Customer Details Page
    #When I get the Risk Model Currently in Production
    #And I get number of configuration currently in Production
    #And I make sure that customer has the same risk model than currently in production on Customer Details Page
    #And I make sure that customer has the same configuration than currently in production on Customer Details Page
    And I logout

    Examples:
      | user  | comment            |
      | admin | Test auto MBv9-937 |

  @MetroBaseRegression_CDD_Action
    @MetroBaseRegression_CDD_CustLoading
    @test2
  Scenario Outline: Running RT message with High risk PROSPECT data
    When I am changing customer id in xml message for incrementing one in file "<messageName>"
    And I send xml RT messages via REST API from file "<messageName>" and store Response Info
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for customer from message "<messageName>" with incremented number on Customers Page
    And I select the first available Customer on Customers Page
     # Is correct risk model and correct configuration id?
    And I navigate to "CDD Risk" tab on Customer Details Page
    #And I get the Risk Model Currently in Production
    #And I get number of configuration currently in Production
    #Then I make sure that customer has the same risk model than currently in production on Customer Details Page
    #And I make sure that customer has the same configuration than currently in production on Customer Details Page
    # Is alert generated?
    When I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "All Alerts" tab in Alerts tab on Customer Details Page
    Then I assert that in All Alerts Tab has at least one record on Customer Page
    When I select the first available alert on Customer Page
    Then I assert that score dashboard is present on Cdd Alert Details Page
    And I logout

    Examples:
      | user  | messageName           |
      | admin | Customer_MBv9-937.txt |

  @MetroBaseRegression_CDD_Action
    @MetroBatchValidation
    @MetroBaseRegression_CDD_CustLoading
  Scenario Outline: Unlocking customer when needed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Operations->Lock Manager"
    And I search for locked customer from message "<messageName>" with incremented number and unlock it if it is needed on Lock Manager Page
    And I logout

    Examples:
      | user  | messageName           |
      | admin | Customer_MBv9-937.txt |

  @MetroBaseRegression_CDD_Action
  @MetroBatchLoading_CDD_BaseRegression
    @MetroBaseRegression_CDD_CustLoading
  Scenario Outline: Batch Rescore
    # Prerequirements
    When I rename all files in "<directory>" local batch directory by removing incremented endofday
    And I remove envelope file from "<directory>" local batch directory
    And I remove envelope flag file from "<directory>" local batch directory
    #And I check if there are no undeleted calendar signals to proceed batch processing
    And I am changing ids in batch files for incrementing one in directory "<directory>"
    # Test
    #And I check & store CURRENTDAY date in NetReveal DB
#    And I set connection with 1 BATCH server
#    And I set SFTP Channel connection with connected REMOTE server
#    And I increment the latest endofday from Acquisition Progress page by one
#    And I change timestamp in "<fileName>" file in "<directory>" local batch directory for endofday plus one
#    And I rename all files in "<directory>" local batch directory by adding incremented endofday
#    And I pack all files in "<directory>" local batch directory into Envelope Zip File
#    And I put test file from directory "<directory>" into a waiting folder
#    Then I assert that envelope_.zip.log file is created on waiting folder
    When I create flag test file in directory "<directory>"
#    And I put flag test file from directory "<directory>" into a waiting folder
#    Then I assert that envelope_.zip.flag.log file is created on waiting folder

    Examples:
      | directory | fileName  |
      | MBv9-937  | CUSTOMERS |

#  @MetroBaseRegression_CDD_PreValidation_Batch
#  Scenario: Check if batch data were load properly (check flags on Aquisition/Feedback directory)
#    When I check & store CURRENTDAY date in NetReveal DB
#    And I set connection with 1 BATCH server
#    And I set SFTP Channel connection with connected REMOTE server
#    Then I assert that file with name "envelope_success" and format "zip.flag" is present on Feedback Batch Directory
#    When I check if there are no undeleted calendar signals to proceed batch processing
#    Then I assert that file with name "acq_success" and format "flag" is present on Feedback Batch Directory
#    And I assert that file with name "wlm_success" and format "flag" is present on Feedback Batch Directory
#    And I assert that file with name "cdd_success" and format "flag" is present on Feedback Batch Directory
#    And I assert that file with name "aml_success" and format "flag" is present on Feedback Batch Directory
#    But I assert that file with name "acq_bad" and format "zip" is not present on Feedback Batch Directory
#
#  @MetroBaseRegression_CDD_PreValidation_Batch
#  Scenario: Check if proper signals were started in Calendar signal table
#    When I check & store CURRENTDAY date in NetReveal DB
#    And I assert that calendar_signal with name "WLM Full" has started for the currentday
#    And I assert that calendar_signal with name "AMLDET_SmbdProcessing" has started for the currentday
#    But I assert that calendar_signal with name "SUSPICIOUS_ACTIVITY_AGS_READY" has not started for the currentday
#    And I assert that calendar_signal with name "AMLIET_SmbdProcessing" has not started for the currentday
#    And I assert that calendar_signal with name "AMLIET_AGS" has not started for the currentday

  @MetroBaseRegression_CDD_Validation
    @MetroBatchValidation_CDD
    @MetroBatchValidation_CDD_BaseRegression
  Scenario Outline: Checking batch rescore on UI
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for customer from message "<messageName>" with incremented number on Customers Page
    And I select the first available Customer on Customers Page
    # Expected: new rescore
    And I navigate to "CDD Risk" tab on Customer Details Page
    Then I assert there are at least 2 rows in Customer CDD Risk History table on Customer Details Page
    # Expected: category: Retail
    When I navigate to "Summary" tab on Customer Details Page
    Then I assert that customer category is "Retail" on Customer Details Page
    # Expected: no ODD alerts
    When I navigate to "Alerts" tab on Customer Details Page
    When I navigate to "Open CDD/KYC Alerts" tab in Alerts tab on Customer Details Page
    Then I assert that there is no alert type "CDD - ODD" in Alerts tab on Customer Details Page
    And I logout

    Examples:
      | user  | messageName           |
      | admin | Customer_MBv9-937.txt |

  @MetroBaseRegression_CDD_Action
    @MetroBaseRegression_CDD_CustLoading
  Scenario Outline: Validation of RequestType field in RT Messages
    When I am changing customer id in xml message for incrementing one in file "<messageName>"
    And I send xml RT messages via REST API from file "<messageName>" and store Response Info
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for customer from message "<messageName>" with incremented number on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "Summary" tab on Customer Details Page
    Then I assert that customer category is "<custCat>" on Customer Details Page
    When I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "Open CDD/KYC Alerts" tab in Alerts tab on Customer Details Page
    Then I assert that there is no alert type "<requestTypeNeg>" in Alerts tab on Customer Details Page
    But I assert that there is alert type "<requestTypePos>" in Alerts tab on Customer Details Page
    And I logout

    Examples:
      | user  | messageName                 | requestTypePos            | requestTypeNeg            | custCat  |
      | admin | Customer_RequestTypeOB.txt  | CDD - Customer Acceptance | CDD - ODD                 | Prospect |
      | admin | Customer_RequestTypeODD.txt | CDD - ODD                 | CDD - Customer Acceptance | Retail   |


    # Case when customer is overriden via batch is covered in base regression testing above
  @MetroBatchValidation_CDD_BaseRegression
  Scenario Outline: Validation of RequestType field in Batch - new customer is loading via batch
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for customer from CUSTOMERS file in the directory "MBV9-937" in row <row> on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "Summary" tab on Customer Details Page
    Then I assert that customer category is "<custCat>" on Customer Details Page
    When I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "Open CDD/KYC Alerts" tab in Alerts tab on Customer Details Page
    Then I assert that there is no alert type "<requestTypeNeg>" in Alerts tab on Customer Details Page
    But I assert that there is alert type "<requestTypePos>" in Alerts tab on Customer Details Page
    And I logout

    Examples:
      | user  | row | custCat | requestTypePos | requestTypeNeg            |
      | admin | 2   | Retail  | CDD - ODD      | CDD - Customer Acceptance |