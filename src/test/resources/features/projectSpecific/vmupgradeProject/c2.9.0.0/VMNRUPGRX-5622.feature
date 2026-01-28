@VMNRUPGRX-6678
@2.9_regression
@full_regression

Feature: [VMNRUPGRX-5622] Unable to Create Filter for WLM Worldcheck List
#  As a risk systems manager
#  I want to access Worldcheck Lists in Watchlist Manager
#  So that I can verify absence of filters/indexes for lists

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Risk systems manager views Worldcheck List Manager and verifies lack of list filters/indexes

    # Step 1. Login to the application as risk systems manager
    When I log into NetReveal as "<user>"
    Then I am on Main Menu

    # Step 2. Navigate to Watchlist Manager -> Lists -> Worldcheck menu item
    When I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I see section with name: "Lists"
    And I see section with name: "Select List"

    Then I assert that I can see any element with text "Select a list"
    
    # Step 3 and Step 4. User is not able to view information about List Filters/Indexes
    When I hove over element with title: "WLM Lists"
    And I click link with title: "Standard Lists"
    And I see section with name: "Select List"
    Then I assert that I can see any element with text "Select a list"

    When I hove over element with title: "WLM Lists"
    And I click link with title: "DowJones PFA"
    And I see section with name: "Select List"
    Then I assert that I can see any element with text "Select a list"

    When I hove over element with title: "WLM Lists"
    And I click link with title: "Accuity"
    And I see section with name: "Select List"
    Then I assert that I can see any element with text "Select a list"

    When I hove over element with title: "WLM Lists"
    And I click link with title: "Worldcheck"
    And I see section with name: "Select List"
    Then I assert that I can see any element with text "Select a list"

    # Step 5.
    When I click link with title: "List Name: WORLDCHECK"
    And I see section with name: "Lists"
    And I see section with name: "List Details"
    And I see section with name: "List Data"

    When I click link with title: "List Name: WC OWL GROUP"
    And I see section with name: "Lists"
    And I see section with name: "List Details"
    And I see section with name: "List Data"

    When I click link with title: "List Name: WC SANCTIONS GROUP"
    And I see section with name: "Lists"
    And I see section with name: "List Details"
    And I see section with name: "List Data"

    # Uncomment to see the final screen
    # And I wait here for: "2" seconds

    Examples:
      | user  |
      | test_lpe_risksysmgr |