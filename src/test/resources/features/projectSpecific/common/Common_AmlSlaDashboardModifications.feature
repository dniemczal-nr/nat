@all
#@common
@P2
@Common_AmlSlaDashboardModifications

Feature: [DNBPLATMIG-5381] AML SLA Dashboard modifications

  Background:
    Given I open environment

    # msg sent in prerequirements

    # WORK IN PROGRESS

  @DNBPLATMIG-5381
  Scenario Outline:  Sending message
    When I log into application by login: "<user>" and password: "<password>"
    Examples:
      | user  | password |
      | admin | password |

