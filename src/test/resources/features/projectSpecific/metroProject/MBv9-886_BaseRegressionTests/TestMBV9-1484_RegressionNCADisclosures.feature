#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_NCADisclosures" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_NCADisclosures
  # Epic
@MBV9-112
  # Zephyr test
@MBv9-1484

Feature: Checking NCA Disclosures functionality

  Background:
    Given I open NetReveal Environment

  @Metro_Background
  Scenario Outline: Create case for NCA Disclosures and linking customer
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    # Creating case
    And I open menu item: "My Work->My Cases->Create Case"
    And I create case with following data and save:
      | field             | value                     |
      | Name              | <caseName>                |
      | Description       | <description>             |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Group                     |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation" on Case Details Page
    And I assert that Case Reason value is: "Further Investigation on Case"
    # Linking Customer
    When I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    When I link personal Customer if there is no Customer linked on Case Details Page
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  | caseName     | description                  |
      | admin | TA_MBv9-1484 | MBv9-1484 TA NCA Disclosures |

  Scenario Outline: Creating NCA Disclosure for newly created case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    And I filter results by "Case Name" column with "<caseName>" value
    And I click on link in row: "1" in field "CASE_NAME" in section name: "My Cases"
    And I click key action type: "Create NCA Disclosure" on Case Details Page
    And I select first value from dropdown list with name: "MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I am getting id of the current Disclosure on Disclosure Details Page
    Then I see success containing message: "CFG-20009 - Workflow action completed."

    Examples:
      | user  | caseName     |
      | admin | TA_MBv9-1484 |

  Scenario Outline: Unlock disclosure if needed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Operations->Lock Manager"
    And I search for locked Disclosure and unlock it if it is needed on Lock Manager Page
    And I logout

    Examples:
      | user  |
      | admin |

  Scenario Outline: Searching newly created Disclosure and refilling information
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    # Searching Disclosure
    And I open menu item: "Group Work->All Disclosures"
    And I am clearing search criteria on All Disclosures Page
    And I enter value: "<caseName>" to text field: "CASE_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_METRO_DISC_SearchDiscs_MatchingList_ActionCode" in section name: "Matching Disclosures"
    # Refilling information
    # Step 2 - Customer
    And I click main party link on Disclosure Details Page
    And I click KnownLEAInterest checkbox on Disclosure Details Page
    And I click isPEP checkbox on Disclosure Details Page
    And I select first value from dropdown list with name: "LEAINTEREST_LOCATION"
    And I select first value from dropdown list with name: "PEPUKOROVERSEAS"
    And I select first value from dropdown list with name: "STATUS"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Step 2 - Address
    And I add Address to Disclosure if it is not added on Disclosure Details Page
    Then I assert that there are at least one address added for current disclosure on Disclosure Details Page
    When I click first address link on Disclosure Details Page
    And I select first value from dropdown list with name: "ADDRESS_TYPE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Step 4 - Report Details
    When I click on link with text: "Report Details"
    And I select first value from dropdown list with name: "NCA_REPORT_TYPE"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Step 5 - Reasons
    When I click on link with text: "Reasons"
    And I enter value: "<description>" to text field: "NARRATIVE"
    And I enter value: "<description>" to text field: "NCA_SUMMARYREASONFORSUSPICION"
    And I click button with label: "Validate and Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    # Send for Approval
    When I click button with label: "Send for Approval"
    Then I see that active workflow item has following status: "Disclosure in progress"
    And I assert that the current disclosure status is "Pending Approval" on Case Details Page
    # Approve
    When I click first edit disclosure action on Case Details Page
    And I click button with label: "Approve"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I assert that the current disclosure status is "Submitted" on Case Details Page
    And I logout

    Examples:
      | user  | caseName     | description                  |
      | admin | TA_MBv9-1484 | MBv9-1484 TA NCA Disclosures |