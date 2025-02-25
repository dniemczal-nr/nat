#mvn clean verify -Dcucumber.filter.tags="@MBv9-729" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroLinkedToBaseRegression
@MetroLinkedToBaseRegression_CDD
  # Main tickets
@MBv9-85
  # Zephyr Test
@MBv9-729

Feature: Test: Migrate v8 CDD scenarios Personal Customer Low Risk + High Risk Connected Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if score is performed properly
    When I am changing customer id in xml message for incrementing one in file "<messageName>"
    And I send xml RT messages via REST API from file "<messageName>" and store Response Info
    And I am getting high score for risk "Low" and orgunit "Metro" for risk model currently in production
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for customer with id "<customerId>" and incremented number on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    Then I assert that customer has a proper risk with exclusion of connected party on Customer Details Page
    When I navigate to "Subjects" tab on Customer Details Page
    # Overwritten by MBV9-1839
    Then I assert that party with id: "<customerId>" and incremented number and risk: "Medium" is linked to the customer on Customer Details Page
    And I logout

    Examples:
      | user  | messageName       | customerId  |
      | admin | Test_MBv9_729.txt | TA_MBv9_729 |