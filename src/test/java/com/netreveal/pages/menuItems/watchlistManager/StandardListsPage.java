package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.StandardListRow;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

public class StandardListsPage extends CommonNetRevealPage<StandardListsPage> {

    @FindBy(xpath = "//table[contains(@id, 'StdList_listTable')]/tbody")
    private WebElement listDataTableBody;

    @FindBy(xpath = "//table[contains(@id, 'interactiveListTable')]")
    private WebElement listTable;

    @FindBy(xpath = "//table[contains(@id, 'interactiveListTable')]//input[contains(@title, 'List Name')]")
    private WebElement listNameFilter;

    @FindBy(xpath = "//table[contains(@id, 'StdList_listTable')]//tbody//tr[contains(@id, 'HeaderRow')]")
    private WebElement listDataTableHead;

    @FindBy(xpath = "//table[contains(@id, 'SearchIndexes')]//tbody")
    private WebElement indexesDataTableBody;

    @FindBy(xpath = "//td[contains(text(),'REMARKS')]/..//input")
    private WebElement remarksInputField;

    @FindBy(xpath = "//td[contains(text(),'COUNTRY_NAME')]/..//input[@type='text']")
    private WebElement countryNameInputField;

    @FindBy(xpath = "//td/u[contains(text(),'ENTITY_ID')]/../..//input")
    private WebElement entityIdInputField;

    @FindBy(xpath = "//input[@type='submit' and @value='Ok']")
    private WebElement saveButton;

    @FindBy(xpath = "//span//img[@alt='Add Row']")
    private WebElement addRowIcon;

    @FindBy(xpath = "//div[contains(@id, 'EditRow')]//iframe")
    private WebElement modifyIframe;

    @FindBy(xpath = "//div[contains(@id, 'createrow')]//iframe")
    private WebElement createRowIframe;

    @FindBy(xpath = "//img[@alt='Refresh']")
    private WebElement refreshButton;

    @FindBy(xpath = "//a[@title='Go To Next Page']")
    private WebElement goToNextPageButton;

    @FindBy(xpath = "//div[contains(@id, 'load')]")
    private WebElement processing;

    @FindBy(xpath = "//span[contains(@id, 'Row_Delete') and text()='Delete']")
    private WebElement confirmDeleteButton;

    @FindBy(xpath = "//span[text()='Build Index']")
    private WebElement confirmRebuildButton;

    @FindBy(xpath = "//img[@alt='Rebuild Indexes']")
    private WebElement rebuildAllIndexesButton;

    public static StandardListsPage initStandardListsPage() {
        return new StandardListsPage().get();
    }

    public void startEditingFirstEntry() {
        waits.waitForElementVisibility(listDataTableBody);
        listDataTableBody.findElement(By.xpath("(//img[@title='Edit Row'])[1]")).click();
        waits.waitForElementVisibility(modifyIframe);
        driver.switchTo().frame(modifyIframe);
    }

    public List<String> getRemarks() {
        waits.waitForElementVisibility(listDataTableBody);
        return utils.getMapsFromTable(listDataTableBody, listDataTableHead).stream()
                .map(row -> row.get("REMARKS"))
                .collect(Collectors.toList());
    }

    public void editRemarks(String remarks) {
        waits.waitForElementVisibility(remarksInputField);
        remarksInputField.clear();
        remarksInputField.sendKeys(remarks);
        saveButton.click();
        driver.switchTo().defaultContent();
    }

    public void clickOnAddRowIcon() {
        waits.waitForElementToBeClickableAndClick(addRowIcon);
        waits.waitForElementVisibility(createRowIframe);
        driver.switchTo().frame(createRowIframe);
    }

    public void addRow(StandardListRow standardListRow) {
        waits.waitForElementVisibility(entityIdInputField);
        entityIdInputField.sendKeys(standardListRow.getEntityId());
        countryNameInputField.sendKeys(standardListRow.getCountryName());
        saveButton.click();
        driver.switchTo().defaultContent();
    }

