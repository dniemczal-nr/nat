#mvn clean verify -Dtags="@DelegateTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@SendReminder
@Ignore

Feature:  Permissions - 176 - Tasks - Send Reminder

  Background:
    Given I open NetReveal Environment