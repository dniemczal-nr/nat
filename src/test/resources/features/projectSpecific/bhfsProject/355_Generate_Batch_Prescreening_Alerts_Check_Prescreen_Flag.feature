#mvn clean verify -Dcucumber.filter.tags="@355_Generate_Batch_Prescreening_Alerts_Check_Prescreen_Flag .feature"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@355_Generate_Batch_Prescreening_Alerts_Check_Prescreen_Flag.feature
@BHFS-4759
@screenshot

Feature: Project Specific - 355 - Check prescreen flag is matching to BankAccountOwnerID status

  Background:
    Given I increment endofday by one
    And I open NetReveal Environment
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  @BHFS-4798
  Scenario Outline: Check prescreen flag is matching to BankAccountOwnerID status
    When I read and store date from endofday file from BATCH server
    And I insert file "<filename>" from "<filepath>" with correct end of day into directory
    And I am on Main Menu
    And I open menu item: "Back Office->Subject->Customers"
    And I enter value: "4759_Batch%" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I get first available Customer ID on Customer Details Page
    Then I make sure that on DB prescreen flag have expected value for remembered customer ID

    Examples:
      | filename                               | filepath                   |
      | CUSTOMERS_YYYYMMDD.txt                 | ./testFiles/batchMessages/ |
      | CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt    | ./testFiles/batchMessages/ |
