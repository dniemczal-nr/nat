#clean verify "-Dcucumber.filter.tags=@ISPT3_branch_HO_01_background_01_07 and not @ignore" -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=rt-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dheadless -Diso.output.queue.1=QLTNNF0.DATAGRAM.GWO.ISOBOUI1 -Diso.input.queue=DATAGRAM.TNE.ISOINPUT
@T3Background
@ISPT3_branch_HO_01_background
@ISPT3_branch_HO_01_background_01_07

Feature: 01 Background - 07 - Send ISP JSON messages and validate processing results

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Send multiple ISP JSON messages from different files

    When I send ISP JSON messages from file "<filename>"
    Then responses should have status 200
    And responses should have code HIT
    And responses should have valid trxId
    And responses should contain correct WLM-PROCESS


    Examples:
      | filename                              |
      | ISP_files/ip2p_json.txt               |
      | ISP_files/western_union_json.txt      |
