@all
@cddOdd
@P2
@CDDODD_HomePage

Feature: [CDD][P2][DNBPLATMIG-1704] Mass assign in CDD/ODD homepage

  Background:
    Given I open environment

  @DNBPLATMIG-1704
  Scenario Outline: Mass assign in CDD homepage - assign to <assignToUser>
    When I log into application by login: "admin" and password: "password"
    And I enter value: "New" to filter field: "Status"
    And I enter value: "Norway SME" to filter field: "Org. Unit"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click Key Action button with label: "Assign"
    And I enter value: "<assignToUser>" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click on tab with label: "Alert Management"
    And I am getting Alert ID from main content on Alert Details Page
    And I logout from application

    Examples:
      | assignToUser   |
      | aml controller |

  @DNBPLATMIG-1704
  Scenario Outline: Generating CDD alert with status - Request For Information
    When I log into application by login: "<user>" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    Then I see success containing message: "Workflow action completed"
    And I logout from application

    Examples:
      | user                         |
      | dnb_norwegian_aml_controller |

  @DNBPLATMIG-1704
  Scenario Outline: Assigning Alert other than New/Under Investigation/Linked
    When I log into application by login: "<user>" and password: "Password1"
    And I click on tab with label: "<tab>"
    And I enter value: "Awaiting Information" to filter field: "Status"
    And I enter value: "Norway" to filter field: "Org. Unit"
    And I click on select check box in row: "1" in section name: "<tab>"
    And I click icon button with hint: "Assign"
    Then I see warning containing message: "<message>"
    And I logout from application

    Examples:
      | user                         | tab        | message                                                                                      |
      | dnb_norwegian_aml_controller | CDD Alerts | WRN5598 - You can only mass assign CDD alerts in a status of 'New' or 'Under Investigation'. |
      | dnb_norwegian_aml_controller | ODD Alerts | You can only mass assign ODD alerts in a status of 'New', 'Under Investigation' or 'Linked'  |

  @DNBPLATMIG-1704
  Scenario Outline: Mass Assigning ODD Alert
    When I log into application by login: "<user>" and password: "Password1"
    And I click on tab with label: "ODD Alerts"
    And I enter value: "New" to filter field: "Status"
    And I enter value: "Norway SME" to filter field: "Org. Unit"
    And I click on select check box in row: "1" in section name: "ODD Alerts"
    And I click icon button with hint: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    Then I see success containing message: "Workflow action completed"

    Examples:
      | user                         |
      | dnb_norwegian_aml_controller |

  @DNBPLATMIG-1704
  Scenario Outline: Mass Assign To Me
    When I log into application by login: "<user>" and password: "Password1"
    And I click on tab with label: "<tab>"
    And I enter value: "New" to filter field: "Status"
    And I click on select check box in row: "1" in section name: "<tab>"
    And I click icon button with hint: "Assign To Me"
    Then I see success containing message: "Workflow action completed"
    And I logout from application

    Examples:
      | user                         | tab        |
      | dnb_norwegian_aml_controller | ODD Alerts |
      | dnb_norwegian_aml_controller | CDD Alerts |
