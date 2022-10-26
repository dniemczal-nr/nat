package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class WlmAuditLogPage extends CommonNetRevealPage<WlmAuditLogPage> {
    public static WlmAuditLogPage initAllMatchesPage() {
        return new WlmAuditLogPage().get();
    }

    @FindBy(xpath = "//input[contains(@name,'ACTION_DATE_FROM')]")
    private WebElement dateFromField;

    @FindBy(xpath = "//div[contains(@id,'datepicker')]//button[contains(text(),'Today')]")
    private WebElement todayButton;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//table[contains(@id,'ListMatches_Limited')]/tbody/tr[contains(@id,'ListMatches_Limited')]")
    private List<WebElement> allMatchesTable;

    public void searchTodayDateFromDateFromField() {
        waits.waitForElementToBeClickableAndClick(dateFromField);
        waits.waitForElementToBeClickableAndClick(todayButton);
        waits.waitForElementInvisibility(todayButton);
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public List<Map<String,String>> getWlmAuditLogMatchesEntries() {
        List<Map<String, String>> listOfMaps = new ArrayList<>();

        for (int i = 1; i <= allMatchesTable.size(); i++) {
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
