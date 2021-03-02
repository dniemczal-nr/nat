#mvn clean verify -Dtags="@AXAGC-1563" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-685" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@AXAGC-1563

Feature: To check if AML alerts for AMM users can perform actions on Content Tab

  Background:
    Given I open NetReveal Environment

  @AXAGC-1563
  Scenario Outline: To check if AML alerts for <USER> can attach documents
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And  I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | AML        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "New" on Alert Details page
    When I navigate to "Content" tab on Alert Details Page
    And I navigate to "Attached Files" Tab in Content Tab on Alert Details Page
    And I attach document on Alert Details Page
    Then I assert that there is no error message on Common NetReveal page
    And I log out

    Examples:
      | USER                             |
      | test_aml_alert_supervisor        |
      | test_aml_entity_alert_supervisor |

  @AXAGC-1589
  Scenario Outline: To check if AML alerts for <USER> can add notes
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And  I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | AML        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "New" on Alert Details page
    When I navigate to "Content" tab on Alert Details Page
    And I navigate to "Notes" Tab in Content Tab on Alert Details Page
    And I add notes on Alert Details Page
    Then I assert that there is no error message on Common NetReveal page
    And I log out

    Examples:
      | USER                             |
      | test_aml_alert_supervisor        |
      | test_aml_entity_alert_supervisor |

  @AXAGC-1589
  Scenario Outline: To check if AML alerts for <USER> can send email
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And  I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | AML        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "New" on Alert Details page
    When I navigate to "Content" tab on Alert Details Page
    And I navigate to "Email" Tab in Content Tab on Alert Details Page
    And I send email on Alert Details Page
    Then I assert that there is no error message on Common NetReveal page
    And I log out

    Examples:
      | USER                             |
      | test_aml_alert_supervisor        |
      | test_aml_entity_alert_supervisor |


  @AXAGC-1589
  Scenario Outline: To check if AML alerts for <USER> can see Commentary tab
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And  I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value      |
      | Date From       | 01/10/2009 |
      | Type/Sub-Type   | AML        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    And I assert that status of the alert is "New" on Alert Details page
    When I navigate to "Content" tab on Alert Details Page
    And I navigate to "Commentary" Tab in Content Tab on Alert Details Page
    Then I assert that there is no error message on Common NetReveal page
    And I log out

    Examples:
      | USER                             |
      | test_aml_alert_supervisor        |
      | test_aml_entity_alert_supervisor |