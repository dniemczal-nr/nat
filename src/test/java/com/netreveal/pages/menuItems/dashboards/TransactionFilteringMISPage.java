package com.netreveal.pages.menuItems.dashboards;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.List;
import java.util.stream.Collectors;

public class TransactionFilteringMISPage extends CommonNetRevealPage<TransactionFilteringMISPage> {

    @FindBy(xpath = "//input[contains(@name,'DATE_TO')]")
    private WebElement alertDateToField;

    @FindBy(xpath = "//input[contains(@name,'DATE_FROM')]")
    private WebElement alertDateFromField;

    @FindBy(xpath = "//table[@class = 'data medium dc-chart']/tbody")
    private WebElement alertsTable;

    @FindBy(xpath = "//span[text() = 'Submit']")
    private WebElement submitButton;

    public static TransactionFilteringMISPage initTransactionFilteringMISPage() {
        return new TransactionFilteringMISPage().get();
    }

    public boolean isColumnPresent(String columnName) {
        By loader = By.xpath("//div[@class = 'loader']");
        By xpath = By.xpath("//div[@class = 'DataTables_sort_wrapper'][text()= '" + columnName + "']");
        By headerRow = By.xpath("//tr[@class = 'header']");
        waits.waitForElementInvisibility(loader);
        waits.waitForElementVisibility(headerRow);
        utils.moveToElement(driver.findElement(headerRow));
        return utils.isElementPresent(xpath);
    }

    public void setAlertDateFieldToFetchDataFromLastTenDays() throws ParseException {
        waits.waitForElementVisibility(alertDateToField);
        String date = alertDateToField.getAttribute("value");
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd/MM/yyyy");
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(simpleDateFormat.parse(date));
        calendar.add(Calendar.DATE, -10);
        waits.waitForElementToBeClickable(alertDateFromField);
        utils.fillTextField(alertDateFromField, simpleDateFormat.format(calendar.getTime()));
    }

    private void setAlertDateFieldToFetchDataFromLastDays(int numberOfDays) throws ParseException {
        waits.waitForElementVisibility(alertDateToField);
        String date = alertDateToField.getAttribute("value");
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("dd/MM/yyyy");
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(simpleDateFormat.parse(date));
        calendar.add(Calendar.DATE, -numberOfDays);
        waits.waitForElementToBeClickable(alertDateFromField);
        utils.fillTextField(alertDateFromField, simpleDateFormat.format(calendar.getTime()));
    }

    public void setAlertDateFieldToFetchDataFromLastDaysAndSubmit(int numberOfDays) throws ParseException {
        setAlertDateFieldToFetchDataFromLastDays(numberOfDays);
        waits.waitForElementToBeClickableAndClick(submitButton);
    }

    public List<String> getValuesFromColumn(String columnName) {
        waits.waitForElementVisibility(alertsTable);
        List<String> columnNamesList = driver.findElements(By.xpath("//th/div"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
        int columnNameIndex = columnNamesList.indexOf(columnName);
        System.out.println(columnNameIndex);
        return alertsTable.findElements(By.xpath("./tr/td[" + (columnNameIndex + 1) + "]"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }
}
