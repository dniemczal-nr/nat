package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import com.netreveal.support.pages.TransactionWorklist;
import org.openqa.selenium.*;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.util.List;
import java.util.Map;

public class TransactionWorklistPage extends CommonNetRevealPage<TransactionWorklistPage> {

    private static final String XPATH_SECTION_TO_EXPAND = "//span[contains(@class,'minMaxButton ab-collapse')]";
    private static final String XPATH_MESSAGE_ID_FILTER = "//input[contains(@id,'_interactiveListTable_WLM_SelectedTransactions_MessageID_filterCell_0')]";
    private static final String XPATH_MESSAGE_ID_FILTER_ANY = "//input[contains(@id,'_MessageID_filterCell_0')]";
    private static final String XPATH_COLUMN_CHECKBOX_TEMPLATE = "//span[text()='%s']/preceding-sibling::input";
    private static final String XPATH_COLUMN_LABEL_TEMPLATE = "//div[text()=\"%s\"]";
    private static final String XPATH_NO_OF_ALERTS_FIRST = "(//td[@class='NO_OF_ALERTS sorting_1']/a)[1]";
    private static final String XPATH_NO_OF_ALERTS_BY_INDEX = "(//td[@class='NO_OF_ALERTS sorting_1']/a)[%d]";
    private static final String XPATH_ALERT_IDENTIFIER_BY_INDEX = "(//td[contains(@class,'ALERT_IDENTIFIER')]/a)[%d]";
    private static final String XPATH_TRANSACTION_LINK = "//td[contains(@class,'NO_OF_ALERTS')]/a[@convert-to-form and starts-with(@href, '/netreveal/screen/view.do') and @title]";

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//span[contains(@class,'hange') and contains(@class,'iew')]//parent::a")
    private WebElement changeOrResetViewDropdown;

    @FindBy(xpath = "//span[contains(text(), 'Reset to Default View')]")
    private WebElement resetResultViewButton;

    @FindBy(xpath = "//input[contains(@title,'Message Id')]")
    private WebElement messageIdInput;

    @FindBy(xpath = "//*[@class='ab-icon ab-icon-add-remove-columns']")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_processing')]")
    private WebElement processingField;

    @FindBy(xpath = "//input[@id='WLM_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM']")
    private WebElement dateFrom;

    @FindBy(xpath = "//input[@id='SNB_WLM_TransactionWorklist_SelectedActiveTransactions_interactiveListTable_WLM_SelectedTransactions_AlertDateTime_filterCell_0']")
    private WebElement dateFromFilter;

    @FindBy(xpath = "//input[@id='SNB_WLM_TransactionWorklist_SelectedActiveTransactions_interactiveListTable_WLM_SelectedTransactions_AlertDateTime_filterCell_1']")
    private WebElement dateToFilter;

    @FindBy(xpath = "//*[@id='WLM_TransactionWorklist_Parameters__ALERT_ASSIGNED_FLAG']")
    private WebElement assignedToField;

    @FindBy(xpath = "//*[@id='WLM_TransactionWorklist_Parameters__ACTIVE_ALERT_FLAG']")
    private WebElement activeFlag;

    @FindBy(xpath = "//*[@id='outerSectionWLM_TransactionWorklist_Parameters']")
    private WebElement sectionName;

    @FindBy(xpath = "(//td[contains(@class,'cell_WLM_SelectedTransaction_TransactionId')]/span)[1]")
    private WebElement firstAvailableTransactionId;

    public WebElement getDateFrom() {
        return dateFrom;
    }

