#clean verify -Dcucumber.filter.tags=@02WLMSP -Dbrowser=chrome -Dapplication.environment=QA4 -Dapplication.hostname=ui-lb.qa4.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspWlmSP
@02WLMSP

Feature: 02 WLM Import Internal lists

  Scenario Outline: WLM S&P 03 - I upload internal watchlists
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I copy file "<ListFile>" into remote directory "<RemoteDirectory>"
    And I copy file "<FlagFile>" into remote directory "<RemoteDirectory>"

    Examples:
      | ListFile                                                                    | RemoteDirectory                                                                          | FlagFile                                                                         |
      | ./testFiles/isp/wlmsp/internalLists/InternalCFT.txt                         | /opt/netreveal_batch/conf/wlm/listImport/Internal List CFT@default                       | ./testFiles/isp/wlmsp/internalLists/InternalCFT.txt.flag                         |
      | ./testFiles/isp/wlmsp/internalLists/ISPSLOBadGuys.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ISP SLO Bad Guys@default                        | ./testFiles/isp/wlmsp/internalLists/ISPSLOBadGuys.txt.flag                       |
      | ./testFiles/isp/wlmsp/internalLists/PBZGroupSAR.txt                         | /opt/netreveal_batch/conf/wlm/listImport/PBZ Group SAR@default                           | ./testFiles/isp/wlmsp/internalLists/PBZGroupSAR.txt.flag                         |
      | ./testFiles/isp/wlmsp/internalLists/frozen.txt                              | /opt/netreveal_batch/conf/wlm/listImport/EU Frozen@default                               | ./testFiles/isp/wlmsp/internalLists/frozen.txt.flag                              |
      | ./testFiles/isp/wlmsp/internalLists/note18.txt                              | /opt/netreveal_batch/conf/wlm/listImport/List of subjects with Note 18@default           | ./testFiles/isp/wlmsp/internalLists/note18.txt.flag                              |
      | ./testFiles/isp/wlmsp/internalLists/BadGuysallIntesaSanpaoloFP.txt          | /opt/netreveal_batch/conf/wlm/listImport/Bad Guys all IntesaSanpaolo FP@default          | ./testFiles/isp/wlmsp/internalLists/BadGuysallIntesaSanpaoloFP.txt.flag          |
      | ./testFiles/isp/wlmsp/internalLists/BIBBadGuys.txt                          | /opt/netreveal_batch/conf/wlm/listImport/BIB Bad Guys@default                            | ./testFiles/isp/wlmsp/internalLists/BIBBadGuys.txt.flag                          |
      | ./testFiles/isp/wlmsp/internalLists/BIBInternalList.txt                     | /opt/netreveal_batch/conf/wlm/listImport/BIB Internal List@default                       | ./testFiles/isp/wlmsp/internalLists/BIBInternalList.txt.flag                     |
      | ./testFiles/isp/wlmsp/internalLists/BIBListofDesignatedPersons.txt          | /opt/netreveal_batch/conf/wlm/listImport/BIB List of Designated Persons@default          | ./testFiles/isp/wlmsp/internalLists/BIBListofDesignatedPersons.txt.flag          |
      | ./testFiles/isp/wlmsp/internalLists/BIBShellAddresses.txt                   | /opt/netreveal_batch/conf/wlm/listImport/BIB Shell Addresses@default                     | ./testFiles/isp/wlmsp/internalLists/BIBShellAddresses.txt.flag                   |
      | ./testFiles/isp/wlmsp/internalLists/CIBBadGuys.txt                          | /opt/netreveal_batch/conf/wlm/listImport/CIB Bad Guys@default                            | ./testFiles/isp/wlmsp/internalLists/CIBBadGuys.txt.flag                          |
      | ./testFiles/isp/wlmsp/internalLists/ISPROBNREntitaticurisclist.txt          | /opt/netreveal_batch/conf/wlm/listImport/ISPRO BNR - Entitati cu risc list@default       | ./testFiles/isp/wlmsp/internalLists/ISPROBNREntitaticurisclist.txt.flag          |
      | ./testFiles/isp/wlmsp/internalLists/ISPROBadGuys.txt                        | /opt/netreveal_batch/conf/wlm/listImport/ISPRO Bad Guys@default                          | ./testFiles/isp/wlmsp/internalLists/ISPROBadGuys.txt.flag                        |
      | ./testFiles/isp/wlmsp/internalLists/ISPROClientiRiscRidicat.txt             | /opt/netreveal_batch/conf/wlm/listImport/ISPRO Clienti Risc Ridicat@default              | ./testFiles/isp/wlmsp/internalLists/ISPROClientiRiscRidicat.txt.flag             |
      | ./testFiles/isp/wlmsp/internalLists/ISPROGreyList.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ISPRO Grey List@default                         | ./testFiles/isp/wlmsp/internalLists/ISPROGreyList.txt.flag                       |
      | ./testFiles/isp/wlmsp/internalLists/ISPROInternallistInformatiiNegative.txt | /opt/netreveal_batch/conf/wlm/listImport/ISPRO Internal list Informatii Negative@default | ./testFiles/isp/wlmsp/internalLists/ISPROInternallistInformatiiNegative.txt.flag |
      | ./testFiles/isp/wlmsp/internalLists/ISPROWatchList.txt                      | /opt/netreveal_batch/conf/wlm/listImport/ISPRO Watch List@default                        | ./testFiles/isp/wlmsp/internalLists/ISPROWatchList.txt.flag                      |

  Scenario Outline: I wait for the import state to change and assert there were no errors
    When I wait to have "<ListName>" imported within last two hours for "900" seconds at maximum

    Examples:
      | ListName                                |
      | Bad Guys all IntesaSanpaolo FP          |
      | Internal List CFT                       |
      | PBZ Group SAR                           |
      | List of subjects with Note 18           |
      | EU Frozen                               |
      | ISP SLO Bad Guys                        |
      | ISPRO Bad Guys                          |
      | BIB Bad Guys                            |
      | CIB Bad Guys                            |
      | ISPRO Clienti Risc Ridicat              |
      | ISPRO Internal list Informatii Negative |
      | ISPRO Watch List                        |
      | ISPRO Grey List                         |
      | BIB Internal List                       |
      | BIB List of Designated Persons          |
      | ISPRO BNR - Entitati cu risc list       |
      | BIB Shell Addresses                     |
