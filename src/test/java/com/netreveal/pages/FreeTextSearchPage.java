package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class FreeTextSearchPage extends CommonNetRevealPage {

    @FindBy(id = "screenPopupContainer")
    private WebElement popupContainer;

    @FindBy(xpath = "//button[@title=\"Close\"]")
    private WebElement popupContainerCloseButton;

    public static FreeTextSearchPage initFreeTextSearchPage() {
        return (FreeTextSearchPage)new FreeTextSearchPage().get();
    }

    private int rowFound = -1;

    private int getRowFound() {
        return rowFound;
    }

    private void setRowFound(int rowFound) {
        this.rowFound = rowFound;
    }

    public int findRowMachingNameAndTypeInSearchResults(String name, String type) {
        int tableSize = driver.findElements(By.xpath(
                "//table[@id=\"fts_searchResults_listTable\"]//td[@class=\"cell_fts_name\"]")).size();
        name = name.toUpperCase();
        type = type.toUpperCase();

        for (int i = 0; i < tableSize; i++) {
            if (driver.findElement(By.xpath(
                    "//tr[@id=\"fts_searchResultsrow" + i + "\"]/td[3]")).getText().toUpperCase().equals(type)
                    && driver.findElement(By.xpath(
                    "//tr[@id=\"fts_searchResultsrow" + i + "\"]/td[4]//a")).getText().toUpperCase().equals(name)) {
                setRowFound(i);
            }
        }
        return getRowFound();
    }

    public void openAndCloseTheShowMoreSectionOfTheFreeTextSearch() {
        if (getRowFound() >= 0) {
            driver.findElement(By.xpath("//a[@id=\"popup_fts_searchResultsrow"
                    + getRowFound() + "__fts_more_details__fts_search_more_details\"]/img")).click();
            waits.waitForElementVisibility(popupContainer);
            popupContainerCloseButton.click();
            waits.waitForElementInvisibility(popupContainer);
        }
    }
}
