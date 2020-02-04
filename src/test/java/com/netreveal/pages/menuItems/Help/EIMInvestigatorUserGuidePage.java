package com.netreveal.pages.menuItems.Help;

import com.netreveal.pages.CommonNetRevealPage;

import java.util.ArrayList;

public class EIMInvestigatorUserGuidePage extends CommonNetRevealPage<EIMInvestigatorUserGuidePage> {
    public static EIMInvestigatorUserGuidePage initEIMInvestigatorUserGuidePage() {
        return new EIMInvestigatorUserGuidePage().get();
    }

    public boolean isPdfInUrl() {
        ArrayList<String> tabs2 = new ArrayList<String>(driver.getWindowHandles());
        driver.switchTo().window(tabs2.get(1));
        String getURL = driver.getCurrentUrl();
        boolean isPdfInUrl = getURL.contains("EIM%20Investigator%20UI%20Guide%20APPS%205.0.pdf");
        driver.close();
        driver.switchTo().window(tabs2.get(0));
        return isPdfInUrl;
    }
}