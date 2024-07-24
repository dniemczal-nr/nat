#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=
#snb_qa1 -Dcucumber.filter.tags=@SNBv8_NetRevealLoginWithSanity

@SNBv8_NetRevealLoginWithSanity

Feature: NetReveal login permission procedure tests per user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal login and logout test for user: "<user>"
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    @SNBv8_Sanity
    Examples:
      | user  |
      | admin |

    @SNBv8_NetRevealLogin
    Examples:
      | user                      |
      | amlfincen                 |
      | amlinvestigator           |
      | amloptimization           |
      | amloptimizationanalyst    |
      | amloptimizationsupervisor |
      | amlreportadmin            |
      | amlsainvestigator         |
      | amlsascenariomanager      |
      | amlsasupervisor           |
      | amlscenariomanager        |
      | amlsupervisor             |
      | amlsupervisor             |
      | cbinvestigator            |
      | cbscenariomanager         |
      | cbsupervisor              |
      | cdd-wlm                   |
      | cddadmin                  |
      | cddinvestigator           |
      | cddsupervisor             |
      | config                    |
      | ctralertinvestigator      |
      | ctrauditor                |
      | ctrefiler                 |
      | ctrreportadmin            |
      | ctrscenariomanager        |
      | ctrsupervisor             |
      | doepcaseinvestigator      |
      | fincensaradministrator    |
      | fincensarapprover         |
      | fincensarefiler           |
      | fincensarinvestigator     |
      | fincensarreviewer         |
      | frmsupervisor             |
      | opsinvestigator           |
      | ag_opssupervisor          |
      | qareview                  |
      | recordmanager             |
      | samainvestigator          |
      | samasupervisor            |
      | sanctinvestigator         |
      | sanctsupervisor           |
      | sanpepinvestigator        |
      | sanpepseniorinvestigator  |
      | sanpepsupervisor          |
      | sarefiler                 |
      | sarinvestigator           |
      | sarsupervisor             |
      | si                        |
      | snbadmin                  |
      | ssuadmin                  |
      | ssuinvestigator           |
      | ssurecordmanager          |
      | ssusupervisor             |
      | supervisor                |
      | tfinvestigator            |
      | tfseniorinvestigator      |
      | tfsupervisor              |
      | wfapprover                |
      | wlmadministrator          |
      | wlminvestigator           |
      | wlmlistadmin              |
      | wlmqareview               |
      | wlmreportadmin            |
      | wlmsupervisor             |
      | wlmtestuser               |
      | wlmvalidation             |