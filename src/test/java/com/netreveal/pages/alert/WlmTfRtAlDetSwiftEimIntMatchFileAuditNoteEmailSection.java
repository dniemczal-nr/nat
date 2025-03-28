package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import com.netreveal.support.helperRecords.AuditLogEntry;

import org.apache.logging.log4j.*;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class WlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection
        extends CommonNetRevealPage<WlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection> {
    private static final Logger logger;
    private static final Utils utils;
    private static final Waits waits;

    static {
        logger = LogManager.getLogger();
        utils = new Utils();
        waits = new Waits();
    }

    private AuditLogEntry[] auditLogEntries;
    @FindBy(xpath = "//a[text()='Audit Log']")
    private WebElement auditLogTab;

    @FindBy(xpath = "//span[text()='Sort']//..")
    private WebElement sortButton;

    public static WlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection initWlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection() {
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
        WebElement allMatchesCheckbox = driver.findElements(By.xpath("//*[@id='WLM_AlertDetailsAllMatches_EimInt_v46_interactiveListTable_checkAll']")).get(0);
        if (!allMatchesCheckbox.isSelected()) {
            logger.debug("Checkbox is not selected, selecting it");
            utils.clickElement(allMatchesCheckbox);
        } else {
            logger.debug("Checkbox is already selected");
        }
    }

    private void clickAuditLogTab() {
        utils.clickElement(auditLogTab);
    }

    private void clickSortButton() {
        utils.clickElement(sortButton);
    }

    private void loadAuditLogEntries() {
        logger.info("Loading audit log entries");
        List<WebElement> auditLogRows =
                driver.findElements(By.xpath("//table[@id='WLM_AlertAuditLog_EimInt_v46_listTable']/tbody/tr"));
        logger.debug("Found {} audit log rows", auditLogRows.size() - 1);
        auditLogEntries = new AuditLogEntry[auditLogRows.size()];
        for (int i = 1; i < auditLogRows.size(); i++) { // Skip the first row, which is technical
            WebElement row = auditLogRows.get(i);
            logger.debug("Processing row {}", i);
            List<WebElement> cells = row.findElements(By.xpath("./td"));
            String date = cells.get(0).getText();
            String action = cells.get(1).getText();
            String comment = cells.get(2).getText();
            String performedBy = cells.get(3).getText();
            String fromStatus = cells.get(4).getText();
            String toStatus = cells.get(5).getText();
            String reason = cells.get(6).getText();
            logger.debug("Parsed row {}: date={}, action={}, comment={}, performedBy={}, fromStatus={}, toStatus={}, reason={}",
                    i, date, action, comment, performedBy, fromStatus, toStatus, reason);
            AuditLogEntry entry =
                    new AuditLogEntry(
                            date, action, comment, performedBy, fromStatus, toStatus, reason);
            auditLogEntries[i - 1] = entry;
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
