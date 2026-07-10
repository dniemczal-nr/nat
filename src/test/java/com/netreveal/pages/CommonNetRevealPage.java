package com.netreveal.pages;

import com.frameworkium.core.ui.pages.*;
import com.netreveal.support.*;
import com.util.DownloadHelper;
import org.openqa.selenium.*;
import org.openqa.selenium.support.*;

import java.util.*;
import java.util.stream.Collectors;

public class CommonNetRevealPage<T extends CommonNetRevealPage<T>> extends BasePage<T> {
    private static final String sHeaderPath = "//h1";
    private static final String sAlternativeHeaderId = "content";
    public ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    public Utils utils = new Utils();
    public Waits waits = new Waits();
    @FindBy(xpath = ".//div[contains(@class, 'dataTables_processing')]")
    protected WebElement processingTable;
    @FindBy(xpath = "//div[contains(@class,'notification warning')]//p[contains(text(),'locked')] "
            + "| //div[contains(@class,'notification warning')]//p[contains(text(),'in use by other')]")
    protected WebElement entityLockedNotification;
    @FindBy(xpath = "//td[contains(text(),'No records found')]")
    protected WebElement noRecordsFound;
    @FindBy(xpath = sHeaderPath)
    private WebElement header;
    @FindBy(id = sAlternativeHeaderId)
    private WebElement alternativeHeader;
    @FindBy(id = "screenId")
    private WebElement footer;
    @FindBy(xpath = "//div[@class='pi-button-body']")
    private WebElement ftsSearchButton;
    @FindBy(xpath = "//input[@class='nw-search-box-input pi-text-box']")
    private WebElement ftsSearchTextBox;
    @FindBy(id = "back")
    private WebElement backButton;
    @FindBy(xpath = "//a[contains(@title, 'Refresh')]")
    private WebElement refreshButton;
    @FindBy(xpath = "(//div[contains(@class, 'error' ) or contains(@class, 'warning')])")
    private WebElement errorOrWarningMessage;
    @FindBy(xpath = "//div[contains(@class, 'ab-notification')]")
    private WebElement notificationMessage;
    @FindBy(xpath = "//nav[contains(@id,'mainMenu')]")
    private WebElement navigationMenu;
    @FindBy(xpath = "//a[contains(@id,'import')]")
    private WebElement importList;
    @FindBy(xpath = "//a[contains(@id,'export')]")
    private WebElement exportList;
    @FindBy(xpath = "//a[contains(@id,'addrow')]")
    private WebElement addRow;
    @FindBy(xpath = "//table[contains(@class,'shared-list-data-table-wrapper')]//tbody/tr[1]//span[@title='Click to edit']")
    private WebElement editFirstRowListPage;
    @FindBy(xpath = "//a[contains(@id,'Yes')]/span")
    private WebElement yesButtonOnConfirmationDialog;
    @FindBy(xpath = "//a[contains(@id,'No')]/span")
    private WebElement noButtonOnConfirmationDialog;
    @FindBy(xpath = "//table[contains(@class,'data medium shared-list-data-table')]//tbody/tr[1]/td[1]")
    private WebElement editFirstCellListPage;
    @FindBy(xpath = "//table[contains(@class,'data medium shared-list-data-table')]//tbody/tr[1]/td[2]")
    private WebElement editSecondCellListPage;
    @FindBy(xpath = "//table[contains(@class,'data medium shared-list-data-table')]//tbody/tr[1]/td[3]")
    private WebElement editThirdCellListPage;
    @FindBy(xpath = "//table[contains(@class,'data medium shared-list-data-table')]//tbody/tr[1]/td[4]")
    private WebElement editFourthCellListPage;
    @FindBy(xpath = "//a[@id='SYSWLMAP__DCMgr_Checkstab']")
    private WebElement detectionCheckName;
    @FindBy(xpath = "(//td[@class='mainScreenTableCell opened_horizontal']//span[@class='ab-value ab-read-only'])[1]")
    private WebElement wlmDetectionCheckName;
    @FindBy(xpath = "//a[contains(@class,'next')]")
    private WebElement nextPageButton;

    @FindBy(xpath = "//div[contains(@class,'success')]")
    private WebElement successLabel;

    @FindAll({
            @FindBy(xpath = "//td[contains(@class, 'CHECK_NAME')]")
    })
    private List<WebElement> allDataSourceCheckNames;

    @FindAll({
            @FindBy(xpath = "//h3[contains(text(),'Data Source Conditions')]//ancestor::ul//following-sibling::div[1]//div[contains(@class,'ab-ruleset-')]")
    })
    private List<WebElement> dataSourceConditions;

