package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AuditLogSearchPage extends CommonNetRevealPage<AuditLogSearchPage> {
    public static AuditLogSearchPage initAuditLogSearchPage() {
        return new AuditLogSearchPage().get();
    }

    @FindBy(xpath = "//input[contains(@id, 'AuditLogSearchDate__TO')]")
    private WebElement dateRangeToField;

    @FindBy(xpath = "//img[contains(@title, 'Date/Time Range To')]")
    private WebElement dateRangeToCalendarButton;

    @FindBy(xpath = "//button[text() = 'Now']")
    private WebElement calendarNowButton;

    @FindBy(xpath = "//span[text() = 'Search']")
    private WebElement searchButton;

    public void selectCurrentDateAndTimeForDateTimeRangeField() {
        waits.waitForElementToBeClickableAndClick(dateRangeToCalendarButton);
        waits.waitForElementToBeClickableAndClick(calendarNowButton);
    }

    public void clickOnSearchButton() {
        waits.waitForElementToBeClickableAndClick(searchButton);
        utils.waitForTableProcessingToFinish();
    }

    public boolean isAnyRowFoundInUserActivityTable() {
        By xpath = By.xpath("//table[contains(@id, 'SearchUserActivity')]//tr[not(contains(@id, 'HeaderRow'))]");
        return utils.isElementPresent(xpath);
    }
}
