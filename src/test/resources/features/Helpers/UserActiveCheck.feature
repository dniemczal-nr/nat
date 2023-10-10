#mvn clean verify -Dtags="@TroubledUsersActivityCheck" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.155 -Dapplication.port=9090 -DisCurrentIterationDelta=true -DcurrentIterationNumber=44

@Sanity4-2
@TroubledUsersActivityCheck


Feature: Check if the user is active

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if the user is active

    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    Then I open menu item: "Administration->Authentication->Users"
    Then I check if the "<User>" is active

    Examples:
      | User Role | User                       |
      | admin     | qa_l1_css_investigator     |
      | admin     | qa_aml_investigator_role   |
      | admin     | qa_wlm_user_administration |
      | admin     | qa_wf_l1_investigator      |