#mvn clean verify -Dtags="@CloseAutomatedAlertLinkedToACaseAtLevel2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CloseAutomatedAlertLinkedToACaseAtLevel2
@BGL
@P0

Feature: Close an alert (CA - Non sensitive)
  Description: Smoke Tests P0


  Background:
    Given I open NetReveal Environment