    @FindAll({
            @FindBy(xpath = "//h3[contains(text(),'List Checks')]//ancestor::ul//following-sibling::div[1]//div[contains(@class,'ab-ruleset-')]")
    })
    private List<WebElement> listCheckConditions;


    public static <T extends CommonNetRevealPage<T>> CommonNetRevealPage<T> initCommonNetRevealPage() {
        return new CommonNetRevealPage<T>().get();
    }

    public String getsHeaderPath() {
        return sHeaderPath;
    }

    public String getsAlternativeHeaderId() {
        return sAlternativeHeaderId;
    }

    public WebElement getHeader() {
        return header;
    }

    public WebElement getFooter() {
        return footer;
    }

    private WebElement getFtsSearchButton() {
        return ftsSearchButton;
    }

    private WebElement getFtsSearchTextBox() {
        waits.waitForElementToBeClickable(ftsSearchTextBox);
        return ftsSearchTextBox;
    }

    public void searchUsingFreeTextSearch(String name) {
        getFtsSearchButton().click();
        getFtsSearchTextBox().clear();
        getFtsSearchTextBox().sendKeys(name);
        getFtsSearchButton().click();
    }

    public String getPageFooter() {
        return getFooter().getText();
    }

    public String getPageHeader() {
        waits.waitForProcessingToFinish(processingTable);
        return getHeader().getText();
    }

    public void clickBackButton() {
        waits.waitForElementToBeClickableAndClick(backButton);
        waits.waitForProcessingToFinish(processingTable);
    }

    public void clickImportButton() {
        waits.waitForElementToBeClickableAndClick(importList);
    }

    public void clickExportButton() {
        waits.waitForElementToBeClickableAndClick(exportList);
    }

    public void clickEditButtonFirstRow() {
        waits.waitForElementToBeClickableAndClick(editFirstRowListPage);
    }

    public void clickAddRowButton() {
        waits.waitForElementToBeClickableAndClick(addRow);
    }

    public void clickEditFirstCell() {
        waits.waitForElementToBeClickableAndClick(editFirstCellListPage);
    }

    public void clickEditSecondCell() {
        waits.waitForElementToBeClickableAndClick(editSecondCellListPage);
    }

    public void clickEditThirdCell() {
        waits.waitForElementToBeClickableAndClick(editThirdCellListPage);
    }

    public void clickEditFourthCell() {
        waits.waitForElementToBeClickableAndClick(editFourthCellListPage);
    }

    public void clickYesButton() {
        waits.waitForElementToBeClickableAndClick(yesButtonOnConfirmationDialog);
    }

    public void clickNoButton() {
        waits.waitForElementToBeClickableAndClick(noButtonOnConfirmationDialog);
    }

    public WebElement getBackButton() {
        return backButton;
    }

    public void clickRefreshButton() {
        waits.waitForElementToBeClickableAndClick(refreshButton);
    }

    public void expandAllCollapsedElementsOnPageWithIterator() {
        String xpath = "//a[contains(@class,'collapsed')]";
        List<WebElement> elements = driver.findElements(By.xpath(xpath));
        Iterator itr = elements.iterator();
        waits.waitForElementToBeClickable(elements.get(0));
        itr.next();
        for (WebElement element : elements) {
            waits.waitForElementToBeClickableAndClick(element);
            if (itr.hasNext()) {
                waits.waitForElementVisibility((WebElement) itr.next());
            }
        }
    }

