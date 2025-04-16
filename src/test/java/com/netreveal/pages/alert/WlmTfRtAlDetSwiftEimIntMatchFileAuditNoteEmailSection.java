package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import com.netreveal.support.helperRecords.AuditLogEntry;

import org.apache.logging.log4j.*;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.StaleElementReferenceException;

import java.util.List;

public class WlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection
        extends CommonNetRevealPage<WlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection> {
    private static final Logger logger;
    private Utils utils;
    private Waits waits;

    static {
        logger = LogManager.getLogger();
    }

    private AuditLogEntry[] auditLogEntries;

    @FindBy(xpath = "//a[text()='Audit Log']")
    private WebElement auditLogTab;

    @FindBy(xpath = "//span[text()='Sort']//..")
    private WebElement sortButton;

    public static WlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection
            initWlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection() {
        return new WlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection().get();
    }

    /**
     * This class is used to interact with the Alert Details page for Swift EIM Int alerts, in
     * particular the section containing match info, attached files, audit logs, notes and EmailTask
     * It contains methods to interact with the page and get details of the alert.
     */
    public void selectAllMatches() {
        logger.debug("Selecting all matches");
        // There are two elements but i'm going for the first one
        By locator = By.xpath(
                "//*[@id='WLM_AlertDetailsAllMatches_EimInt_v46_interactiveListTable_checkAll']");
        waits = new Waits();
        waits.waitForElementToBeClickable(locator);
        WebElement allMatchesCheckbox =
                driver.findElements(
                                By.xpath(
                                        "//*[@id='WLM_AlertDetailsAllMatches_EimInt_v46_interactiveListTable_checkAll']"))
                        .get(0);
        if (!allMatchesCheckbox.isSelected()) {
            logger.debug("Checkbox is not selected, selecting it");
            utils = new Utils();
            utils.clickElement(allMatchesCheckbox);
        } else {
            logger.debug("Checkbox is already selected");
        }
    }

    private void clickAuditLogTab() {
        utils = new Utils();
        utils.clickElement(auditLogTab);
    }

    private void clickSortButton() {
        utils.clickElement(sortButton);
    }

    private void loadAuditLogEntries() {
        logger.info("Loading audit log entries");
        // Reload to ensure not stale
        auditLogTab = driver.findElement(By.xpath("//a[text()='Audit Log']"));
        for (int i = 0; i < 3; i++) {
            try {
                waits = new Waits();
                logger.debug("Attempting to load audit log entries, attempt {}", i + 1);
                // Wait for the audit log table to be present
                waits.waitForElementVisibility(
                        By.xpath(
                                "//table[@id='WLM_AlertAuditLog_EimInt_v46_listTable']/tbody/tr[2]/td[1]"));
                List<WebElement> auditLogRows =
                        driver.findElements(
                                By.xpath(
                                        "//table[@id='WLM_AlertAuditLog_EimInt_v46_listTable']/tbody/tr"));
                logger.debug("Found {} audit log rows", auditLogRows.size() - 1);
                auditLogEntries = new AuditLogEntry[auditLogRows.size()];
                for (int j = 1;
                        j < auditLogRows.size();
                        j++) { // Skip the first row, which is technical
                    try {
                        WebElement row = auditLogRows.get(j);
                        logger.debug("Processing row {}", j);
                        List<WebElement> cells = row.findElements(By.xpath("./td"));
                        String date = cells.get(0).getText();
                        String action = cells.get(1).getText();
                        String comment = cells.get(2).getText();
                        String performedBy = cells.get(3).getText();
                        String fromStatus = cells.get(4).getText();
                        String toStatus = cells.get(5).getText();
                        String reason = cells.get(6).getText();
                        logger.debug(
                                "Parsed row {}: date={}, action={}, comment={}, performedBy={}, fromStatus={}, toStatus={}, reason={}",
                                j,
                                date,
                                action,
                                comment,
                                performedBy,
                                fromStatus,
                                toStatus,
                                reason);
                        AuditLogEntry entry =
                                new AuditLogEntry(
                                        date,
                                        action,
                                        comment,
                                        performedBy,
                                        fromStatus,
                                        toStatus,
                                        reason);
                        auditLogEntries[j - 1] = entry;
                    } catch (StaleElementReferenceException e) {
                        logger.error("Stale element exception while processing row {}", j, e);
                    } catch (IndexOutOfBoundsException e) {
                        logger.error("Index out of bounds exception while processing row {}", j, e);
                    } catch (Exception e) {
                        logger.error("Exception while processing row {}", j, e);
                    }
                }
                break; // Exit the loop if successful
            } catch (StaleElementReferenceException e) {
                logger.error("Stale element exception while loading audit log entries", e);
            } catch (IndexOutOfBoundsException e) {
                logger.error("Index out of bounds exception while loading audit log entries", e);
            } catch (Exception e) {
                logger.error("Exception while loading audit log entries", e);
            }
        }
        logger.info("Completed loading audit log entries");
    }

    public AuditLogEntry[] getAuditLogEntries() {
        clickAuditLogTab();
        logger.info("Clicked on Audit Log tab in class {}", this.getClass().getSimpleName());
        clickSortButton();
        logger.info("Clicked on Sort button in class {}", this.getClass().getSimpleName());
        loadAuditLogEntries();
        logger.info("Loaded audit log entries in class {}", this.getClass().getSimpleName());
        return auditLogEntries;
    }
}
