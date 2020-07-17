package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class DataSourceManagerPage extends CommonNetRevealPage<DataSourceManagerPage> {
    @FindBy(xpath = "//table[contains(@id, 'DS_Fields')]")
    private WebElement dataSourceFieldsTable;

    public static DataSourceManagerPage initDataSourceManagerPage() {
        return new DataSourceManagerPage().get();
    }

    public List<String> getListOfTableColumns() {
        waits.waitForElementVisibility(dataSourceFieldsTable);
        return Utils.getColumnNamesFromTable(dataSourceFieldsTable);
    }

}
