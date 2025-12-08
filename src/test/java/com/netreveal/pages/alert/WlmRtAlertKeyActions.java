package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;

/**
 * This class is used to interact with the Alert Details page for Swift EIM Int alerts. It contains
 * Key action protocols :D
 */
public class WlmRtAlertKeyActions extends CommonNetRevealPage<WlmRtAlertKeyActions> {

    private static final Logger logger;
    private Utils utils;
    private static final Waits waits;
    private final String keyActionTemplate = "//form/div/div/a/span[text()='%s']/..";

    static {
        logger = LogManager.getLogger();
        waits = new Waits();
    }


    public static WlmRtAlertKeyActions initAlertDetailsManualPage() {
        return new WlmRtAlertKeyActions().get();
    }

    private WebElement locateKeyAction(String keyAction) {
        logger.debug("Locating key action: {}", keyAction);
        logger.debug("Key action template: {}", keyActionTemplate);
        logger.debug("Key action xpath: {}", keyActionTemplate.formatted(keyAction));
        try {
            waits.waitForSeconds("2");
        } catch (InterruptedException e) {
            System.out.println("Thread interrupted");
        }
        try {
            return driver.findElement(By.xpath(keyActionTemplate.formatted(keyAction)));
        } catch (NoSuchElementException e) {
            logger.error("Key action not found: {}", keyAction);
            return null;
        }
    }
    
    public void clickKeyAction(String keyAction) { 
        WebElement action = locateKeyAction(keyAction);
        if (action == null) {
            logger.error("Key action not found: {}", keyAction);
            return;
        }
        utils = new Utils();
        utils.clickUsingJavascript(action);
    }
}

