package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

/**
 * This class is used to interact with the Alert Details page for Swift EIM Int alerts. It contains
 * Key action protocols :D
 */
public class WlmRtAlertKeyActions extends CommonNetRevealPage<WlmRtAlertKeyActions> {

    private static final Logger logger;
    private static final Utils utils;
    private static final Waits waits;
    private final String keyActionTemplate = "//form/div/div/a/span[text()='%s']/..";

    static {
        logger = LogManager.getLogger();
        utils = new Utils();
        waits = new Waits();
    }


    public static WlmRtAlertKeyActions initAlertDetailsManualPage() {
        return new WlmRtAlertKeyActions().get();
    }

    private WebElement locateKeyAction(String keyAction) {
        return driver.findElement(By.xpath(keyActionTemplate.formatted(keyAction)));
    }
    
    public void clickKeyAction(String keyAction) { 
        WebElement action = locateKeyAction(keyAction);
        try {
            action.click();
        } catch (Exception e) {
            logger.warn("Some exception thrown trying to click, trying using javascript");
            utils.clickUsingJavascript(action);
        }
    }

}

