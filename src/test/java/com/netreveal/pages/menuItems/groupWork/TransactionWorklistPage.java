package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.FileReaderSupport;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Utils;
import com.netreveal.support.pages.TransactionWorklist;
import org.openqa.selenium.*;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class TransactionWorklistPage extends CommonNetRevealPage<TransactionWorklistPage> {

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

    public void applyCriteriaToTransactionWorklist(TransactionWorklist allTransactions, List<Map<String, String>> mapList) {
        resetResultView();
        WebElement sectionToExpand = driver.findElement(By.xpath("//span[contains(@class,'minMaxButton ab-collapse')]"));
        boolean isCollapsed = sectionToExpand.getAttribute("class").contains("collapsed");
        if (isCollapsed) {
            sectionToExpand.click();
        }
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                System.out.println("Field: " + field + ", Value: " + value);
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
                        waits.waitForElementVisibility(dateFrom);
                        if (dateFrom != null && allTransactions.getDateFrom() != null) {
                            dateFrom.clear();
                            dateFrom.sendKeys(allTransactions.getDateFrom());
                        } else {
                            logger.error("'Date From' WebElement or Value is null.");
                        }
                        break;
                    default:
                        logger.info("\"" + field + "\"" + " - SUCH CRITERIA IS NOT IMPLEMENTED");
                        break;
                }
            } else {
                logger.error("Value is null.");
                return;
            }
        }
    }

    public void applyFiltersToTransactionWorklist(List<Map<String, String>> mapList) {
        resetResultView();
        Utils utils = new Utils();
        WebElement sectionToExpand = driver.findElement(By.xpath("//span[contains(@class,'minMaxButton ab-collapse')]"));
        boolean isCollapsed = sectionToExpand.getAttribute("class").contains("collapsed");

        if (isCollapsed) {
            sectionToExpand.click();
        }

        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");

            if (value != null) {
                switch (field) {
                    case "Message Id":
                        WebDriverWait wait = new WebDriverWait(driver, 20);
                        try {
                            WebElement messageIdInput = wait.until(ExpectedConditions.visibilityOfElementLocated(By.xpath("//input[@id='SNB_WLM_TransactionWorklist_SelectedActiveTransactions_interactiveListTable_WLM_SelectedTransactions_MessageID_filterCell_0']")));
                            wait.until(ExpectedConditions.elementToBeClickable(messageIdInput));

                            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", messageIdInput);

                            if (value.equals("remembered")) {
                                ((JavascriptExecutor) driver).executeScript("arguments[0].value=arguments[1];",
                                        messageIdInput, scenarioDataContainer.getValue("messageId"));
                            } else {
                                ((JavascriptExecutor) driver).executeScript("arguments[0].value=arguments[1];", messageIdInput, value);
                            }

                            messageIdInput.sendKeys(Keys.ENTER);
                        } catch (ElementNotInteractableException e) {
                            System.out.println("Element not interactable: " + e.getMessage());
                        } catch (StaleElementReferenceException e) {
                            System.out.println("Encountered StaleElementReferenceException, retrying...");
                        }
                        break;
                    default:
                        utils.filterResultsByColumnAndValue(field, value);
                        break;
                }
            }
        }
    }

    public void clickColumnIfNotSelectedOnPlusMinusDropdown(String column) {
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        try {
            Thread.sleep(2000);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
    }

    public void clickColumnOnPlusMinusDropdown(String column) {
        WebDriverWait wait = new WebDriverWait(driver, 10);
        String checkboxPath = "//span[text()='" + column + "']/preceding-sibling::input";
        WebElement columnCheckbox = wait.until(ExpectedConditions.presenceOfElementLocated(By.xpath(checkboxPath)));
        JavascriptExecutor js = (JavascriptExecutor) driver;
        try {
            js.executeScript("arguments[0].scrollIntoView();", columnCheckbox);
            Thread.sleep(500); // small pause
            js.executeScript("arguments[0].click();", columnCheckbox);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
    }

    public boolean isColumnVisible(String column) {
        String columnPath = "//div[text()=\"" + column + "\"]";
        return utils.isElementPresent(By.xpath(columnPath));
    }

    public void selectColumnToBeInvisible(String column) {
        WebDriverWait wait = new WebDriverWait(driver, 10);
        String checkboxPath = "//span[text()=\"" + column + "\"]/preceding-sibling::input";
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
        String labelPath = "//div[text()=\"" + column + "\"]";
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
                String path = "(//td[@class='NO_OF_ALERTS sorting_1']/a)[1]";
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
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
            String xpath = "(//td[contains(@class,'ALERT_IDENTIFIER')]/a)[" + rowNum + "]";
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
                String path = "(//td[@class='NO_OF_ALERTS sorting_1']/a)[" + row + "]";
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                found = true;
            } catch (StaleElementReferenceException e) {
                // catch exception and retry without message
            }
        }
    }

    public void getTransactionIdFromSecondValueTag(String responseFile) {
        String xmlContent = FileReaderSupport.read(responseFile);
        Pattern resultItemPattern = Pattern.compile(
                "<resultItem.*?>.*?<value><!\\[CDATA\\[(.*?)\\]\\]></value>.*?<value><!\\[CDATA\\[(.*?)\\]\\]></value>",
                Pattern.DOTALL);
        Matcher matcher = resultItemPattern.matcher(xmlContent);

        while (matcher.find()) {
            String secondValueContent = matcher.group(2).trim();
            if (!secondValueContent.isEmpty()
                    && !"APPROVED".equalsIgnoreCase(secondValueContent)
                    && !"DISAPPROVED".equalsIgnoreCase(secondValueContent)) {
                scenarioDataContainer.putValue("transactionId", secondValueContent);
                System.out.println("Transaction ID remembered: " + secondValueContent);
                return;
            }
        }
        throw new AssertionError("No transaction ID found in the second <value> tag of any <resultItem> block.");
    }

    public void rememberTrxIdFromResponseFile(String responseFile) {
        ScenarioDataContainer.clearTransactionIds();
        String xmlContent = FileReaderSupport.read(responseFile);

        // Debug: print the file content
        System.out.println("DEBUG: Content of response file [" + responseFile + "]:\n" + xmlContent);

        Pattern pattern = Pattern.compile(
                "<key><!\\[CDATA\\[trxId\\]\\]></key>\\s*<value><!\\[CDATA\\[(.*?)\\]\\]></value>",
                Pattern.DOTALL
        );
        Matcher matcher = pattern.matcher(xmlContent);

        if (matcher.find()) {
            String trxId = matcher.group(1).trim();
            scenarioDataContainer.putValue("currentTransactionId", trxId);
            System.out.println("Transaction ID remembered: " + trxId);
        } else {
            throw new AssertionError("No trxId found after <key><![CDATA[trxId]]></key> in response file.");
        }
    }

    public void rememberUniqueTrxIdFromResponseFile(String responseFile) {
        ScenarioDataContainer.clearTransactionIds();
        String xmlContent = FileReaderSupport.read(responseFile);

        // Get the remembered MessageID (adjust source as needed)
        String rememberedMessageId = CommonDataHolder.getInstance().getWlmTfRawMessageId();

        // Debug: print the file content
        System.out.println("DEBUG: Content of response file [" + responseFile + "]:\n" + xmlContent);
        System.out.println("DEBUG: Remembered MessageID: " + rememberedMessageId);

        // Find <Message> blocks
        Pattern messagePattern = Pattern.compile("<Message>(.*?)</Message>", Pattern.DOTALL);
        Matcher messageMatcher = messagePattern.matcher(xmlContent);

        while (messageMatcher.find()) {
            String messageBlock = messageMatcher.group(1);

            // Find <Id> in this block
            Pattern idPattern = Pattern.compile("<Id>(.*?)</Id>");
            Matcher idMatcher = idPattern.matcher(messageBlock);

            if (idMatcher.find() && rememberedMessageId.equals(idMatcher.group(1).trim())) {
                // Find trxId in this block
                Pattern trxIdPattern = Pattern.compile(
                        "<key><!\\[CDATA\\[trxId\\]\\]></key>\\s*<value><!\\[CDATA\\[(.*?)\\]\\]></value>",
                        Pattern.DOTALL
                );
                Matcher trxIdMatcher = trxIdPattern.matcher(messageBlock);

                if (trxIdMatcher.find()) {
                    String trxId = trxIdMatcher.group(1).trim();
                    scenarioDataContainer.putValue("currentTransactionId", trxId);
                    System.out.println("Transaction ID remembered: " + trxId);
                    return;
                } else {
                    throw new AssertionError("No trxId found for remembered MessageID in response file.");
                }
            }
        }
        throw new AssertionError("No <Message> block found with remembered MessageID: " + rememberedMessageId);
    }

    public void removeValue(String key) {
        scenarioDataContainer.removeValue(key);
    }

    public void rememberAllTrxIdsFromResponseFile(String responseFile) {
        ScenarioDataContainer.clearTransactionIds();
        String xmlContent = FileReaderSupport.read(responseFile);
        Pattern pattern = Pattern.compile(
                "<key><!\\[CDATA\\[trxId\\]\\]></key>\\s*<value><!\\[CDATA\\[(.*?)\\]\\]></value>",
                Pattern.DOTALL
        );
        Matcher matcher = pattern.matcher(xmlContent);
        List<String> trxIds = new ArrayList<>();

        // Collect all transaction IDs
        while (matcher.find()) {
            String trxId = matcher.group(1).trim();
            if (!trxId.isEmpty()) {
                trxIds.add(trxId);
            }
        }

        if (trxIds.isEmpty()) {
            throw new AssertionError("No trxId found in response file.");
        }

        // Store all transaction IDs as comma-separated string
        scenarioDataContainer.putValue("transactionIds", String.join(",", trxIds));
        System.out.println("All Transaction IDs remembered: " + trxIds);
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
        final String txnId = trxIds.get(index - 1); // Declare right before use and make final
        waits.waitForProcessingToFinish(processingTable);
        WebElement messageIdField = driver.findElement(By.xpath("//input[contains(@title,'Message Id') or contains(@title,'Message ID')]"));
        waits.waitForElementVisibility(messageIdField);
        messageIdField.clear();
        messageIdField.sendKeys(txnId);
        System.out.println("Inserted Message ID: " + txnId);
    }

    public void insertRememberedTransactionIdIntoMessageId() {
        String txnId = scenarioDataContainer.getValue("currentTransactionId");
        if (txnId == null || txnId.isEmpty()) {
            throw new AssertionError("No remembered transaction ID to insert.");
        }
        waits.waitForProcessingToFinish(processingTable);
        // Find the Message Id input field when needed
        WebElement messageIdField = driver.findElement(By.xpath("//input[contains(@title,'Message Id') or contains(@title,'Message ID')]"));
        waits.waitForElementVisibility(messageIdField);
        messageIdField.clear();
        messageIdField.sendKeys(txnId);
        System.out.println("Remembered Message ID: " + txnId);
    }

    public List<String> extractTrxIdsFromResponseFile(String responseFile) {
        String xmlContent = FileReaderSupport.read(responseFile);
        Pattern pattern = Pattern.compile(
                "<key><!\\[CDATA\\[trxId\\]\\]></key>\\s*<value><!\\[CDATA\\[(.*?)\\]\\]></value>",
                Pattern.DOTALL
        );
        Matcher matcher = pattern.matcher(xmlContent);
        List<String> trxIds = new ArrayList<>();
        while (matcher.find()) {
            trxIds.add(matcher.group(1).trim());
        }
        return trxIds;
    }

    public void openTransactionNew() {
        String path = "//td[contains(@class,'NO_OF_ALERTS')]/a[@convert-to-form and starts-with(@href, '/netreveal/screen/view.do') and @title]";
        By linkBy = By.xpath(path);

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
