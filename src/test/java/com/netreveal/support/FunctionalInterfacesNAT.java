package com.netreveal.support;

import org.apache.commons.lang3.StringUtils;
import org.openqa.selenium.WebElement;

public class FunctionalInterfacesNAT {

    public static boolean filterMainAndSpQaButtonsAllAlerts(WebElement n) {
        String title = n.getAttribute("title");
        boolean main = StringUtils.equalsIgnoreCase(title, "open for qa");
        boolean sanctions = StringUtils.equalsIgnoreCase(title, "wlm s&p qa");
        return main | sanctions;
    }
}
