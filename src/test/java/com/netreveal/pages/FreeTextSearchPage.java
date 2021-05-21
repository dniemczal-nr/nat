package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class FreeTextSearchPage extends CommonNetRevealPage<FreeTextSearchPage> {

    @FindBy(id = "screenPopupContainer")
    private WebElement popupContainer;

    @FindBy(xpath = "//button[@title=\"Close\"]")
    private WebElement popupContainerCloseButton;

    public static FreeTextSearchPage initFreeTextSearchPage() {
        return new FreeTextSearchPage().get();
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
        driver.findElement(By.xpath("(//img[@alt = 'More...'])[1]")).click();
        waits.waitForElementVisibility(popupContainer);
        popupContainerCloseButton.click();
        waits.waitForElementInvisibility(popupContainer);
    }

    public List<Map<String, String>> getNameAndTypeMapFromSearchResults() {
        List<Map<String, String>> maps = new ArrayList<>();
        List<WebElement> listOfEntityNames =
                driver.findElements(By.xpath("//td[@class = 'cell_fts_name']//a"));
        List<WebElement> listOfEntityTypes =
                driver.findElements(By.xpath("//td[@class = 'cell_fts_searchResultEntityType']"));

        for (int i = 0; i < listOfEntityTypes.size(); i++) {
            Map<String, String> map = new HashMap<>();
            map.put("type", listOfEntityTypes.get(i).getText());
            map.put("name", listOfEntityNames.get(i).getText());
            maps.add(map);
        }

        return maps;
    }
}
