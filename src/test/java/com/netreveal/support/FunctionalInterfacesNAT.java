package com.netreveal.support;

import org.apache.commons.lang3.StringUtils;
import org.openqa.selenium.WebElement;

public class FunctionalInterfacesNAT {

    public static boolean filterMainAndSpQaButtonsAllAlerts(WebElement n) {
        return filterButtonsBasedOnTitles(n, "open for qa", "wlm S&p");
    }

    public static boolean filterMainAndTfQaButtonsAllAlerts(WebElement n) {
        return filterButtonsBasedOnTitles(n, "open for qa", "wlm tf");
    }

    public static boolean filterMainAndSpLinkToNewCaseButtonsAllAlerts(WebElement n) {
        return filterButtonsBasedOnTitles(n, "sanction & pep screening", "link alert(s) to a new case");
    }

    private static boolean filterButtonsBasedOnTitles(WebElement n, String... titles) {
        for (String title : titles) {
            if (StringUtils.equalsIgnoreCase(n.getAttribute("title"), title)) {
                return true;
            }
        }
        return false;
    }
}
