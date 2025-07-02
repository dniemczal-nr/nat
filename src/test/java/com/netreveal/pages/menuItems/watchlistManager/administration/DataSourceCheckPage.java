package com.netreveal.pages.menuItems.watchlistManager.administration;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;

public class DataSourceCheckPage extends CommonNetRevealPage<DataSourceCheckPage> {

    public static DataSourceCheckPage initDataSourceCheckPage() {
        return new DataSourceCheckPage().get();
    }

    @FindBy(xpath = "//table[contains(@id,'DataSources_listTable')]")
    private WebElement dataSourceTable;

    @FindBy(xpath = "//table[contains(@id,'Checks_interactiveListTable')]")
    private WebElement detectionCheckTable;

    @FindBy(xpath = "//ul[li/h3[contains(text(),'List Checks')]]/following-sibling::div[1]")
    private WebElement listChecksSection;

    public void checkDataSourceName(String datasource, String sectionName) {
        WebElement element;
        if (sectionName.equals("Data Sources")) {
            element = dataSourceTable.findElement(By.xpath("//span[contains(text(),'" + datasource + "')]"));
            waits.waitForElementToBeClickableAndClick(element);
            waits.waitForElementVisibility(detectionCheckTable);
            waits.waitForSeconds(2);
        } else if (sectionName.equals("Detection Check")) {
            waits.waitForElementVisibility(detectionCheckTable);
            waits.waitForElementVisibility(driver
                    .findElement(By.xpath("//a[contains(text(),'" + datasource + "')]")));
            element = detectionCheckTable.findElement(By.xpath("//a[contains(text(),'" + datasource + "')]"));
            waits.waitForElementToBeClickableAndClick(element);
        } else {
            System.out.println("Section does not exist");
        }
    }

    public void checkDetectionData(List<Map<String, String>> list) {
        WebElement element;
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            element = driver.findElement(By
                    .xpath("//ul[li/h3[contains(text(),'" + field + "')]]/following-sibling::div[1]"));
            if (element.getText().trim().replace("\n"," ").contains(value)) {
                System.out.println("#### Value is correct: " + value);
            } else {
                assert false;
            }
        }
    }

    public void checkDropdown(String dropdown, String value) {
        Select select = new Select(driver.findElement(By
                .xpath("//span[contains(text(),'" + dropdown + "')]/following-sibling::select[1]")));
        assert select.getFirstSelectedOption().getText().equals(value);

    }
}