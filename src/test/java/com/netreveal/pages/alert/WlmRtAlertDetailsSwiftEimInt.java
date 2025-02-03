package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;

import org.apache.logging.log4j.*;
import org.openqa.selenium.ElementClickInterceptedException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

/**
 * This class is used to interact with the Alert Details page for Swift EIM Int alerts. It contains
 * methods to interact with the page and get details of the alert. It is not subdivided into
 * sections, because BEAST is already structured this way.
 */
public class WlmRtAlertDetailsSwiftEimInt
        extends CommonNetRevealPage<WlmRtAlertDetailsSwiftEimInt> {

    private static final Logger logger;
    private static final Utils utils;
    private static final Waits waits;

    static {
        logger = LogManager.getLogger();
        utils = new Utils();
        waits = new Waits();
    }

    @FindBy(xpath = "//a[contains(text(), 'Alert Details')]")
    private WebElement alertDetailsHeaderLink;

    @FindBy(xpath = "//a[contains(text(), 'Alert Details')]/..")
    private WebElement alertDetailsHeaderListItem;

    @FindBy(xpath = "//input[@name='ASSIGNED_TO']/../span")
    private WebElement assignedToUserSpan;

    @FindBy(xpath = "//input[@name='ASSIGNED_BY']/../span")
    private WebElement assignedByUserSpan;

    @FindBy(xpath = "//input[@name='LAST_ACTION_USER']/../span")
    private WebElement lastUpdatedByUserSpan;

    public static WlmRtAlertDetailsSwiftEimInt initAlertDetailsManualPage() {
        return new WlmRtAlertDetailsSwiftEimInt().get();
    }

    public String getAssignedBy() {
        return getAlertDetailsField(assignedByUserSpan);
    }

    public String getAssignedTo() {
        return getAlertDetailsField(assignedToUserSpan);
    }

    public String getLastUpdatedBy() {
        return getAlertDetailsField(lastUpdatedByUserSpan);
    }

    private String getAlertDetailsField(WebElement field) {
        if (isAlertDetailsOpened()) {
            return field.getText();
        } else {
            openAlertDetails();
            return field.getText();
        }
    }

    private void openAlertDetails() {
        try {
            waits.waitForElementToBeClickableAndClick(alertDetailsHeaderLink);
        } catch (ElementClickInterceptedException e) {
            logger.info("ElementClickInterceptedException caught. Trying to click with JS.");
            utils.clickUsingJavascript(alertDetailsHeaderLink);
        }
    }

    private boolean isAlertDetailsOpened() {
        return alertDetailsHeaderListItem.getAttribute("class").contains("active");
    }
}
