package com.netreveal.pages.other.auditPages;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.other.interfaces.IAuditLogTable;
import com.util.valuesMaps.MapsOfClassesAuditLog;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AuditLogSubjectPage extends CommonNetRevealPage<AuditLogSubjectPage> implements IAuditLogTable {
    public static AuditLogSubjectPage initAuditLogSubjectPage() {
        return new AuditLogSubjectPage().get();
    }

    @FindBy(xpath = "//select[contains(@name,\'ACTION_ID\')]")
    private WebElement actionDropdown;

    @FindBy(xpath = "(.//td[contains(concat(\" \",normalize-space(@class),\" \"),\"CREATION_TIMESTAMP\")])[1]")
    private WebElement firstCreationDate;

    @FindBy(xpath = "//div[text()=\'Date\']")
    private WebElement sortByDate;

    @FindBy(xpath = "//th[@class=\'ACTION_DATE sorting ui-state-default sorting_asc\']")
    private WebElement sortAsc;

    public void selectFromActionDropdown(String dropdownName) {
        waits.waitForElementVisibility(actionDropdown);
        selectElementFromDropdown(actionDropdown,dropdownName);
    }

    public void selectElementFromDropdown(WebElement dropdown, String value) {
        dropdown.findElement(By.xpath("//a[@title=\"" + value + "\"]/span")).click();
    }

    private String readValueFromAuditLogTable(String rowName) {
        return mapFunction.returnStringFromMapAuditOrAllMapValues(MapsOfClassesAuditLog.MAP_OF_SUBJECT_CLASS,
                rowName);
    }

    public String takeValueFromAuditLogTable(String rowName) {
        return readValueFromAuditLogTable(rowName);
    }

    //need to refactor totally different system
    public boolean sortResultByDate() {
        String xpathClearButton = "//a[*[contains(.,\'Clear\')]])[2]";
        String xpathSortDate = "//a[contains(.,\'Date\')]";
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.xpath(xpathClearButton)));
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.xpath(xpathSortDate)));
        return true;
    }

    public String substringDateFromComment() {
        String comment = takeValueFromAuditLogTable("comment");
        return comment.substring(comment.length() - 16);
    }

    public String substringDateFromDateField() {
        String date = readValueFromAuditLogTable("date")
                .substring(0, 16)
                .replace('/','-')
                .substring(0,10);
        return date;
    }

    //CREATE NEW MAP IF YOU WISH TO USE THIS METHOD
    public boolean checkIsColumnDisplayedByName(String name) {
        try {
            driver.findElements(By.xpath("//tr/th[contains(@class,\'"
                    + mapFunction.returnStringFromMapAuditOrAllMapValues(
                            MapsOfClassesAuditLog.MAP_OF_ALERTS_CLASS,name) + "\')]"));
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
}