    public void expandAllCollapsedElementsOnPage() {
        waits.waitForElementVisibility(By.xpath("//table[contains(@class, 'mainScreenTable')]"));
        By xpath = By.xpath("//a[contains(@class,'collapsed')]");
        List<WebElement> elements = driver.findElements(xpath);
        for (WebElement element : elements) {
            try {
                Thread.sleep(500);
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
            waits.waitForElementToBeClickableAndClick(element);
        }
    }

    public boolean isEntityLockedNotificationPresent() {
        waits.waitForProcessingToFinish(processingTable);
        return utils.isElementPresent(entityLockedNotification);
    }

    public boolean isErrorOrWarningMessagePresent() {
        return utils.isElementPresent(errorOrWarningMessage);
    }

    public String getNotificationMessage() {
        return notificationMessage.getText();
    }

    public WebElement getErrorOrWarningMessageWebElement() {
        return errorOrWarningMessage;
    }

    public void logThatEntityIsLocked() throws Exception {
        logger.error(" <<< Entity IS LOCKED by another process >>> ");
        throw new Exception();
    }

    public boolean isItemPresent(String pathToMenuItem) {
        WebElement iterElement = navigationMenu;
        for (Iterator<String> it = Arrays.stream(pathToMenuItem.split("->")).iterator(); it.hasNext(); ) {
            String submenuText = it.next();
            if (it.hasNext()) {
                iterElement = getSubmenuByText(iterElement, submenuText);
            } else {
                iterElement = getLastLevelMenuItem(iterElement, submenuText);
            }
            if (iterElement == null) {
                return false;
            }
        }
        return true;
    }

    public boolean isSubmenuPresent(String pathToSubmenu) {
        WebElement iterElement = navigationMenu;
        for (Iterator<String> it = Arrays.stream(pathToSubmenu.split("->")).iterator(); it.hasNext(); ) {
            String submenuText = it.next();
            iterElement = getSubmenuByText(iterElement, submenuText);
            if (iterElement == null) {
                return false;
            }
        }
        return true;
    }

    private WebElement getSubmenuByText(WebElement iterElement, String submenuText) {
        WebElement toReturn = null;
        try {
            toReturn = iterElement.findElement(By.xpath("./div/ul/li/span[text()='" + submenuText + "']/.."));
        } catch (org.openqa.selenium.NoSuchElementException e) {
            logger.info("No element: " + submenuText);
        }
        return toReturn;
    }

    private WebElement getLastLevelMenuItem(WebElement iterElement, String submenuText) {
        WebElement toReturn = null;
        try {
            toReturn = iterElement.findElement(By.xpath("./div/ul/li/a[text()='" + submenuText + "']"));
        } catch (org.openqa.selenium.NoSuchElementException e) {
            logger.info("No element: " + submenuText);
        }
        return toReturn;
    }

    public String getDetectionCheckName() {
        waits.waitForElementVisibility(detectionCheckName);
        return detectionCheckName.getText();
    }

    public List<String> getAllDetectionCheckRuleName() {
        List<String> allRuleNames = new ArrayList<>();
        while (true) {
            waits.waitForProcessingToFinish(processingTable);
            allRuleNames.addAll(
                    allDataSourceCheckNames.stream()
                            .map(WebElement::getText)
                            .map(String::trim)
                            .collect(Collectors.toList())
            );
            if (!nextPageButton.isEnabled()
                    || nextPageButton.getAttribute("class").contains("disabled")) {
                break;
            }
            WebElement firstElement = allDataSourceCheckNames.get(0);
            nextPageButton.click();
            waits.waitForProcessingToFinish(processingTable);
            waits.waitForElementInvisibility(firstElement);
        }
        return allRuleNames;
    }

    public void filterStatusColumnWithValue(String value) {
        String filterInputXpath = "//input[@title='Status']";
        WebElement filterInput = driver.findElement(By.xpath(filterInputXpath));
        filterInput.clear();
        filterInput.sendKeys(value);
        waits.waitForProcessingToFinish(processingTable);
    }

    public void clickOnDetectionCheckRuleName(String ruleName) {
        String rule = String.format("//a[contains(text(),'%s')]", ruleName);
        waits.waitForElementVisibility(By.xpath(rule));
        driver.findElement(By.xpath(rule)).click();
    }

    public String getDataSourceConditions() {
        waits.waitForElementVisibility(dataSourceConditions.get(0));
        return dataSourceConditions.stream()
                .map(e -> e.getText().replaceAll("\\s+", " ").trim())
                .collect(Collectors.joining(" "));
    }

    public String getListCheckConditions() {
        waits.waitForElementVisibility(listCheckConditions.get(0));
        return listCheckConditions.stream()
                .map(e -> e.getText().replaceAll("\\s+", " ").trim())
                .collect(Collectors.joining(" "));
    }

    public String getWlmDetectionCheckName() {
        waits.waitForElementVisibility(wlmDetectionCheckName);
        return wlmDetectionCheckName.getText();
    }

    public void verifyWorkflowActionCompletion() {
        String successLabelExpected = "CFG-20009 - Workflow action completed.";
        String actualText = successLabel.getText().replace("\n", "").replace("\r", "").trim();
        if (!actualText.equalsIgnoreCase(successLabelExpected)) {
            throw new AssertionError("Workflow action not completed! Expected: '" + successLabelExpected + "', but found: '" + actualText + "'.");
        }
    }

    public void validatePdfIsDownloadedSuccessfully(String filename , WebElement documentLink) {
        DownloadHelper downloadHelper = new DownloadHelper();
        try {
            downloadHelper.waitForFileDownload();
            if (!downloadHelper.isReportPdfDownloaded()) {
                throw new RuntimeException("Report PDF was not downloaded successfully");
            }
        } catch (Exception ex) {
            try {
                String href = documentLink.getAttribute("href");
                downloadHelper.verifyDownloadedFileName(driver, href, filename);
            } catch (Exception e) {
                throw new RuntimeException("Error verifying downloaded file name", e);
            }
        }
    }
}