package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

import static com.netreveal.support.ScenarioDataContainer.Property.requestId;

public class CplRequestsPage extends CommonNetRevealPage<CplRequestsPage> {

    @FindBy(xpath = "//select[@name='STATUS_CODE']")
    private WebElement statusDropdown;

    @FindBy(xpath = "//span[text()='Search']")
    private WebElement searchButton;

    @FindBy(xpath = "//span[text()='Clear']")
    private WebElement clearButton;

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

    public List<String> getListOfSelectedRequestsTableColumns() {
        return utils.getListOfTableColumns(selectedRequestsTable);
    }

    public void searchCplRequestsByStatus(String status) {
        waits.waitForElementVisibility(statusDropdown);
        utils.selectElementByVisibleText(statusDropdown, status);
        waits.waitForElementToBeClickableAndClick(searchButton);
        utils.waitForTableProcessingToFinish();
    }

    public void openRequestInRow(int rowNumber) {
        waits.waitForElementVisibility(selectedRequestsTableBody);
        waits.waitForElementToBeClickableAndClick(selectedRequestsTableBody.findElement(By.xpath(".//tr[" + rowNumber
                + "]//td[2]/a")));
    }

    public boolean isAtLeastOneRequestVisible() {
        waits.waitForElementVisibility(selectedRequestsTableBody);
        return utils.isElementPresent(selectedRequestsTableBody.findElement(By.xpath(".//tr[1]//td[2]/a")));
    }

    public void saveRequestsIdInRow(int rowNumber) {
        waits.waitForElementVisibility(selectedRequestsTableBody);
        scenarioDataContainer.putValue(requestId,
                selectedRequestsTableBody.findElement(By.xpath(".//tr[" + rowNumber + "]//td[2]/a")).getText());
    }

    public void perfomKeyAction(String actionButton) {
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.xpath("//span[text()='"
                + actionButton + "']")));
    }

    public String getValueFromColumn(int rowNumber, String columnName) {
        int columnIndex = Integer.parseInt(selectedRequestsTable.findElement(By.xpath(".//div[text()='" + columnName
                + "']/ancestor::th")).getAttribute("data-column-index"));
        WebElement cell = selectedRequestsTableBody.findElement(By.xpath(
                ".//tr[" + rowNumber + "]//td[" + (columnIndex + 1) + "]"));
        return cell.getText();
    }

    public void chooseElementFromStatusDropdown(String value) {
        utils.selectElementByVisibleText(statusDropdown, value);
    }

    public int getNumberOfElementsFromStatusDropdown() {
        return utils.getNumberOfDropdownElements(statusDropdown);
    }
}
