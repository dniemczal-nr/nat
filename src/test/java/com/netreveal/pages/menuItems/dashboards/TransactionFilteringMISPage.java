package com.netreveal.pages.menuItems.dashboards;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;

public class TransactionFilteringMISPage extends CommonNetRevealPage<TransactionFilteringMISPage> {

    @FindBy(xpath = "//input[contains(@name, 'DATE_TO')]")
    private WebElement alertDateToField;

    @FindBy(xpath = "//input[contains(@name, 'DATE_FROM')]")
    private WebElement alertDateFromField;

    public static TransactionFilteringMISPage initTransactionFilteringMISPage() {
        return new TransactionFilteringMISPage().get();
    }

    public boolean isColumnPresent(String columnName) {
        By loader = By.xpath("//div[@class = 'loader']");
        By xpath = By.xpath("//div[@class = 'DataTables_sort_wrapper'][text() = '" + columnName + "']");
        By headerRow = By.xpath("//tr[@class = 'header']");

        waits.waitForElementInvisibility(loader);
        waits.waitForElementVisibility(headerRow);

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
}
