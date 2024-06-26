@all
@smoke
@P2
@Smoke_AllAlertsPageValidation
Feature: Smoke - All Alerts Page validation

  Background:
    Given I open environment

    # Statuses

  @DNBPLATMIG-834
  @DNBPLATMIG-878
  @DNBPLATMIG-938
  Scenario: [DNBPLATMIG-548][DNBPLATMIG-717][DNBPLATMIG-577][DNBPLATMIG-791][DNBPLATMIG-834][DNBPLATMIG-878][DNBPLATMIG-938] Accessibility of active statuses
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    Then I see following values in dropdown field
      | VALUE                       | DROPDOWN FIELD NAME |
      | Awaiting Information        | STATUS_RESOURCE_KEY |
      | Block Requested             | STATUS_RESOURCE_KEY |
      | Information Received        | STATUS_RESOURCE_KEY |
      | Linked                      | STATUS_RESOURCE_KEY |
      | New                         | STATUS_RESOURCE_KEY |
      | Pending                     | STATUS_RESOURCE_KEY |
      | Reassigned for Dual Control | STATUS_RESOURCE_KEY |
      | Recommend To Accept         | STATUS_RESOURCE_KEY |
      | Recommend To Reject         | STATUS_RESOURCE_KEY |
      | Referred                    | STATUS_RESOURCE_KEY |
      | Reopened                    | STATUS_RESOURCE_KEY |
      | Review Completed            | STATUS_RESOURCE_KEY |
      | Review Requested            | STATUS_RESOURCE_KEY |
      | Triage                      | STATUS_RESOURCE_KEY |
      | Under Investigation         | STATUS_RESOURCE_KEY |
    And I logout from application

  @DNBPLATMIG-548
  @DNBPLATMIG-717
  @DNBPLATMIG-577
  @DNBPLATMIG-791
  @DNBPLATMIG-834
  @DNBPLATMIG-878
  @DNBPLATMIG-938
  Scenario: [DNBPLATMIG-548][DNBPLATMIG-717][DNBPLATMIG-577][DNBPLATMIG-791][DNBPLATMIG-834][DNBPLATMIG-878][DNBPLATMIG-938] Accessibility of inactive statuses
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Inactive" from dropdown list with name: "ACTIVE_FLAG"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Blocked                   | STATUS_RESOURCE_KEY |
      | Blocked - Not Reported    | STATUS_RESOURCE_KEY |
      | Closed - Accepted         | STATUS_RESOURCE_KEY |
      | Closed - Rejected         | STATUS_RESOURCE_KEY |
      | Closed by System          | STATUS_RESOURCE_KEY |
      | Confirmed                 | STATUS_RESOURCE_KEY |
      | Disproved                 | STATUS_RESOURCE_KEY |
      | Linked - Reported         | STATUS_RESOURCE_KEY |
      | Linked - Reported/Closed  | STATUS_RESOURCE_KEY |
      | Linked Closed             | STATUS_RESOURCE_KEY |
      | Linked Confirmed          | STATUS_RESOURCE_KEY |
      | Linked-Reported to Altinn | STATUS_RESOURCE_KEY |
      | Released                  | STATUS_RESOURCE_KEY |
      | Unlinked                  | STATUS_RESOURCE_KEY |
    And I logout from application

    # Org units

  @DNBPLATMIG-416
  Scenario: [DNBPLATMIG-416] Accessibility of orgunits
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I see following values in dropdown field
      | VALUE                   | DROPDOWN FIELD NAME |
      | USA LC                  | ORGUNIT_ID          |
      | Denmark LC              | ORGUNIT_ID          |
      | Norway Asset Management | ORGUNIT_ID          |
      | Norway Eiendom          | ORGUNIT_ID          |
      | Norway Livsforsikring   | ORGUNIT_ID          |
      | Singapore SME           | ORGUNIT_ID          |
      | WLM Denmark             | ORGUNIT_ID          |
    And I logout from application

    # Domains

  @DNBPLATMIG-2968
  Scenario: [DNBPLATMIG-2968] Test for Employee domain only
    When I log into application by login: "employee" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I see following values in dropdown field
      | VALUE                   | DROPDOWN FIELD NAME |
      | AML - Employee          | DOMAIN_ID           |
      | AML - External Employee | DOMAIN_ID           |
      | CDD - Employee          | DOMAIN_ID           |
      | ODD - Employee          | DOMAIN_ID           |
      | WLM - Employee          | DOMAIN_ID           |
    When I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I wait here for several seconds
    Then I see following values in dropdown field
      | VALUE          | DROPDOWN FIELD NAME |
      | WLM - Employee | DOMAIN_ID           |
    And I logout from application

  @DNBPLATMIG-2981
  Scenario Outline: [AC S3] Norinvest and Norcontrol user can see all WLM type in My Alert > watchlist view - <menuItem>
    When I log into application by login: "<user>" and password: "Password1"
    And I select menu option: "<menuItem>" to call screen
    And I select View with name: "Generic"
    And I maximise section: "<mainSection>"
    And I open section with text: "<section>" if it is not opened
    And I wait here for several seconds
    And I click button with label: "Clear"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | AML - External            | DOMAIN_ID           |
      | AML - Manual              | DOMAIN_ID           |
      | AML - Suspicious Activity | DOMAIN_ID           |
      | CDD - Customer Acceptance | DOMAIN_ID           |
      | CDD - ODD                 | DOMAIN_ID           |
      | WLM - Sanctions & PEP     | DOMAIN_ID           |
    And I do not see following values in list
      | VALUE                        | list NAME |
      | AML                          | DOMAIN_ID |
      | AML - Employee               | DOMAIN_ID |
      | AML - External Employee      | DOMAIN_ID |
      | CDD                          | DOMAIN_ID |
      | CDD - Employee               | DOMAIN_ID |
      | ODD                          | DOMAIN_ID |
      | ODD - Employee               | DOMAIN_ID |
      | WLM - Filtering Transactions | DOMAIN_ID |
      | WLM - Employee               | DOMAIN_ID |
      | WLM                          | DOMAIN_ID |
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I wait here for several seconds
    Then I see value: "WLM - Sanctions & PEP" in dropdown list with name: "DOMAIN_ID"
    But I do not see following values in list
      | VALUE                        | LIST NAME |
      | WLM - Filtering Transactions | DOMAIN_ID |
      | WLM - Employee               | DOMAIN_ID |
      | WLM                          | DOMAIN_ID |
    And I logout from application

    Examples:
      | user                           | menuItem                             | mainSection       | section                  |
      | dnb_norwegian_aml_investigator | My Work->My Alerts->My Active Alerts | Search My Alerts  | Core Attributes          |
      | dnb_norwegian_aml_controller   | My Work->My Alerts->My Active Alerts | Search My Alerts  | Core Attributes          |
      | dnb_ne_invest_control          | My Work->My Alerts->My Active Alerts | Search My Alerts  | Core Attributes          |
      | dnb_norwegian_aml_investigator | Group Work->All Alerts               | Search for Alerts | Supplementary Attributes |
      | dnb_norwegian_aml_controller   | Group Work->All Alerts               | Search for Alerts | Supplementary Attributes |
      | dnb_ne_invest_control          | Group Work->All Alerts               | Search for Alerts | Supplementary Attributes |

  @DNBPLATMIG-3429
    @DNBPLATMIG-988
    @DNBPLATMIG-2718
  Scenario Outline: [AC S7][DNBPLATMIG-3429][DNBPLATMIG-988][DNBPLATMIG-2718] Searching by top domain on All Alerts/My Active Alerts screens is not working - Watch List Manager view
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "<menuItem>" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I see following values in dropdown field
      | VALUE                        | DROPDOWN FIELD NAME |
      | WLM - Sanctions & PEP        | DOMAIN_ID           |
      | WLM - Filtering Transactions | DOMAIN_ID           |
      | WLM - Employee               | DOMAIN_ID           |
    But I do not see following values in list
      | VALUE                     | LIST NAME |
      | AML                       | DOMAIN_ID |
      | AML - External            | DOMAIN_ID |
      | AML - Manual              | DOMAIN_ID |
      | AML - Suspicious Activity | DOMAIN_ID |
      | AML - Employee            | DOMAIN_ID |
      | AML - External Employee   | DOMAIN_ID |
      | CDD                       | DOMAIN_ID |
      | CDD - Customer Acceptance | DOMAIN_ID |
      | CDD - ODD                 | DOMAIN_ID |
      | CDD - Employee            | DOMAIN_ID |
      | ODD                       | DOMAIN_ID |
      | ODD - Employee            | DOMAIN_ID |
      | WLM                       | DOMAIN_ID |
    And I logout from application

    Examples:
      | menuItem                             |
      | Group Work->All Alerts               |
      | My Work->My Alerts->My Active Alerts |

  @DNBPLATMIG-3429
    @DNBPLATMIG-988
    @DNBPLATMIG-2718
  Scenario Outline: [AC S7][DNBPLATMIG-3429][DNBPLATMIG-988][DNBPLATMIG-2718] Searching by top domain on All Alerts/My Active Alerts screens is not working - Generic view
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "<menuItem>" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "<sectionToOpen>" if it is not opened
    Then I see following values in dropdown field
      | VALUE                        | DROPDOWN FIELD NAME |
      | AML - External               | DOMAIN_ID           |
      | AML - Manual                 | DOMAIN_ID           |
      | AML - Suspicious Activity    | DOMAIN_ID           |
      | AML - Employee               | DOMAIN_ID           |
      | AML - External Employee      | DOMAIN_ID           |
      | CDD - Customer Acceptance    | DOMAIN_ID           |
      | CDD - Employee               | DOMAIN_ID           |
      | CDD - ODD                    | DOMAIN_ID           |
      | ODD - Employee               | DOMAIN_ID           |
      | WLM - Sanctions & PEP        | DOMAIN_ID           |
      | WLM - Filtering Transactions | DOMAIN_ID           |
      | WLM - Employee               | DOMAIN_ID           |
    But I do not see following values in list
      | VALUE | LIST NAME |
      | AML   | DOMAIN_ID |
      | CDD   | DOMAIN_ID |
      | ODD   | DOMAIN_ID |
      | WLM   | DOMAIN_ID |
    And I logout from application

    Examples:
      | menuItem                             | sectionToOpen            |
      | Group Work->All Alerts               | Supplementary Attributes |
      | My Work->My Alerts->My Active Alerts | Core Attributes          |

  @DNBPLATMIG-2883
  Scenario: WLM-Employee type/sub-type should be not visible for the user who does not have Employee group permission
    When I log into application by login: "wlm_no_batch" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I wait here for several seconds
    Then I see following values in dropdown field
      | VALUE                        | DROPDOWN FIELD NAME |
      | WLM - Filtering Transactions | DOMAIN_ID           |
      | WLM - Sanctions & PEP        | DOMAIN_ID           |
    And I logout from application