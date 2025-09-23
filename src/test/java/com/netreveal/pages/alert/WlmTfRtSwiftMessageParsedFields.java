package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CommonDataHolder;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

public class WlmTfRtSwiftMessageParsedFields
        extends CommonNetRevealPage<WlmTfRtSwiftMessageParsedFields> {
    private static final Logger logger;

    static {
        logger = LogManager.getLogger();
    }

    public static WlmTfRtSwiftMessageParsedFields
    initWlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection() {
        return new WlmTfRtSwiftMessageParsedFields().get();
    }

    /**
     * This class is used to interact with the parsed fields section of the Swift Message details
     */
    
    public WlmTfRtSwiftMessageParsedFields enterParsedFieldsSection() {
        logger.debug("Entering parsed fields section");
        WebElement header = driver.findElement(By.id("WLM_SwiftMessageInfo_EimInt_GTtab"));
        utils.clickUsingJavascript(header);
        return this;
    }
    
    public void fetchAndStoreParsedFields() {
        logger.debug("Fetching and storing parsed fields");
        var table = TransactionFilteringDatasourcesTable.initTransactionFilteringDatasourcesTable();
        table.setParsedData();
        var parsedFields = table.getParsedData();
        CommonDataHolder.getInstance().setParsedFieldsAlert(parsedFields);
    }
}

