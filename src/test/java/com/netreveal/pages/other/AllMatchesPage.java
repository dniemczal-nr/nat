package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AllMatchesPage extends CommonNetRevealPage<AllMatchesPage> {
    public static AllMatchesPage initAllMatchesPage() {
        return new AllMatchesPage().get();
    }

    @FindBy(xpath = "//input[contains(@name,'ACTION_DATE_FROM')]")
    private WebElement dateFromField;

    @FindBy(xpath = "//div[contains(@id,'datepicker')]//button[contains(text(),'Today')]")
    private WebElement todayButton;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    public void searchTodayDateFromDateFromField() {
        waits.waitForElementToBeClickableAndClick(dateFromField);
        waits.waitForElementToBeClickableAndClick(todayButton);
        waits.waitForElementInvisibility(todayButton);
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public List<Map<String,String>> getAllMatchesEntries() {
        By allMatchesXpath = By.xpath("//table[contains(@id,'ListMatches_Limited_EimInt_v')]"
                + "/tbody/tr[contains(@id,'ListMatches_Limited_EimInt_v')]");
        List<WebElement> allMatchesRows = driver.findElements(allMatchesXpath);
        List<Map<String, String>> listOfMaps = new ArrayList<>();

        for (int i = 1; i <= allMatchesRows.size(); i++) {
            Map<String, String> map = new HashMap<>();

            map.put("Watchlist", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'WLM_WatchListName')])[" + i + "]")).getText());

            map.put("Excluded", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'WLM_Excluded')])[" + i + "]")).getText());

            listOfMaps.add(map);
        }
        return listOfMaps;
    }
}
