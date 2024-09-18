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
      # Issue with no option for logging out for fincen users. Commented until it's solved - SNBV8-1741
      #| fincensaradministrator    |
      #| fincensarapprover         |
      #| fincensarefiler           |
      #| fincensarinvestigator     |
      #| fincensarreviewer         |
      | frmsupervisor             |
      | opsinvestigator           |
      | opssupervisor             |
      | qareview                  |
      | samainvestigator          |
      | samasupervisor            |
      | sanctionivestigator       |
      | sanctionsupervisor        |
      | snbadmin                  |
      | ssuadmin                  |
      | sanpepinvestigator        |
      | sanpepseniorinvestigator  |
      | sanpepsupervisor          |
      | si                        |
      | ssuinvestigator           |
      | ssurecordmanager          |
      | recordmanager             |
      | ssusupervisor             |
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