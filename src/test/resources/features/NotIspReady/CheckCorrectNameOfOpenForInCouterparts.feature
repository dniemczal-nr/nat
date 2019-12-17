#mvn clean verify -Dtags="@EBE000283-159" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#ignored - no data for do the test

#@NetReveal
#@EBE000283-159
#@P2
#@NoWLM
#@Alerts

Feature: Checking if the Open for (in days) column has the correct French name: Ouverte depuis (jours) in Counterparts.

  Background:
    Given I open NetReveal Environment

  #@NetReveal
  Scenario: Open for (in days) column has the correct French name
    When I log into NetReveal as "amlinquiry"
    And I am on Main Menu
    And I open menu item: "Back Office->Intervenants / GSFs->Intervenants / GSFs"
    And I search for counterpart from date: "02/01/2019"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section: "EIM_ListCustomersMatching_interactiveListTable_wrapper"
    And I click on Alerts Tab on CounterpartiesPage
    Then In the All Alerts table there should be a column "Ouverte depuis (en jrs)"
    And I am on Main Menu
    And I am logging out