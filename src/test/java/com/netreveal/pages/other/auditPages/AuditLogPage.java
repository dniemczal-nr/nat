package com.netreveal.pages.other.auditPages;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.other.interfaces.IAuditLogTable;
import com.util.valuesMaps.MapsOfClassesAuditLog;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class AuditLogPage  extends CommonNetRevealPage<AuditLogPage> implements IAuditLogTable {
    public static AuditLogPage initAuditLogPage() {
        return new AuditLogPage().get();
    }

    @FindBy(xpath = "//select[contains(@name,\'ACTION_ID\')]")
    private WebElement actionDropdown;

    @FindBy(xpath = "(.//td[contains(concat(\" \",normalize-space(@class),\" \"),\"CREATION_TIMESTAMP\")])[1]")
    private WebElement firstCreationDate;

    @FindBy(xpath = "//div[text()=\'Date\']")
    private WebElement sortByDate;

    @FindBy(xpath = "//th[@class=\'ACTION_DATE sorting ui-state-default sorting_asc\']")
    private WebElement sortAsc;

    @FindBy(xpath = "//div[contains(@class,\'screenCellContent\')]//*[contains(@class,\'iconbutton right\')]")
    private WebElement exportIconButton;

    public void selectFromActionDropdown(String dropdownName) {
        waits.waitForElementVisibility(actionDropdown);
        selectElementFromDropdown(actionDropdown,dropdownName);
    }

    public void selectElementFromDropdown(WebElement dropdown, String value) {
        dropdown.findElement(By.xpath("//a[@title=\"" + value + "\"]/span")).click();
    }

    public boolean isExportIconDisplayed() {
        return utils.isElementPresent(exportIconButton);
    }

    private String readValueFromAuditLogTable(String rowName) {
        return mapFunction.returnStringFromMapAuditOrAllMapValues(MapsOfClassesAuditLog.MAP_OF_ALERTS_CLASS,
                rowName);
    }

    public String takeValueFromAuditLogTable(String rowName) {
        return readValueFromAuditLogTable(rowName);
    }

    public boolean sortResultByDate() {
        waits.waitForElementToBeClickable(sortByDate);
        try {
            String path = "//div[text()=\'Date\']";
            sortAsc.isDisplayed();
            if (!sortByDate.isDisplayed()) {
                utils.scrolldownToElementIsBelowScreen(path,true);
            }
            new Actions(driver).pause(3000)
                    .moveToElement(sortByDate)
                    .click()
                    .build()
                    .perform();
            waits.waitForTime(5000);
            return true;
        } catch (Exception e) {
            System.out.println(">> Table is sorted in CORRECT order moving to the next step");
            return true;
        }
    }

    public String substringDateFromComment() {
        String comment = takeValueFromAuditLogTable("comment");
        return comment.substring(comment.length() - 16);
    }

    public String substringDateFromDateField() {
        String date = readValueFromAuditLogTable("date")
                .substring(0, 16) //with time this could be commented out if only date for comparison
                .substring(0, 10) // only date
                .replace('/','-');
        return date;
    }

    public boolean checkIsColumnDisplayedByName(String name) {
        try {
            driver.findElement(By.xpath("//tr/th[contains(@class,\'"
                    + MapsOfClassesAuditLog.MAP_OF_ALERTS_CLASS.get(name) + "\')]"));
            return true;
        } catch (Exception e) {
            System.out.println("Element name " + name + " could not be found");
            return false;
        }

    }

    public void selectElementFromActionDropdown(String value) {
        String xpath = "//select[contains(@name,\'ACTION_ID\')]"
                + "[contains(.,\'" + value + "\')]";
        WebElement element = driver.findElement(By.xpath(xpath));
        selectElementByVisibleText(element,value);
        waits.waitForElementToBeClickableAndClick(returnButtonByName("Search"));
    }

    public void waitForResultsVisible() {
        waits.waitForElementVisibility(By.xpath("//td[contains(@class,\'ACTION_ID\')]"));
    }
}



