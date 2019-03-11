package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.MainMenuPage;

public class AllAlertsPage extends CommonNetRevealPage {

    public static AllAlertsPage initAllAlertsPage() {
        MainMenuPage mainMenuPage = new MainMenuPage();
        mainMenuPage.goToPage("Group Work->All Alerts");
        return new AllAlertsPage();
    }
}
