package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import com.netreveal.support.pages.DataSourceManagerCheck;
import com.netreveal.support.pages.DataSourceManagerCheckCondition;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class DataSourceManagerPage extends CommonNetRevealPage<DataSourceManagerPage> {
    @FindBy(xpath = "//span[contains(@id, 'Add')]")
    private WebElement addCheckButton;

    @FindBy(xpath = "//img[contains(@alt, 'Data Source Condition')]")
    private WebElement addDataSourceConditionButton;

    @FindBy(xpath = "//input[@name='name']")
    private WebElement checkName;

    @FindBy(xpath = "//input[contains(@id, 'Checks_Name')]")
    private WebElement checkNameFilterInput;

    @FindBy(xpath = "//table[contains(@id, 'Checks')]/tbody")
    private WebElement checkTableBody;

    @FindBy(xpath = "//select[contains(@name, 'dataSourceField')]")
    private WebElement dataSourceConditionFieldDropdown;

    @FindBy(xpath = "//select[contains(@name, 'compareType')]")
    private WebElement dataSourceConditionIsDropdown;

    @FindBy(xpath = "//form[contains(@name, 'dataSource')]/input[contains(@name, 'value')]")
    private WebElement dataSourceConditionValueField;

    @FindBy(xpath = "//table[contains(@id, 'DS_Fields')]")
    private WebElement dataSourceFieldsTable;

    @FindBy(xpath = "//textarea[@name='description']")
    private WebElement description;

    @FindBy(xpath = "//input[@type='submit' and @value='Ok']")
    private WebElement okButton;

    @FindBy(xpath = "//input[@type='submit' and @value='Save']")
    private WebElement saveButton;

    @FindBy(xpath = "//input[@name ='value']")
    private WebElement valueInput;

    @FindBy(xpath = "//div[contains(@id,'Popup')]//span[text() = 'Delete']")
    private WebElement popupDeleteButton;

    public static DataSourceManagerPage initDataSourceManagerPage() {
        return new DataSourceManagerPage().get();
    }

    public List<String> getListOfTableColumns() {
        waits.waitForElementVisibility(dataSourceFieldsTable);
        return Utils.getColumnNamesFromTable(dataSourceFieldsTable);
    }

    public void clickAddCheckButton() {
        waits.waitForElementToBeClickableAndClick(addCheckButton);
    }

    public void addCheck(DataSourceManagerCheck check) {
        utils.fillTextField(checkName, check.getCheckName());
        utils.fillTextField(description, check.getDescription());
        waits.waitForElementToBeClickableAndClick(okButton);
    }

    public void addSourceCondition(DataSourceManagerCheckCondition checkCondition) {
        waits.waitForElementToBeClickableAndClick(addDataSourceConditionButton);
        utils.selectElementByVisibleText(dataSourceConditionFieldDropdown, checkCondition.getDataSourceField());
        utils.selectElementByVisibleText(dataSourceConditionIsDropdown, checkCondition.getIsField());
        utils.fillTextField(dataSourceConditionValueField, checkCondition.getValue());
        okButton.click();
    }

    public void save() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void filterByCheckName(String name) {
        waits.waitForElementToBeClickable(checkNameFilterInput);
        utils.fillTextField(checkNameFilterInput, name);
        utils.waitForTableProcessingToFinish();
    }

    public void deleteFirstMatchedCheck() {
        waits.waitForElementToBeClickable(checkTableBody);
        checkTableBody.findElements(By.tagName("tr")).get(0).findElement(By.xpath(".//img[@alt='Delete']")).click();
        waits.waitForElementToBeClickableAndClick(popupDeleteButton);
    }

    public boolean isTableContainingText(String expectedText) {
        waits.waitForElementToBeClickable(checkTableBody);
        return checkTableBody.getText().contains(expectedText);
    }
}
