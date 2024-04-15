@all
@common_Prerequirements

  # Feature file dedicated for sending messages related to package Common. Sometimes there is a test fail,
  # because application doesn't process message before next scenario starts. This feature file's goal is preventing
  # such situations

Feature: Common - prerequirements

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @common_dbUpdate
  Scenario Outline: Running db update
    When I run DB update from file: "<fileName>"

    Examples:
      | fileName            |
      | DNBPLATMIG-5622.sql |

  @common_sendMessage
  Scenario Outline: Sending messages
    When I send "<number>" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | number | fileName                  |
      # CustId: DNBPLATMIG5381
      | 1      | DNBPLATMIG-5381.xml       |
      # Relevant WLM - Filtering Transaction alerts
      | 20     | DNBPLATMIG-5546.xml       |
      # Alerts with SLA
      | 1      | DNBPLATMIG-5381_2.xml     |
      | 1      | DNBPLATMIG-5381_3.xml     |
      | 1      | DNBPLATMIG-5381_Test3.xml |

  @common_CreateCase
  Scenario Outline: Create case
    When I log into application by login: "<user>" and password: "<password>"
    And I create new Case with alternate identifier: "<altID>", type: "<type>", organizationUnit: "<orgUnit>"
    And I logout from application

    Examples:
      | user                           | password  | altID              | type                      | orgUnit        |
      | dnb_aml_analyst                | Password1 | DNBPLATMIG-5622    | AML - Suspicious Activity | Norway PB      |
      | admin                          | password  | DNBPLATMIG-3136-1  | AML - Employee            | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-2  | CDD - Customer Acceptance | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-3  | WLM - Employee            | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-4  | CDD - Employee            | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-5  | WLM - Sanctions & PEP     | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-6  | AML - Suspicious Activity | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-7  | CDD - Employee            | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-8  | WLM - Sanctions & PEP     | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-9  | CDD - Customer Acceptance | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-10 | WLM - Employee            | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-11 | AML - Manual              | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-12 | CDD - Customer Acceptance | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-13 | WLM - Employee            | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-14 | AML - Employee            | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-15 | CDD - Employee            | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3136-16 | WLM - Sanctions & PEP     | Norway Eiendom |
      | user_case_all_dom              | Password1 | DNBPLATMIG-3197    | AML - Manual              | Norway LC      |
      | admin                          | password  | DNBPLATMIG-3006-1  | AML - Suspicious Activity | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3006-2  | CDD - Customer Acceptance | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3006-3  | CDD - ODD                 | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3006-4  | WLM - Sanctions & PEP     | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3006-5  | AML - External Employee   | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3006-6  | CDD - Employee            | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3006-7  | WLM - Employee            | Norway Eiendom |
      | wlm_case                       | Password1 | DNBPLATMIG-1651-1  | WLM - Sanctions & PEP     | Norway Eiendom |
      | wlm_case                       | Password1 | DNBPLATMIG-1651-2  | CDD - ODD                 | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3002    | AML - Manual              | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-576-1   | AML                       | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-576-2   | CDD - ODD                 | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-576-3   | WLM                       | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-4332    | AML - Manual              | Bank           |

  @common_CreateAlert
  Scenario Outline: Create alert
    When I log into application by login: "<user>" and password: "<password>"
    And I create new Alert with alertDescription: "<description>", type: "<type>", organizationUnit: "<orgUnit>", score: "99"
    And I logout from application

    Examples:
      | user  | password | description        | type                      | orgUnit        |
      | admin | password | DNBPLATMIG-1762    | AML - Suspicious Activity | Norway Eiendom |
      | admin | password | DNBPLATMIG-3174-1  | AML - Employee            | Norway Eiendom |
      | admin | password | DNBPLATMIG-3174-2  | AML - Suspicious Activity | Norway Eiendom |
      | admin | password | DNBPLATMIG-3174-3  | AML - Manual              | Norway Eiendom |
      | admin | password | DNBPLATMIG-3136-1  | AML - Employee            | Norway Eiendom |
      | admin | password | DNBPLATMIG-3136-2  | AML - Employee            | Norway Eiendom |
      | admin | password | DNBPLATMIG-3136-3  | AML - Suspicious Activity | Norway LC      |
      | admin | password | DNBPLATMIG-3136-4  | AML - Manual              | Norway LC      |
      | admin | password | DNBPLATMIG-3136-5  | AML - Employee            | Norway Eiendom |
      | admin | password | DNBPLATMIG-3136-6  | AML - Employee            | Norway Eiendom |
      | admin | password | DNBPLATMIG-3136-7  | AML - Manual              | Norway LC      |
      | admin | password | DNBPLATMIG-3136-8  | AML - Suspicious Activity | Norway LC      |
      | admin | password | DNBPLATMIG-3136-9  | AML - Suspicious Activity | Norway Eiendom |
      | admin | password | DNBPLATMIG-3136-10 | AML - Employee            | Norway Eiendom |
      | admin | password | DNBPLATMIG-3136-11 | AML - Manual              | Norway LC      |
      | admin | password | DNBPLATMIG-3136-12 | AML - Employee            | Norway Eiendom |
      | admin | password | DNBPLATMIG-3136-13 | AML - Manual              | Norway LC      |
      | admin | password | DNBPLATMIG-3136-14 | AML - Suspicious Activity | Norway Eiendom |
      | admin | password | DNBPLATMIG-3136-15 | AML - Employee            | Norway Eiendom |
      | admin | password | DNBPLATMIG-3136-16 | AML - Manual              | Norway LC      |