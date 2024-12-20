#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_QueuingAndRouting" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_QueuingAndRouting
  # Epic
@MBV9-110
  # Zephyr test
@MBv9-1487

  # Launch after WLM regression - otherwise might be no alerts

Feature: Checking Queuing and Routing functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Adding expression
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Expressions"
    And I am creating expression using provided data on Manage Expression Page
      | field           | value            |
      | Expression Name | <expressionName> |
      | Description     | <description>    |
      | Entity          | <entity>         |
      | Field           | <field>          |
      | Operator Set    | Text Comparison  |
      | Operator        | <operator>       |
    And I am adding value "<value>" for the expression on Manage Expression Page
    And I click button Save on section Build Expression on Manage Expression Page
    Then I see value: "<field>" in field: "leField"
    And I see value: "<operator>" in field: "leOperator"
    And I see value: "<value>" in field: "leOperand"
    And I logout

    Examples:
      | user  | expressionName              | description         | field           | operator | value  | entity      |
      | admin | TAMBv9-1487_ExpressionAlert | Test auto MBv9-1487 | CustomerChannel | Equals   | DIRECT | WL SP Alert |
      | admin | TAMBv9-1487_ExpressionCase  | Test auto MBv9-1487 | Category        | Equals   | Cash   | Cases       |

  Scenario Outline: Veryfing values for Cases
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Expressions"
    And I am creating expression and opening add row popup without saving it on Manage Expression Page
      | field           | value            |
      | Expression Name | <expressionName> |
      | Description     | <description>    |
      | Entity          | <entity>         |
      | Field           | <field>          |
      | Operator Set    | Text Comparison  |
      | Operator        | <operator>       |
    Then I see following values in dropdown field
      | VALUE               | DROPDOWN FIELD NAME |
      | Case Age            | EXPR_FIELD_ID       |
      | Case Reason         | EXPR_FIELD_ID       |
      | Category            | EXPR_FIELD_ID       |
      | Created On          | EXPR_FIELD_ID       |
      | Due Date            | EXPR_FIELD_ID       |
      | Last Updated        | EXPR_FIELD_ID       |
      | Number of Customers | EXPR_FIELD_ID       |
      | Risk                | EXPR_FIELD_ID       |
      | Status              | EXPR_FIELD_ID       |
      | Type/Sub-Type       | EXPR_FIELD_ID       |
    When I click button with label: "Cancel" in popup section
    And I logout

    Examples:
      | user  | expressionName                          | description         | field    | operator | entity |
      | admin | TAMBv9-1487_ExpressionCaseCategoryValid | Test auto MBv9-1487 | Category | Equals   | Cases  |

  Scenario Outline: Veryfing if expression is visible for Queue
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Queues"
    And I am creating new queue using provided data on Manage Queues Page
      | field         | value            |
      | Queue Name    | <queueName>      |
      | Description   | <description>    |
      | Entity        | WL SP Alert      |
      | Type/Sub-Type | Sanctions & PEP  |
      | Expression    | <expressionName> |
    Then I see value: "<field>" in field: "leField"
    And I see value: "<operator>" in field: "leOperator"
    And I see value: "<value>" in field: "leOperand"
    And I logout

    Examples:
      | user  | queueName         | description         | expressionName              | field           | operator | value  |
      | admin | TAMBv9-1487_Queue | Test auto MBv9-1487 | TAMBv9-1487_ExpressionAlert | CustomerChannel | Equals   | DIRECT |

  Scenario Outline: Veryfing if expression is visible for subscribers
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I enter value: "<userName>" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_wqr_list_user_name_field" in section name: "Matching Users"
    And I select checkbox with queue name: "<queueName>" on Manage Subscribers Page
    And I click button with label: "Subscribe"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next SP Alert"
    Then I see page with title: "WLM Sanctions and PEP Alert"
    And I logout

    Examples:
      | user  | userName    | queueName         |
      | admin | System User | TAMBv9-1487_Queue |

    @test
  Scenario Outline: Rule Management
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Workflow Rules"
    And I enter value: "<ruleName>" to text field: "RULE_NAME"
    And I click button with label: "Search"
    And I click icon button with hint: "Run Rule Now"
    And I click button with label: "YES" in popup section
    And I am getting log message args for running rule with name "<ruleName>" for today
    Then I assert that rule was executed successfully
    And I logout

    Examples:
      | user  | ruleName                         |
      | admin | WFRule - Close Hibernated Alerts |

  @PostTestAction
  Scenario Outline: Removing queue
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Queues"
    And I enter value: "<queueName>" to text field: "QUEUE_NAME"
    And I select value: "WL SP Alert" from dropdown list with name: "CM_ENTITY_ID"
    And I click button with label: "Search"
    And I click icon button with hint: "Delete"
    And I click button with label: "Yes" in popup section
    Then I see success containing message: "CFG-10058 - Action completed successfully."
    And I assert that there are no rows on Manage Queues Page
    And I logout

    Examples:
      | user  | queueName         |
      | admin | TAMBv9-1487_Queue |

  @PostTestAction
  Scenario Outline: Removing expression
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Expressions"
    And I enter value: "<expressionName>" to text field: "NAME"
    And I click button with label: "Search"
    And I click icon button with hint: "Delete"
    And I click button with label: "Yes" in popup section
    Then I assert that there are no rows on Manage Expression Page
    And I logout

    Examples:
      | user  | expressionName                          |
      | admin | TAMBv9-1487_ExpressionAlert             |
      | admin | TAMBv9-1487_ExpressionCase              |
      | admin | TAMBv9-1487_ExpressionCaseCategoryValid |

  @PostTestAction
  Scenario Outline: Making sure that queue is not visible for subscriber
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I enter value: "<userName>" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_wqr_list_user_name_field" in section name: "Matching Users"
    Then I do not see link with text: "<queueName>"
    Examples:
      | user  | userName    | queueName         |
      | admin | System User | TAMBv9-1487_Queue |