    public void deleteRowByCountryName(String countryName) {
        waits.waitForElementVisibility(listDataTableBody);
        String deleteRowIcon = String.format(
                "(//td[contains(text(),'%s')]/..//img[@title='Delete Row'])[1]", countryName);
        while (!utils.isElementPresent(By.xpath(deleteRowIcon))) {
            goToNextPageButton.click();
            utils.waitForTableProcessingToFinish();
        }
        driver.findElement(By.xpath(deleteRowIcon)).click();
        waits.waitForElementToBeClickableAndClick(confirmDeleteButton);
    }

    public List<String> getAllCountryNames() {
        waits.waitForElementVisibility(listDataTableBody);
        List<Map<String, String>> dataTableData = new LinkedList<>(utils.getMapsFromTable(
                listDataTableBody, listDataTableHead));
        while (utils.isElementPresent(goToNextPageButton)) {
            goToNextPageButton.click();
            utils.waitForTableProcessingToFinish();
            waits.waitForElementVisibility(listDataTableBody);
            waits.waitForElementVisibility(By.xpath("//div[contains(@id, 'ListData_StdList') "
                    + "and @style ='opacity: 1;']"));
            dataTableData.addAll(utils.getMapsFromTable(listDataTableBody, listDataTableHead));
        }
        return dataTableData.stream().map(row -> row.get("COUNTRY_NAME")).collect(Collectors.toList());
    }

    public void rebuildIndex(String indexName) {
        waits.waitForElementVisibility(indexesDataTableBody);
        String xPath = String.format(".//td[text()='%s']/..//img[@title='Build Index']", indexName);
        indexesDataTableBody.findElement(By.xpath(xPath)).click();
        waits.waitForElementToBeClickableAndClick(confirmRebuildButton);
    }

    public LocalDateTime getLastBuildTimeOfIndex(String indexName) {
        waits.waitForElementVisibility(indexesDataTableBody);
        String xPath = String.format(".//td[text()='%s']/../td[contains(@class, 'LastBuildTime')]", indexName);
        String dateFormat = "dd/MM/yyyy HH:mm:ss";
        DateTimeFormatter dateTimeFormatter = DateTimeFormatter.ofPattern(dateFormat);
        refreshButton.click();
        return LocalDateTime.parse(indexesDataTableBody.findElement(By.xpath(xPath)).getText(), dateTimeFormatter);
    }

    public void openListByName(String listName) {
        waits.waitForElementVisibility(listTable);
        utils.waitForTableProcessingToFinish();
        listNameFilter.sendKeys(listName);
        utils.waitForTableProcessingToFinish();
        WebElement list = listTable.findElement(By.xpath(".//a[text() = '" + listName + "']"));
        waits.waitForElementToBeClickableAndClick(list);
    }

    public void rebuildAllIndexes() {
        waits.waitForElementToBeClickableAndClick(rebuildAllIndexesButton);
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.linkText("Rebuild Indexes")));
    }

    public boolean isRebuildIndexesButtonPresent() {
        waits.waitForElementVisibility(By.xpath("//a[text() = 'List Filters']"));
        return utils.isElementPresent(rebuildAllIndexesButton);
    }

    public void deleteEveryRowWithCountryNameEqualToPhrase(String phrase) throws InterruptedException {
        for (int i = 19; i >= 0; i--) {
            waits.waitForElementVisibility(listDataTableHead);
            String autoTestCountryPath = "//table[contains(@id,'ListData')]/tbody/tr[contains(@id,'Listrow" + i
                    + "')]/td[contains(text(),'" + phrase + "')]";
            if (utils.isElementPresent(By.xpath(autoTestCountryPath))) {
                String deletePath = "//table[contains(@id,'ListData')]/tbody/tr[contains(@id,'Listrow" + i
                        + "')]//img[contains(@alt,'Delete Row')]";
                waits.waitForElementToBeClickableAndClick(By.xpath(deletePath));
                waits.waitForElementToBeClickableAndClick(confirmDeleteButton);
            }
        }
    }
}