    public static TransactionWorklistPage initTransactionWorklistPage() {
        return new TransactionWorklistPage().get();
    }

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
            waits.waitForProcessingToFinish(processingTable);
        }
    }

    public void iMaximiseSection() throws Throwable {
        waits.waitForElementVisibility(sectionName);
        if (sectionName.getText().equals("Transaction Worklist Parameters")) {
            WebElement minMaxButton = sectionName.findElement(By.className("minMaxButton"));
            if (minMaxButton.getAttribute("title").contains("Maximise")) {
                minMaxButton.click();
            }
        }
    }

    public void resetResultView() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(changeOrResetViewDropdown);
        waits.waitForElementToBeClickableAndClick(resetResultViewButton);
    }

    private boolean isResultViewDirty() {
        try {
            driver.manage().timeouts().implicitlyWait(0, java.util.concurrent.TimeUnit.MILLISECONDS);
            List<WebElement> filterInputs = driver.findElements(
                    By.xpath("//input[contains(@id,'filterCell') and string-length(@value) > 0]"));
            boolean dirty = filterInputs.stream().anyMatch(el -> {
                try {
                    String val = el.getAttribute("value");
                    return val != null && !val.trim().isEmpty();
                } catch (Exception e) {
                    return false;
                }
            });
            logger.debug("[isResultViewDirty] dirty={}, filter cells with values: {}", dirty, filterInputs.size());
            return dirty;
        } catch (Exception e) {
            logger.warn("[isResultViewDirty] Could not check filter state, assuming dirty: {}", e.getMessage());
            return true;
        } finally {
            driver.manage().timeouts().implicitlyWait(5, java.util.concurrent.TimeUnit.SECONDS);
        }
    }

    public void applyCriteriaToTransactionWorklist(TransactionWorklist allTransactions, List<Map<String, String>> mapList) {
        final long startTime = System.currentTimeMillis();
        logger.info("[applyCriteriaToTransactionWorklist] Starting, {} criteria to apply", mapList.size());

        resetResultView();
        logger.info("[applyCriteriaToTransactionWorklist] resetResultView() done in {} ms",
                System.currentTimeMillis() - startTime);

        WebElement sectionToExpand = driver.findElement(By.xpath(XPATH_SECTION_TO_EXPAND));
        boolean isCollapsed = sectionToExpand.getAttribute("class").contains("collapsed");
        if (isCollapsed) {
            sectionToExpand.click();
        }
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                long fieldStart = System.currentTimeMillis();
                switch (field) {
                    case "Assigned":
                        waits.waitForElementVisibility(assignedToField);
                        utils.chooseValueFromSelectDropdown(assignedToField, allTransactions.getAssigned());
                        break;
                    case "Active":
                        waits.waitForElementVisibility(activeFlag);
                        utils.chooseValueFromSelectDropdown(activeFlag, allTransactions.getActiveInactive());
                        break;
                    case "Date From":
                        // Expand the search section first if collapsed, then wait for the field to be interactable.
                        // Without this wait the field may still be hidden right after resetResultView().
                        waits.waitForElementToBeClickable(dateFrom);
                        dateFrom.clear();
                        dateFrom.sendKeys(value);
                        break;
                    default:
                        logger.info("\"{}\" - SUCH CRITERIA IS NOT IMPLEMENTED", field);
                        break;
                }
                logger.info("[applyCriteriaToTransactionWorklist] field '{}' set in {} ms",
                        field, System.currentTimeMillis() - fieldStart);
            } else {
                logger.error("Value is null for field: {}", field);
                return;
            }
        }
        logger.info("[applyCriteriaToTransactionWorklist] All criteria applied in {} ms total",
                System.currentTimeMillis() - startTime);
    }

    public void applyFiltersToTransactionWorklist(List<Map<String, String>> mapList) {
        final long startTime = System.currentTimeMillis();
        logger.info("[applyFiltersToTransactionWorklist] Starting, {} filter(s) to apply", mapList.size());

        // Reset the result view only when filters are already active (dirty state).
        // This avoids the 3-step UI reset cost on a clean page while still guaranteeing
        // a reset at least once whenever stale filter values are present.
        long resetStart = System.currentTimeMillis();
        if (isResultViewDirty()) {
            logger.info("[applyFiltersToTransactionWorklist] Dirty filter state detected – resetting result view");
            resetResultView();
            logger.info("[applyFiltersToTransactionWorklist] resetResultView() took {} ms",
                    System.currentTimeMillis() - resetStart);
        } else {
            logger.info("[applyFiltersToTransactionWorklist] Result view is clean – skipping reset (saved {} ms)",
                    System.currentTimeMillis() - resetStart);
        }

        Utils utils = new Utils();
        WebElement sectionToExpand = driver.findElement(By.xpath(XPATH_SECTION_TO_EXPAND));
        boolean isCollapsed = sectionToExpand.getAttribute("class").contains("collapsed");

        if (isCollapsed) {
            logger.info("[applyFiltersToTransactionWorklist] Filter section is collapsed – expanding");
            sectionToExpand.click();
        }

        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                long filterStart = System.currentTimeMillis();
                switch (field) {
                    case "Message Id":
                        String idToInsert = value.equals("remembered") ? resolveNumericMessageId() : value;
                        logger.info("[applyFiltersToTransactionWorklist] using Message Id = [{}]", idToInsert);
                        insertValueIntoVisibleMessageIdField(idToInsert);
                        break;
                    default:
                        utils.filterResultsByColumnAndValue(field, value);
                        break;
                }
                logger.info("[applyFiltersToTransactionWorklist] Filter '{}' = '{}' applied in {} ms",
                        field, value, System.currentTimeMillis() - filterStart);
            }
        }

        logger.info("[applyFiltersToTransactionWorklist] All filters applied in {} ms total",
                System.currentTimeMillis() - startTime);
    }

    /**
     * Resolves the numeric message ID to use in the Transaction Worklist filter.
     * Priority: "messageId" (if numeric) → "currentTransactionId" (if numeric) → AssertionError.
     * Only purely numeric values (e.g. 3341951047986841089) are accepted by the filter.
     */
    private String resolveNumericMessageId() {
        String messageId = scenarioDataContainer.getValue("messageId");
        String currentTransactionId = scenarioDataContainer.getValue("currentTransactionId");
        System.out.println("DEBUG [resolveNumericMessageId]: messageId=[" + messageId + "], currentTransactionId=[" + currentTransactionId + "]");

        if (messageId != null && !messageId.trim().isEmpty() && messageId.trim().matches("\\d+")) {
            System.out.println("DEBUG [resolveNumericMessageId]: using 'messageId' (from UI)");
            return messageId.trim();
        }
        if (currentTransactionId != null && !currentTransactionId.trim().isEmpty() && currentTransactionId.trim().matches("\\d+")) {
            System.out.println("DEBUG [resolveNumericMessageId]: using 'currentTransactionId' (from SOAP/MQ)");
            return currentTransactionId.trim();
        }
        throw new AssertionError(
                "No numeric Message ID available. messageId=[" + messageId + "], currentTransactionId=[" + currentTransactionId + "]"
        );
    }

    /**
     * Finds the visible Message Id filter input (across both tabs), sets the given value
     * and triggers the filter events. Retries up to 3 times on StaleElementReferenceException.
     */
    private void insertValueIntoVisibleMessageIdField(String idToInsert) {
        // No need to waitForProcessingToFinish here – called after resetResultView() or section expand
        // which already ensures the table is stable.
        int maxAttempts = 3;
        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                WebElement field = findVisibleMessageIdField();
                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", field);

                // Try Selenium sendKeys first
                boolean set = false;
                try {
                    field.clear();
                    field.sendKeys(idToInsert);
                    if (idToInsert.equals(field.getAttribute("value"))) {
                        set = true;
                    }
                } catch (Exception ignored) {
                    // sendKeys failed – will fall back to JS
                }

                // Fallback to JS
                if (!set) {
                    ((JavascriptExecutor) driver).executeScript(
                            "arguments[0].value=''; arguments[0].value=arguments[1];", field, idToInsert);
                }

                // Trigger filter events and wait for table to react
                ((JavascriptExecutor) driver).executeScript(
                        "arguments[0].focus();"
                                + "arguments[0].dispatchEvent(new Event('input',{bubbles:true}));"
                                + "arguments[0].dispatchEvent(new Event('change',{bubbles:true}));"
                                + "arguments[0].dispatchEvent(new KeyboardEvent('keyup',{bubbles:true,key:'Enter',keyCode:13}));"
                                + "arguments[0].blur();",
                        field
                );

                // Wait for the table to finish processing instead of a fixed sleep
                waits.waitForProcessingToFinish(processingTable);
                System.out.println("DEBUG [insertValueIntoVisibleMessageIdField]: value [" + idToInsert + "] inserted on attempt " + attempt);
                return;

            } catch (StaleElementReferenceException e) {
                System.out.println("WARN [insertValueIntoVisibleMessageIdField]: StaleElement on attempt " + attempt);
                if (attempt == maxAttempts) {
                    throw new AssertionError("Failed to insert Message Id after " + maxAttempts + " attempts due to stale element", e);
                }
                try {
                    Thread.sleep(300);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }
    }

    public void clickColumnIfNotSelectedOnPlusMinusDropdown(String column) {
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        // Wait for the column selector dropdown to appear instead of fixed sleep
        String checkboxPath = String.format(XPATH_COLUMN_CHECKBOX_TEMPLATE, column);
        new WebDriverWait(driver, 10).until(
                ExpectedConditions.presenceOfElementLocated(By.xpath(checkboxPath))
        );
    }

    public void clickColumnOnPlusMinusDropdown(String column) {
        WebDriverWait wait = new WebDriverWait(driver, 10);
        String checkboxPath = String.format(XPATH_COLUMN_CHECKBOX_TEMPLATE, column);
        WebElement columnCheckbox = wait.until(ExpectedConditions.presenceOfElementLocated(By.xpath(checkboxPath)));
        JavascriptExecutor js = (JavascriptExecutor) driver;
        js.executeScript("arguments[0].scrollIntoView();", columnCheckbox);
        wait.until(ExpectedConditions.elementToBeClickable(columnCheckbox));
        js.executeScript("arguments[0].click();", columnCheckbox);
    }

    public boolean isColumnVisible(String column) {
        String columnPath = String.format(XPATH_COLUMN_LABEL_TEMPLATE, column);
        return utils.isElementPresent(By.xpath(columnPath));
    }

    public void selectColumnToBeInvisible(String column) {
        WebDriverWait wait = new WebDriverWait(driver, 10);
        String checkboxPath = String.format(XPATH_COLUMN_CHECKBOX_TEMPLATE, column);
        WebElement columnCheckbox = wait.until(ExpectedConditions.elementToBeClickable(By.xpath(checkboxPath)));
        wait.until(ExpectedConditions.elementToBeClickable(plusMinusColumns)).click();
        try {
            JavascriptExecutor js = (JavascriptExecutor) driver;
            js.executeScript("arguments[0].scrollIntoView();", columnCheckbox);
            js.executeScript("arguments[0].click();", columnCheckbox);
        } catch (Exception e) {
            System.out.println("Could not find the checkbox for the column");
        }
        clickColumnOnPlusMinusDropdown(column);
    }

    public void selectColumnToBeVisible(String column) {
        clickColumnIfNotSelectedOnPlusMinusDropdown(column);
        clickColumnOnPlusMinusDropdown(column);
        WebDriverWait wait = new WebDriverWait(driver, 10);
        String labelPath = String.format(XPATH_COLUMN_LABEL_TEMPLATE, column);
        wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath(labelPath)));
        if (utils.isElementPresent(processingField)) {
            wait.until(ExpectedConditions.invisibilityOf(processingField));
        }
    }

    public void openTransaction() {
        boolean found = false;
        waits.waitForProcessingToFinish(processingTable);
        while (!found) {
            try {
                waits.waitForElementToBeClickableAndClick(By.xpath(XPATH_NO_OF_ALERTS_FIRST));
                found = true;
            } catch (StaleElementReferenceException e) {
                // catch
            }
        }
    }

    public void getFirstAvailableTransactionId() {
        String transactionId = firstAvailableTransactionId.getText();
        scenarioDataContainer.putValue("transactionId", transactionId);
        System.out.println("First available transactionId: " + transactionId);
    }

    public void openAlert(String alertNumber) {
        try {
            int rowNum = Integer.parseInt(alertNumber);
            String xpath = String.format(XPATH_ALERT_IDENTIFIER_BY_INDEX, rowNum);
            waits.waitForElementToBeClickableAndClick(By.xpath(xpath));
        } catch (NumberFormatException e) {
            logger.error("Invalid alert number: " + alertNumber, e);
        }
    }

    public void openFirstAlert() {
        boolean found = false;
        int row = 1;
        while (!found) {
            try {
                String path = String.format(XPATH_NO_OF_ALERTS_BY_INDEX, row);
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                found = true;
            } catch (StaleElementReferenceException e) {
                // catch exception and retry without message
            }
        }
    }

    public void removeValue(String key) {
        scenarioDataContainer.removeValue(key);
    }

    public void insertTransactionIdByIndexIntoMessageId(int index) {
        String trxIdsStr = scenarioDataContainer.getValue("transactionIds");
        if (trxIdsStr == null || trxIdsStr.isEmpty()) {
            throw new AssertionError("No remembered transaction IDs found.");
        }
        List<String> trxIds = List.of(trxIdsStr.replaceAll("[\\[\\]\\s]", "").split(","));
        if (index < 1 || index > trxIds.size()) {
            throw new AssertionError("Index out of bounds for transaction IDs list.");
        }
        final String txnId = trxIds.get(index - 1);
        System.out.println("DEBUG: Retrieved transaction ID (index " + index + "): " + txnId);

        System.out.println("DEBUG: Waiting for processing to finish...");
        waits.waitForProcessingToFinish(processingTable);

        // Retry mechanism to handle StaleElementReferenceException
        int maxAttempts = 3;
        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                System.out.println("DEBUG: Attempt " + attempt + " - Finding visible message ID field...");

                WebElement messageIdField = findVisibleMessageIdField();

                System.out.println("DEBUG: Waiting for element visibility...");
                waits.waitForElementVisibility(messageIdField);

                System.out.println("DEBUG: Element is visible, scrolling into view...");
                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", messageIdField);

                // Try clearing and setting value using Selenium first (more reliable)
                boolean valueSetSuccessfully = false;
                try {
                    System.out.println("DEBUG: Attempting to set value using Selenium sendKeys...");
                    messageIdField.clear();
                    Thread.sleep(300);
                    messageIdField.sendKeys(txnId);
                    Thread.sleep(300);

                    String actualValue = messageIdField.getAttribute("value");
                    System.out.println("DEBUG: Selenium approach - field value: " + actualValue);

                    if (txnId.equals(actualValue)) {
                        System.out.println("✅ Value set successfully using Selenium sendKeys");
                        valueSetSuccessfully = true;
                    }
                } catch (Exception e) {
                    System.out.println("⚠️ Selenium sendKeys failed: " + e.getMessage());
                }

                // Fallback to JavaScript if Selenium didn't work
                if (!valueSetSuccessfully) {
                    System.out.println("DEBUG: Falling back to JavaScript approach...");
                    ((JavascriptExecutor) driver).executeScript("arguments[0].value='';", messageIdField);
                    Thread.sleep(200);
                    ((JavascriptExecutor) driver).executeScript("arguments[0].value=arguments[1];", messageIdField, txnId);

                    String actualValue = (String) ((JavascriptExecutor) driver).executeScript("return arguments[0].value;", messageIdField);
                    System.out.println("DEBUG: JavaScript approach - field value: " + actualValue);

                    if (txnId.equals(actualValue)) {
                        System.out.println("✅ Value set successfully using JavaScript");
                        valueSetSuccessfully = true;
                    }
                }

                if (!valueSetSuccessfully) {
                    System.out.println("❌ FAILED to set value in field!");
                    throw new AssertionError("Could not set transaction ID value in Message ID field");
                }

                // Trigger events to activate filter
                System.out.println("DEBUG: Triggering filter activation events...");
                ((JavascriptExecutor) driver).executeScript(
                        "arguments[0].focus();"
                                + "arguments[0].dispatchEvent(new Event('input', { bubbles: true }));"
                                + "arguments[0].dispatchEvent(new Event('change', { bubbles: true }));"
                                + "arguments[0].dispatchEvent(new Event('keyup', { bubbles: true }));"
                                + "arguments[0].blur();",
                        messageIdField
                );

                // Wait for filter to apply
                System.out.println("DEBUG: Waiting 2 seconds for filter to apply...");
                try {
                    Thread.sleep(2000);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }

                System.out.println("DEBUG: Waiting for table processing...");
                waits.waitForProcessingToFinish(processingTable);

                System.out.println("✅ Successfully inserted and filtered for transaction ID on attempt " + attempt);
                System.out.println("Inserted Message ID: " + txnId);
                return; // Success - exit method

            } catch (org.openqa.selenium.StaleElementReferenceException e) {
                System.out.println("⚠️ StaleElementReferenceException on attempt " + attempt + " - element became stale, retrying...");
                if (attempt == maxAttempts) {
                    System.out.println("❌ Failed after " + maxAttempts + " attempts due to stale element");
                    throw new AssertionError("Failed to insert transaction ID after " + maxAttempts + " attempts - element keeps becoming stale", e);
                }
                // Wait a bit before retrying
                try {
                    Thread.sleep(500);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            } catch (Exception e) {
                System.out.println("❌ Unexpected error on attempt " + attempt + ": " + e.getMessage());
                if (attempt == maxAttempts) {
                    throw new AssertionError("Failed to insert transaction ID after " + maxAttempts + " attempts", e);
                }
                // Wait a bit before retrying
                try {
                    Thread.sleep(500);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }
    }

    public void insertRememberedTransactionIdIntoMessageId() {
        String txnId = scenarioDataContainer.getValue("currentTransactionId");
        System.out.println("DEBUG: Retrieved transaction ID from container: " + txnId);

        if (txnId == null || txnId.isEmpty()) {
            throw new AssertionError("No remembered transaction ID to insert.");
        }

        System.out.println("DEBUG: Waiting for processing to finish...");
        waits.waitForProcessingToFinish(processingTable);

        // Retry mechanism to handle StaleElementReferenceException
        int maxAttempts = 3;
        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                System.out.println("DEBUG: Attempt " + attempt + " - Finding visible message ID field...");

                WebElement messageIdField = findVisibleMessageIdField();

                System.out.println("DEBUG: Waiting for element visibility...");
                waits.waitForElementVisibility(messageIdField);

                System.out.println("DEBUG: Element is visible, scrolling into view...");
                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", messageIdField);

                // Try clearing and setting value using Selenium first (more reliable)
                boolean valueSetSuccessfully = false;
                try {
                    System.out.println("DEBUG: Attempting to set value using Selenium sendKeys...");
                    messageIdField.clear();
                    Thread.sleep(300);
                    messageIdField.sendKeys(txnId);
                    Thread.sleep(300);

                    String actualValue = messageIdField.getAttribute("value");
                    System.out.println("DEBUG: Selenium approach - field value: " + actualValue);

                    if (txnId.equals(actualValue)) {
                        System.out.println("✅ Value set successfully using Selenium sendKeys");
                        valueSetSuccessfully = true;
                    }
                } catch (Exception e) {
                    System.out.println("⚠️ Selenium sendKeys failed: " + e.getMessage());
                }

                // Fallback to JavaScript if Selenium didn't work
                if (!valueSetSuccessfully) {
                    System.out.println("DEBUG: Falling back to JavaScript approach...");
                    ((JavascriptExecutor) driver).executeScript("arguments[0].value='';", messageIdField);
                    Thread.sleep(200);
                    ((JavascriptExecutor) driver).executeScript("arguments[0].value=arguments[1];", messageIdField, txnId);

                    String actualValue = (String) ((JavascriptExecutor) driver).executeScript("return arguments[0].value;", messageIdField);
                    System.out.println("DEBUG: JavaScript approach - field value: " + actualValue);

                    if (txnId.equals(actualValue)) {
                        System.out.println("✅ Value set successfully using JavaScript");
                        valueSetSuccessfully = true;
                    }
                }

                if (!valueSetSuccessfully) {
                    System.out.println("❌ FAILED to set value in field!");
                    throw new AssertionError("Could not set transaction ID value in Message ID field");
                }

                // Trigger events to activate filter
                System.out.println("DEBUG: Triggering filter activation events...");
                ((JavascriptExecutor) driver).executeScript(
                        "arguments[0].focus();"
                                + "arguments[0].dispatchEvent(new Event('input', { bubbles: true }));"
                                + "arguments[0].dispatchEvent(new Event('change', { bubbles: true }));"
                                + "arguments[0].dispatchEvent(new Event('keyup', { bubbles: true }));"
                                + "arguments[0].blur();",
                        messageIdField
                );

                // Wait for filter to apply
                System.out.println("DEBUG: Waiting 2 seconds for filter to apply...");
                try {
                    Thread.sleep(2000);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }

                System.out.println("DEBUG: Waiting for table processing...");
                waits.waitForProcessingToFinish(processingTable);

                System.out.println("✅ Successfully inserted and filtered for transaction ID on attempt " + attempt);
                System.out.println("Remembered Message ID: " + txnId);
                return; // Success - exit method

            } catch (org.openqa.selenium.StaleElementReferenceException e) {
                System.out.println("⚠️ StaleElementReferenceException on attempt " + attempt + " - element became stale, retrying...");
                if (attempt == maxAttempts) {
                    System.out.println("❌ Failed after " + maxAttempts + " attempts due to stale element");
                    throw new AssertionError("Failed to insert transaction ID after " + maxAttempts + " attempts - element keeps becoming stale", e);
                }
                // Wait a bit before retrying
                try {
                    Thread.sleep(500);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            } catch (Exception e) {
                System.out.println("❌ Unexpected error on attempt " + attempt + ": " + e.getMessage());
                if (attempt == maxAttempts) {
                    throw new AssertionError("Failed to insert transaction ID after " + maxAttempts + " attempts", e);
                }
                // Wait a bit before retrying
                try {
                    Thread.sleep(500);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }
    }

    private WebElement findVisibleMessageIdField() {
        // First ensure the table has finished any processing
        waits.waitForProcessingToFinish(processingTable);

        // Use WebDriverWait to poll until the visible filter input appears (up to 10 s)
        WebDriverWait wait = new WebDriverWait(driver, 10);
        try {
            WebElement field = wait.until(driver -> {
                List<WebElement> candidates = driver.findElements(By.xpath(XPATH_MESSAGE_ID_FILTER_ANY));
                for (WebElement el : candidates) {
                    try {
                        if (el.isDisplayed()) {
                            return el;
                        }
                    } catch (StaleElementReferenceException ignored) {
                        // element became stale – next poll will re-query
                    }
                }
                return null; // not found yet – WebDriverWait will retry
            });
            System.out.println("DEBUG: Using visible Message ID field with id=" + field.getAttribute("id"));
            return field;
        } catch (org.openqa.selenium.TimeoutException e) {
            // Log all candidate IDs for diagnostics
            List<WebElement> all = driver.findElements(By.xpath(XPATH_MESSAGE_ID_FILTER_ANY));
            List<String> ids = new java.util.ArrayList<>();
            for (WebElement el : all) {
                try {
                    ids.add(el.getAttribute("id"));
                } catch (Exception ex) {
                    ids.add("STALE");
                }
            }
            System.err.println("WARN [findVisibleMessageIdField]: " + all.size()
                    + " candidate(s) found but none visible. IDs: "
                    + String.join(", ", ids));
            throw new NoSuchElementException(
                    "No visible Message ID filter field found after 10s (xpath: " + XPATH_MESSAGE_ID_FILTER_ANY + ")", e);
        }
    }

    public void verifyValueInColumnAndRow(String expectedValue, String columnName, int rowNumber, String sectionName) {
        String sectionId;
        if ("All Transactions".equalsIgnoreCase(sectionName)) {
            sectionId = "SNB_WLM_TransactionWorklist_SelectedTransactions";
        } else if ("Active Transactions".equalsIgnoreCase(sectionName)) {
            sectionId = "SNB_WLM_TransactionWorklist_SelectedActiveTransactions";
        } else {
            throw new IllegalArgumentException("Unknown Transaction Worklist section: " + sectionName);
        }

        String tableId = sectionId + "_interactiveListTable";

        waits.waitForElementVisibility(By.id(tableId), 15);
        waits.waitForProcessingToFinish(processingTable);

        // Find column index by header text
        List<WebElement> headers = driver.findElements(
                By.xpath("//table[@id='" + tableId + "']//thead/tr[last()]/th")
        );
        int columnIndex = -1;
        for (int i = 0; i < headers.size(); i++) {
            if (headers.get(i).getText().trim().equalsIgnoreCase(columnName)) {
                columnIndex = i + 1;
                break;
            }
        }
        if (columnIndex == -1) {
            throw new AssertionError("Column '" + columnName + "' not found in section '" + sectionName + "'");
        }

        // Wait for the specific cell to be visible
        String cellXPath = "//table[@id='" + tableId + "']//tbody/tr[" + rowNumber + "]/td[" + columnIndex + "]";
        By cellLocator = By.xpath(cellXPath);

        try {
            waits.waitForElementVisibility(cellLocator, 15);
        } catch (TimeoutException e) {
            List<WebElement> rows = driver.findElements(
                    By.xpath("//table[@id='" + tableId + "']//tbody/tr")
            );
            String rowInfo = "Row " + rowNumber + " not found in section '" + sectionName + "'";
            if (rowNumber <= rows.size()) {
                WebElement row = rows.get(rowNumber - 1);
                List<WebElement> cells = row.findElements(By.xpath("./td"));
                rowInfo = "Row " + rowNumber + " exists but has only " + cells.size() + " cells (need column index " + columnIndex + ")";
            } else {
                rowInfo = "Row " + rowNumber + " not found (total rows: " + rows.size() + ")";
            }
            throw new AssertionError(rowInfo + ". Error: " + e.getMessage(), e);
        }

        WebElement cell = driver.findElement(cellLocator);
        String actualValue = cell.getText().trim();

        System.out.println("DEBUG [verifyValueInColumnAndRow]: section='" + sectionName
                + "', column='" + columnName + "', row=" + rowNumber
                + ", expected='" + expectedValue + "', actual='" + actualValue + "'");

        if (!expectedValue.equals(actualValue)) {
            throw new AssertionError("Expected value '" + expectedValue + "' but found '" + actualValue
                    + "' in column '" + columnName + "', row " + rowNumber + ", section '" + sectionName + "'");
        }
    }

    public void openTransactionNew() {
        By linkBy = By.xpath(XPATH_TRANSACTION_LINK);

        // Wait for overlays before searching for and clicking link
        waits.waitForProcessingToFinish(processingTable);

        boolean clicked = false;
        int attempt = 0;
        while (!clicked && attempt < 5) {
            attempt++;
            try {
                WebElement link = driver.findElement(linkBy);

                // Scroll into view
                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", link);

                // Wait for overlays again (in case they reappear after scroll or sort)
                waits.waitForProcessingToFinish(processingTable);

                waits.waitForElementToBeClickable(link);
                link.click();
                clicked = true;
            } catch (StaleElementReferenceException e) {
                // retry
            } catch (ElementClickInterceptedException e) {
                waits.waitForProcessingToFinish(processingTable);
                // optionally sleep a tiny bit before retrying
                try {
                    Thread.sleep(300);
                } catch (InterruptedException ignored) {
                }
            }
        }
        if (!clicked) {
            throw new RuntimeException("Unable to click first open transaction after several attempts.");
        }
    }

}
