package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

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
    private WebElement selectedRequestsTableBody;

    @FindBy(xpath = "//div[contains(@id, 'SearchResults') and ('interactiveListTable')]")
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
        waits.waitForElementVisibility(selectedRequestsTableBody);
        return utils.isElementPresent(By.xpath("//div[contains(@id, 'SearchResults') and ('interactiveListTable')]"
                + "//th//div[text()='" + columnName + "']"));
    }

    public void searchCplRequestsByStatus(String status) {
        waits.waitForElementVisibility(statusDropdown);
        utils.selectElementByVisibleText(statusDropdown, status);
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void filterRequestsByColumnAndValue(String columnName, String filterValue) {
        waits.waitForElementVisibility(selectedRequestsTableBody);
        WebElement filter = driver.findElement(By.xpath("//input[@title='" + columnName + "']"));
        filter.sendKeys(filterValue);
        utils.waitForTableProcessingToFinish();
    }

    /**
    x
     */
    public void sortRequests(String columnName, String ascOrDesc) {
        waits.waitForElementVisibility(selectedRequestsTableBody);
        WebElement column = selectedRequestsTableBody.findElement(By.xpath("//th//div[text()='" + columnName + "']"));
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
                break;
            default:
                System.out.println("Choose direction: asc or desc");
                break;
        }
        utils.waitForTableProcessingToFinish();
    }

    public void selectRequestInRow(int rowNumber) {
        waits.waitForElementToBeClickableAndClick(selectedRequestsTableBody.findElement(By.xpath(".//tr[" + rowNumber
                + "]//td[1]")));
    }

    public void selectAllVisibleRequests() {
        waits.waitForElementToBeClickableAndClick(checkAllRequests);
    }

    public boolean isAtLeastOneRequestVisible() {
        return utils.isElementPresent(selectedRequestsTableBody.findElement(By.xpath(".//tr[1]")));
    }

    public void saveRequestsIdInRow(int rowNumber) {
        scenarioDataContainer.putValue(requestId,
                selectedRequestsTableBody.findElement(By.xpath(".//tr[" + rowNumber + "]//td[3]")).getText());
    }

    public void perfomAction(String actionButton) {
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.xpath("//span[text()='"
                + actionButton + "']")));
    }

    public String getValueFromColumn(int rowNumber, String columnName) {
        String columnIndex = selectedRequestsTable.findElement(By.xpath(".//div[text()='" + columnName
                + "']/ancestor::th")).getAttribute("data-column-index");
        System.out.println(columnIndex);
        WebElement cell = selectedRequestsTableBody.findElement(By.xpath(
                ".//tr[" + rowNumber + "]//td[" + columnIndex + "]"));
        System.out.println(cell.getText());
        return cell.getText();
    }
}
