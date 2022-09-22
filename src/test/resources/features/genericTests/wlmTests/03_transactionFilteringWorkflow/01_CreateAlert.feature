##mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@Wlm
#@WlmAlerts
#@WlmTf
#@01_CreateAlert
#
#Feature: WLM - TF - 001 - Alert - Trigger the Alert by system using data from outside NR
#
#  Background:
#    Given I open NetReveal Environment
#    And I set connection with BATCH server
#    And I set SFTP Channel connection with BATCH server