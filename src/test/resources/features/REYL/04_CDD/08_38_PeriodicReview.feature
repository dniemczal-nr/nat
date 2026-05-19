#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-38 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_CDD
@ISPREYLGEP-38
@ignore

Feature: 08 CDD - 38 - Periodic Review

  # Review period mapping by risk level:
  # High -> 365, Medium-High -> 730, Medium-Low -> 1460, Low -> 2555

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NRD expiry triggers periodic review and recalculates NRD from risk level
    When I update next review date to past for customer "<customerId>"
    Given I save the current timestamp from the database
    And I wait for the batch job "NRD_EXPIRY_JOB" to run
    Then customer "<customerId>" has NRD based on risk level "<riskLevel>"

    Examples: TODO replace with stable customers for each risk level
      | customerId                 | riskLevel   |
      | EEB0B7F9B0177DC3F0309D265D | Low         |
      | A7443E5727958EFEA32B163E5A | Medium-Low  |
      | C2C5E9923720E63BB537F66B70 | Medium-High |
      | E935878CFE33F0489752A7EA60 | High        |

  Scenario Outline: Triggered customer gets To_be_reviewed set to Y when linked via AML-relevant role
    Given I link customer "<customerId>" to mandate "<mandateId>" with CCS role "AML_ROLE"
    When I update next review date to past for customer "<customerId>"
    And I save the current timestamp from the database
    And I wait for the batch job "NRD_EXPIRY_JOB" to run
    Then I verify the to be reviewed flag is "Y" for customer "<customerId>"

    Examples: TODO replace with dedicated AML-relevant customer/mandate pairs
      | customerId                 | mandateId                  |
      | E935878CFE33F0489752A7EA60 | MANDATE_PERIODIC_REVIEW_01 |

  Scenario Outline: Customers linked to the same mandate are linked to generated alert
    When I update next review date to past for customer "<triggerCustomerId>"
    Given I save the current timestamp from the database
    And I wait for the batch job "NRD_EXPIRY_JOB" to run
    Then all customers linked to mandate "<mandateId>" are linked to the alert

    Examples: TODO align trigger customer with mandate in seeded data
      | triggerCustomerId          | mandateId                  |
      | E935878CFE33F0489752A7EA60 | MANDATE_PERIODIC_REVIEW_01 |

  Scenario Outline: Co-linked customers expiring within 12 months are marked for review
    Given I update the customer with ID "<linkedCustomerId>" to have NRD set to "<linkedNrdDays>" days from today
    When I update next review date to past for customer "<triggerCustomerId>"
    And I save the current timestamp from the database
    And I wait for the batch job "NRD_EXPIRY_JOB" to run
    Then I verify the to be reviewed flag is "<expectedFlag>" for customer "<linkedCustomerId>"

    Examples: TODO replace with customers linked to the same mandate as trigger customer
      | triggerCustomerId          | linkedCustomerId           | linkedNrdDays | expectedFlag |
      | E935878CFE33F0489752A7EA60 | C2C5E9923720E63BB537F66B70 | 300           | Y            |
      | E935878CFE33F0489752A7EA60 | A7443E5727958EFEA32B163E5A | 500           | N            |
