#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-35 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_CDD
@ISPREYLGEP-35
@ignore

Feature: 07 CDD - 35 - Next Review Date propagation and recalculation

  # Business rules
  # 1. NRD propagation to a mandate uses a conservative soonest-wins approach:
  #    a mandate's NRD is only replaced when a linked customer's NRD is EARLIER
  #    than the mandate's current NRD — it is never moved farther out in time.
  # 2. A mandate with no AML-relevant linked customers derives its NRD from its
  #    own risk level (standalone calculation).
  # 3. NRD is NOT chain-propagated — propagation goes customer → mandate only;
  #    mandate → mandate propagation does not occur.
  # 4. All NRD recalculations are executed by a batch job (not real-time),
  #    so there are no race conditions to handle.
  # 5. CUSTOMER_DYNAMIC.NRD_PICKED_FROM records the customer_id whose NRD was
  #    selected as the earliest for a given mandate (display / audit purpose).

  Background:
    Given I open NetReveal Environment

  ###########################################################################
  # STORAGE & SCHEMA
  ###########################################################################

  @TC-024
  Scenario: NRD is stored as a timestamp in CUSTOMER_DYNAMIC
    Then I verify the column "NEXT_REVIEW_DATE" exists as a timestamp in table "CUSTOMER_DYNAMIC"

  @TC-025
  Scenario: NRD is not stored in CDD_CUSTOMER_SCORE
    Then I verify the column "NEXT_REVIEW_DATE" does not exist in table "CDD_CUSTOMER_SCORE"

  @TC-026
  Scenario: NRD_PICKED_FROM column exists in CUSTOMER_DYNAMIC
    Then I verify the column "NRD_PICKED_FROM" exists in table "CUSTOMER_DYNAMIC"
    
    # BATCH CUSTOMERS – Individual NRD assignment
  @TC-027
  Scenario Outline: NRD is assigned to customers based on their risk level - BATCH
    When I that the customer "<customerId>" has NRD set to "<daysFromToday>" days from today based on their risk level

    Examples: TODO - to be replaced with actual customer IDs
      | customerId                 | daysFromToday |
      | E935878CFE33F0489752A7EA60 | 365           |
      | C2C5E9923720E63BB537F66B70 | 730           |
      | A7443E5727958EFEA32B163E5A | 1460          |
      | EEB0B7F9B0177DC3F0309D265D | 2555          |

  @TC-028
  Scenario Outline: NRD is assigned to customers based on their risk level - REAL-TIME
    Given I prepare onboarding message from the following files
      | envelope | <envelopeFile> |
      | payload  | <payloadFile>  |
    When I send the message to kafka
    Then I that the customer "<customerId>" has NRD set to "<daysFromToday>" days from today based on their risk level
    Examples: TODO - to be replaced with actual customer IDs
      | customerId                 | daysFromToday | envelopeFile                                   | payloadFile                                   |
      | 97B9C6E721CA3FA46FFD612AB4 | 365           | ./testFiles/IFS-RT/CDD/07-35/envelope_HI01.xml | ./testFiles/IFS-RT/CDD/07-35/payload_HI01.xml |
      | C2C5E9923720E63BB537F66B70 | 730           | ./testFiles/IFS-RT/CDD/07-35/envelope_MH01.xml | ./testFiles/IFS-RT/CDD/07-35/payload_MH01.xml |
      | C05517882A73A5F1B4AB1B2459 | 1460          | ./testFiles/IFS-RT/CDD/07-35/envelope_ML01.xml | ./testFiles/IFS-RT/CDD/07-35/payload_ML01.xml |
      | EEB0B7F9B0177DC3F0309D265D | 2555          | ./testFiles/IFS-RT/CDD/07-35/envelope_LO01.xml | ./testFiles/IFS-RT/CDD/07-35/payload_LO01.xml |

  @TC-029
  Scenario Outline: NRD is recalculated after EDR alert closure
    Given I update the customer with ID "<customerId>" to have NRD set to "<initialDaysFromToday>" days from today
    And I increment endofday by one for default orgunit
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I save the current timestamp from the database
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/CDD/07-35/EDR_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    And I fetch and store active alert identifier for the customer "<customerId>"
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select key action type: "Assign to me"
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    And I select key action type: "Recommend to Reject"
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    And I select key action type: "AFC Analysis"
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    And I select key action type: "Close Reject"
    And I fill the comment, reason, save not providing reason or choosing radio on Reason and Comment Screen
    And I wait here for: "30" seconds
    When I that the customer "<customerId>" has NRD set to "<daysFromToday>" days from today based on their risk level

    Examples: TODO update customer_id
      | customerId                 | initialDaysFromToday | daysFromToday |
      | E935878CFE33F0489752A7EA60 | 365                  | 730           |

  @TC-030
  Scenario Outline: NRD recalculated after EDR alert massive closure
    Given I update the customer with ID "<customerId>" to have NRD set to "<initialDaysFromToday>" days from today
    And I increment endofday by one for default orgunit
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I save the current timestamp from the database
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/CDD/07-35/EDR_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    And I fetch and store active alert identifier for the customer "<customerId>"
    And I build massive closure feed and save it to
      | ./testFiles/CDD/07-35/UPDATE_ALERT_YYYYMMDD.txt |
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/CDD/07-35/UPDATE_ALERT_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    When I that the customer "<customerId>" has NRD set to "<daysFromToday>" days from today based on their risk level

    Examples: TODO update customer_id
      | customerId                 | initialDaysFromToday | daysFromToday |
      | E935878CFE33F0489752A7EA60 | 365                  | 730           |

    @TC-031
    Scenario Outline: CDD onboarding alert closure recalculates identifier
      Given I prepare onboarding message from the following files
        | envelope | <envelopeFile> |
        | payload  | <payloadFile>  |
      When I send the message to kafka
      Then I that the customer "<customerId>" has NRD set to "<daysFromToday>" days from today based on their risk level
      Examples: TODO - to be replaced with actual customer IDs
        | customerId                 | daysFromToday | envelopeFile                                   | payloadFile                                   |
        | 97B9C6E721CA3FA46FFD612AB4 | 365           | ./testFiles/IFS-RT/CDD/07-35/envelope_HI01.xml | ./testFiles/IFS-RT/CDD/07-35/payload_HI01.xml |

  @TC-032
  Scenario Outline: NRD is recalculated after batch rescore (customer data change)
    Given I update the customer with ID "<customerId>" to have NRD set to "<initialDaysFromToday>" days from today
    And I increment endofday by one for default orgunit
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I save the current timestamp from the database
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/CDD/07-35/resc_1st/CUSTOMERS_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    And I increment endofday by one for default orgunit
    When I read and store date from endofday file from BATCH server for default orgunit
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/CDD/07-35/resc_2nd/CUSTOMERS_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    Then I that the customer "<customerId>" has NRD set to "<daysFromToday>" days from today based on their risk level

    Examples: TODO update customer_id and verify expected NRD after rescore
      | customerId                 | initialDaysFromToday | daysFromToday |
      | E935878CFE33F0489752A7EA60 | 2555                 | 730           |

  @TC-033
  Scenario Outline: NRD is recalculated after manual rescore
    Given I update the customer with ID "<customerId>" to have NRD set to "<initialDaysFromToday>" days from today
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with id "<customerId>"
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I submit customer for rescore with "<rescoreReason>" reason on Customer Details Page
    And I navigate to "Audit Log" tab on Customer Details Page
    Then I assert that remembered comment is present on Audit Log list on Customer Details Page
    And I that the customer "<customerId>" has NRD set to "<daysFromToday>" days from today based on their risk level

    Examples: TODO update customer_id and expected NRD days based on new risk level after rescore
      | customerId                 | initialDaysFromToday | daysFromToday | rescoreReason    |
      | E935878CFE33F0489752A7EA60 | 730                  | 365           | Rescore required |

