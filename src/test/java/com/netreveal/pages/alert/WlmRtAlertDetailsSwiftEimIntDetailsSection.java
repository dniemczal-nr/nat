package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

/**
 * This class is used to interact with the Alert Details page for Swift EIM Int alerts. It contains
 * methods to interact with the page and get details of the alert. It is not subdivided into
 * sections, because BEAST is already structured this way.
 */
public class WlmRtAlertDetailsSwiftEimIntDetailsSection
        extends CommonNetRevealPage<WlmRtAlertDetailsSwiftEimIntDetailsSection> {


    private final Logger logger = LogManager.getLogger();
    private final Utils utils = new Utils();
    private final Waits waits = new Waits();

    @FindBy(xpath = "//a[contains(text(), 'Alert Details')]")
    private WebElement alertDetailsHeaderLink;

    @FindBy(xpath = "//a[contains(text(), 'Alert Details')]/..")
    private WebElement alertDetailsHeaderListItem;

    @FindBy(xpath = "//input[@name='ASSIGNED_TO']/../span")
    private WebElement assignedToUserSpan;

    @FindBy(xpath = "//input[@name='ASSIGNED_BY']/../span")
    private WebElement assignedByUserSpan;

    @FindBy(xpath = "//input[@name='LATEST_ACTION_USER']/../span")
    private WebElement lastUpdatedByUserSpan;
    
    @FindBy(xpath = "//input[@name='ALERT_IDENTIFIER']/../span")
    private WebElement alertIdentifierSpan;
    @FindBy(xpath = "//input[@name='STATUS_RESOURCE_KEY']/../span")
    private WebElement statusResourceKeySpan;

    private By statusResourceKeyLocator = By.xpath("//input[@name='STATUS_RESOURCE_KEY']/../span");
    private String statusResourceKeyLocatorXpath = "//input[@name='STATUS_RESOURCE_KEY']/../span";

    public static WlmRtAlertDetailsSwiftEimIntDetailsSection initAlertDetailsManualPage() {
        return new WlmRtAlertDetailsSwiftEimIntDetailsSection().get();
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

    public String getAlertId() {
        return getAlertDetailsField(alertIdentifierSpan);
    }

    public String getStatusResourceKey() {
        try {
            return getAlertDetailsField(statusResourceKeySpan);
        } catch (TimeoutException | NoSuchElementException e) {
            logger.info("Status Resource Key field not found or not visible, trying to find it by locator.");
            try {
                waits.waitForSeconds(5);
            } catch (InterruptedException ex) {
                logger.error("Thread interrupted while waiting for seconds", ex);
            }
            String status = utils.getTextUsingJavascript(statusResourceKeyLocatorXpath);
            if (status == null || status.isEmpty()) {
                logger.error("Status Resource Key field not found or not visible.");
                return null;
            } else {
                return status;
            }
        }
    }

    private String getAlertDetailsField(WebElement field) {
        if (!isAlertDetailsOpened()) {
            openAlertDetails();
            waits.waitForElementVisibility(field, 20);
        }
        return field.getText();
    }

    private void openAlertDetails() {
        utils.clickElement(alertDetailsHeaderLink);
    }

    private boolean isAlertDetailsOpened() {
        return alertDetailsHeaderListItem.getAttribute("class").contains("active");
    }
}
