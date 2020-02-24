package com.netreveal.pages.other.interfaces;

import org.openqa.selenium.WebElement;

public interface IAuditLogTable {

    void selectElementFromDropdown(WebElement dropdown, String value);

    String takeValueFromAuditLogTable(String rowName);

    boolean sortResultByDate();

    String substringDateFromComment();

    String substringDateFromDateField();

    void selectElementFromActionDropdown(String value);

}
