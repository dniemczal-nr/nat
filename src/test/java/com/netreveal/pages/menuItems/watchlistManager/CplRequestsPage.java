package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CplRequestsPage extends CommonNetRevealPage<CplRequestsPage> {

    @FindBy(xpath = "//select[@name='STATUS_CODE']")
    private WebElement statusDropdown;

    @FindBy(xpath = "//span[text()='Search']")
    private WebElement searchButton;

    @FindBy(xpath = "//span[text()='Clear']")
    private WebElement clearButton;

    @FindBy(xpath = "//span[text()='Reject']")
    private WebElement rejectButton;

    @FindBy(xpath = "//span[text()='Add']")
    private WebElement addButton;

    @FindBy(xpath = "//div[contains(@id, 'SearchResults') and ('interactiveListTable')]//tbody")
    private WebElement selectedRequestsTable;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')][contains(@class,'disabled')]")
    private WebElement nextPageDisabled;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextPageButton;

    @FindBy(xpath = "//input[@class='checkAll']")
    private WebElement checkAllRequests;

    public static CplRequestsPage initCplRequestsPage() {
        return new CplRequestsPage().get();
    }

    public boolean isColumnPresentInSelectedRequestsTable(String columnName) {
        waits.waitForElementVisibility(selectedRequestsTable);
        return utils.isElementPresent(By.xpath("//div[contains(@id, 'SearchResults') and ('interactiveListTable')]"
                + "//tbody//th//div[text()='" + columnName + "']"));
    }

    public void searchCplRequestsByStatus(String status) {
        waits.waitForElementVisibility(statusDropdown);
        utils.selectElementByVisibleText(statusDropdown, status);
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void filterRequestsByColumnAndValue(String columnName, String filterValue) {
        waits.waitForElementVisibility(selectedRequestsTable);
        WebElement filter = driver.findElement(By.xpath("//input[@title='" + columnName + "']"));
        filter.sendKeys(filterValue);
        utils.waitForTableProcessingToFinish();
    }

    public void sortRequests(String columnName, String ascOrDesc) {
        waits.waitForElementVisibility(selectedRequestsTable);
        WebElement column = selectedRequestsTable.findElement(By.xpath("//th//div[text()='" + columnName + "']"));
        WebElement sortAscending = column.findElement(By.xpath("./ancestor::th[contains(@class,'desc')]"));
        WebElement sortDescending = column.findElement(By.xpath("./ancestor::th[contains(@class,'asc')]"));
        waits.waitForElementToBeClickableAndClick(column);
        utils.waitForTableProcessingToFinish();
        switch (ascOrDesc.toLowerCase()) {
            case "asc":
                if (utils.isElementPresent(sortAscending)) {
                    sortAscending.click();
                }
                break;
            case "desc":
                if (utils.isElementPresent(sortDescending)) {
                    sortDescending.click();
                }
        }
        utils.waitForTableProcessingToFinish();
    }

    public void selectFirstVisibleRequest() {
        waits.waitForElementToBeClickableAndClick(selectedRequestsTable.findElement(By.xpath(".//tr[1]//td[1]")));
    }

    public void selectAllVisibleRequests() {
        waits.waitForElementToBeClickableAndClick(checkAllRequests);
    }

    public boolean isAtLeastOneRequestVisible(){
       return utils.isElementPresent(selectedRequestsTable.findElement(By.xpath(".//tr[1]")));
    }
}
