package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class DataSourceManagerPage extends CommonNetRevealPage<DataSourceManagerPage> {
    @FindBy(xpath = "//table[contains(@id, 'DS_Fields')]")
    private WebElement dataSourceFieldsTable;

    @FindBy(xpath = "//span[contains(@id, 'Add')]")
    private WebElement addCheckButton;

    @FindBy(xpath = "//input[@name='name']")
    private WebElement checkName;

    @FindBy(xpath = "//textarea[@name='description']")
    private WebElement description;

    @FindBy(xpath = "//input[@type='submit' and @value='Ok']")
    private WebElement okButton;

    @FindBy(xpath = "//input[@type='submit' and @value='Save']")
    private WebElement saveButton;

    @FindBy(xpath = "//img[@alt='Delete']")
    private WebElement deleteButton;

    @FindBy(xpath = "//input[contains(@id, 'Checks_Name')]")
    private WebElement checkNameFilterInput;

    @FindBy(xpath = "//img[contains(@alt, 'Data Source Condition')]")
    private WebElement addDataSourceConditionButton;

    @FindBy(xpath = "//input[@name ='value']")
    private WebElement valueInput;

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

    public void addCheck(List<Map<String, String>> asMaps) {
        utils.fillTextField(checkName, "TestCheck");
        utils.fillTextField(description, "desc");
        waits.waitForElementToBeClickableAndClick(okButton);
    }

    public void addSourceCondition(List<Map<String, String>> asMaps) {
        waits.waitForElementToBeClickableAndClick(addDataSourceConditionButton);
    }
}
