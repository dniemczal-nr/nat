package com.netreveal.pages.menuItems.administration.authorisation;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.List;

public class OrganisationalUnitsPage extends CommonNetRevealPage<OrganisationalUnitsPage> {
    public static OrganisationalUnitsPage initOrganisationalUnitsPage() {
        return new OrganisationalUnitsPage().get();
    }

    public void clickOnTheOrgUnit(String orgUnitName) {
        String xpathTemplateDomainLinks = "//a[contains(@class,'OrgUnitCode') and contains(text(), '%s')]";
        By locator = By.xpath(String.format(xpathTemplateDomainLinks, orgUnitName));
        WebElement groupLink = driver.findElement(locator);
        groupLink.click();
    }

    public void verifyParentOrgUnitsTable(List<List<String>> expectedRows) {
        WebElement table = driver.findElement(By.id("base_OrgUnitParentList_listTable"));

        // Validate headers
        List<WebElement> headers = table.findElements(By.xpath(".//thead/tr/th"));
        if (!headers.get(0).getText().trim().equals("Code") || !headers.get(1).getText().trim().equals("Name")) {
            throw new AssertionError("Table headers do not match expected values.");
        }
        // Get all data rows
        List<WebElement> rows = table.findElements(By.xpath(".//tbody/tr[starts-with(@id, 'base_OrgUnitParentListrow')]"));
        if (rows.size() != expectedRows.size()) {
            throw new AssertionError("Row count does not match expected data.");
        }
        for (int i = 0; i < rows.size(); i++) {
            List<WebElement> cells = rows.get(i).findElements(By.tagName("td"));
            if (!cells.get(0).getText().trim().equals(expectedRows.get(i).get(0))
                    || !cells.get(1).getText().trim().equals(expectedRows.get(i).get(1))) {
                throw new AssertionError("Row " + (i + 1) + " does not match expected values.");
            }
        }
    }

    public void verifyChildOrgUnitsTable(List<List<String>> expectedRows) {
        WebElement table = driver.findElement(By.id("base_OrgUnitChildList_listTable"));

        // Validate headers
        List<WebElement> headers = table.findElements(By.xpath(".//thead/tr/th"));
        if (!headers.get(0).getText().trim().equals("Code") || !headers.get(1).getText().trim().equals("Name")) {
            throw new AssertionError("Table headers do not match expected values.");
        }
        // Get all data rows
        List<WebElement> rows = table.findElements(By.xpath(".//tbody/tr[starts-with(@id, 'base_OrgUnitChildListrow')]"));
        if (rows.size() != expectedRows.size()) {
            throw new AssertionError("Row count does not match expected data.");
        }
        for (int i = 0; i < rows.size(); i++) {
            List<WebElement> cells = rows.get(i).findElements(By.tagName("td"));
            if (!cells.get(0).getText().trim().equals(expectedRows.get(i).get(0))
                    || !cells.get(1).getText().trim().equals(expectedRows.get(i).get(1))) {
                throw new AssertionError("Row " + (i + 1) + " does not match expected values.");
            }
        }
    }
}
