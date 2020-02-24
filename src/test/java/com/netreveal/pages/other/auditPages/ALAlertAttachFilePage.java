package com.netreveal.pages.other.auditPages;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.other.interfaces.IAuditLogTable;
import com.util.valuesMaps.MapsOfClassesAuditLog;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

public class ALAlertAttachFilePage extends CommonNetRevealPage<ALAlertAttachFilePage> implements IAuditLogTable {
    public static ALAlertAttachFilePage initAuditLogAttachFilePage() {
        return new ALAlertAttachFilePage().get();
    }


    public String readValueFromAuditLogTable(String rowName) {
        return mapFunction.returnStringFromMapAuditOrAllMapValues(MapsOfClassesAuditLog.MAP_OF_ALERT_ATTACH_FILE_CLASS,
                rowName);
    }

    public void selectElementFromDropdown(WebElement dropdown, String value) {
        dropdown.findElement(By.xpath("//a[@title=\"" + value + "\"]/span")).click();
    }

    public String takeValueFromAuditLogTable(String rowName) {
        return readValueFromAuditLogTable(rowName);
    }

    public boolean sortResultByDate() {
        while (!isSortByDateDescending()) {
            WebElement element = driver.findElement(
                    By.xpath("//th[contains(@class,\'cell_EIM_AlertAttachedFile_Date\')]//a"));
            waits.waitForElementToBeClickableAndClick(element);
            return true;
        }
        return false;
    }

    private boolean isSortByDateDescending() {
        try {
            WebElement element = driver.findElement(
                    By.xpath("//th[contains(@class,\'cell_EIM_AlertAttachedFile_Date\')]"
                            + "//*[img[contains(@alt,\'Descending\')]]"));
            utils.isElementPresent(element);
            return true;
        } catch (Exception e) {
            System.out.println("Table at attached file is not sorted correctly");
            return false;
        }
    }

    public String substringDateFromComment() {
        String comment = takeValueFromAuditLogTable("comment");
        return comment.substring(comment.length() - 16);
    }

    public String substringDateFromDateField() {
        String date = readValueFromAuditLogTable("date")
                .replace('/','-')
                .substring(0,10);
        return date;
    }

    public boolean checkIsColumnDisplayedByName(String name) {
        try {
            driver.findElements(By.xpath("//tr/th[contains(@class,\'"
                    + mapFunction.returnStringFromMapAuditOrAllMapValues(
                            MapsOfClassesAuditLog.MAP_OF_ALERT_ATTACH_FILE_CLASS,name) + "\')]"));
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



