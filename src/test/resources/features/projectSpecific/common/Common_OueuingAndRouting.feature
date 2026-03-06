@all
@common
@P2
@QueuingAndRouting

Feature: [COMMON][P2][DNBPLATMIG-4625] Common - Oueuing and Routing

  Background:
    Given I open environment

  @DNBPLATMIG-4625_1
  Scenario Outline: Manage Queues
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Queuing and Routing->Manage Queues" to call screen
    Then I see page with title: "Manage Queues"
    When I select value: "WL_Trx_Alert" from dropdown list with name: "CM_ENTITY_ID"
    And I click button with label: "Search"
    And I click on link with text: "<text>"
    Then I see page with title: "Queue Definition : <text>"
    And I validate values from define sort order on Queue Definition Page
      | ROW | DROPDOWN ID        | EXPECTED VALUE  |
      | 1   | CM_ENTITY_FIELD_ID | EventDate       |
      | 1   | SORT_DIRECTION     | Ascending       |
      | 2   | CM_ENTITY_FIELD_ID | Alert Status    |
      | 2   | SORT_DIRECTION     | Ascending       |
      | 3   | CM_ENTITY_FIELD_ID | TxnAmount       |
      | 3   | SORT_DIRECTION     | Ascending       |
      | 4   | CM_ENTITY_FIELD_ID | TxnCountry      |
      | 4   | SORT_DIRECTION     | Ascending       |
      | 5   | CM_ENTITY_FIELD_ID | TxnCurrency     |
      | 5   | SORT_DIRECTION     | Ascending       |
      | 6   | CM_ENTITY_FIELD_ID | TxnCutoffTime   |
      | 6   | SORT_DIRECTION     | Ascending       |
      | 7   | CM_ENTITY_FIELD_ID | DataSourceName  |
      | 7   | SORT_DIRECTION     | Ascending       |
      | 8   | CM_ENTITY_FIELD_ID | TxnCheckName    |
      | 8   | SORT_DIRECTION     | Ascending       |
      | 9   | CM_ENTITY_FIELD_ID | TxnDirection    |
      | 9   | SORT_DIRECTION     | Ascending       |
      | 10  | CM_ENTITY_FIELD_ID | TxnOtherCountry |
      | 10  | SORT_DIRECTION     | Ascending       |
      | 11  | CM_ENTITY_FIELD_ID | TxnRegNo        |
      | 11  | SORT_DIRECTION     | Ascending       |

    Examples:
      | text            |
      | DNBPLATMIG-4625 |

  @DNBPLATMIG-4625_2
  Scenario Outline: Manage Expressions
    When I log into application by login: "<user>" and password: "password"
    And I select menu option: "Administration->Queuing and Routing->Manage Expressions" to call screen
    Then I see page with title: "Manage Expressions"
    When I click button with label: "Add new expression" in section name: "Matching Expressions"
    And I enter random value to text field: "NAME" in popup section
    And I select value: "cmentity.WL_Trx_Alert.resource-key" from dropdown list with name: "CASE_MANAGEMENT_ENTITY_ID" in popup section
    And I click button with label: "Save" in popup section
    Then I see page with title: "Edit Logical Expression"
    When I click icon button with hint: "Add Row"
    Then I see following values in dropdown field
      | VALUE           | DROPDOWN FIELD NAME |
      | Alert Status    | EXPR_FIELD_ID       |
      | DataSourceName  | EXPR_FIELD_ID       |
      | EventDate       | EXPR_FIELD_ID       |
      | TxnAmount       | EXPR_FIELD_ID       |
      | TxnCheckName    | EXPR_FIELD_ID       |
      | TxnCountry      | EXPR_FIELD_ID       |
      | TxnCurrency     | EXPR_FIELD_ID       |
      | TxnOtherCountry | EXPR_FIELD_ID       |
      | TxnRegNo        | EXPR_FIELD_ID       |
      | TxnDirection    | EXPR_FIELD_ID       |
      | TxnCutoffTime   | EXPR_FIELD_ID       |
    And I click button with label: "Cancel" in popup section

    Examples:
      | user  |
      | admin |

  @DNBPLATMIG-4625_3
  Scenario Outline: Permissions: <user>, <option>
    When I log into application by login: "<user>" and password: "Password1"
    And I create user with login: "<user>", firstName: "Queue", lastName: "Manager", password: "Password1", groups: "Prg-NR_Denmark_ManageQueues-DNB|Prg-NR_Finland_ManageQueues-DNB|Prg-NR_Germany_ManageQueues-DNB|Prg-NR_Norway_ManageQueues-DNB|Prg-NR_Shanghai_ManageQueues-DNB|Prg-NR_Singapore_ManageQueues-DNB|Prg-NR_Sweden_ManageQueues-DNB|Prg-NR_UK_ManageQueues-DNB|Prg-NR_USA_ManageQueues-DNB" if I can't login
    Then I see menu option: "<option>"

    Examples:
      | user             | option                                                     |
      # Commented options need to be imported to the environment
      #| queue_manager    | Administration->Queuing and Routing->Manage Workflow Rules |
      #| queue_manager    | Administration->Queuing and Routing->Manage Expressions    |
      | queue_manager    | Administration->Queuing and Routing->Import Configuration  |
      | queue_manager    | Administration->Queuing and Routing->Export Configuration  |
      | queue_manager    | Administration->Queuing and Routing->Reload Configuration  |
      #| queue_subscriber | Administration->Queuing and Routing->Manage Subscribers    |
