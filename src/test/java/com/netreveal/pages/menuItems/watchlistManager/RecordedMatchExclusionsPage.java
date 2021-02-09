package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.RecordedMatchExclusionFilter;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

public class RecordedMatchExclusionsPage extends CommonNetRevealPage<RecordedMatchExclusionsPage> {

    @FindBy(xpath = "//input[contains(@id, 'ExclusionText')]")
    private WebElement exclusionTextFilter;

    @FindBy(xpath = "//table[contains(@id, 'Recorded')]/tbody")
    private WebElement recordedMatchExclusionsTableBody;

    @FindBy(xpath = "//table[contains(@id, 'Recorded')]//thead/tr[@role]")
    private WebElement recordedMatchExclusionsTableHead;

    public static RecordedMatchExclusionsPage initRecordedMatchExclusionsPage() {
        return new RecordedMatchExclusionsPage().get();
    }

    public void filterSearchResults(RecordedMatchExclusionFilter recordedMatchExclusionFilter) {
        waits.waitForElementToBeClickable(exclusionTextFilter);
        utils.fillTextField(exclusionTextFilter, recordedMatchExclusionFilter.getExclusionText());
        utils.waitForTableProcessingToFinish();
    }

    public List<Map<String, String>> getCommonRecordedMatchExclusionRows(List<Map<String, String>> expected) {
        waits.waitForElementVisibility(recordedMatchExclusionsTableBody);
        List<Map<String, String>> recordedMatchExclusionTable = utils.getMapsFromTable(
                recordedMatchExclusionsTableBody, recordedMatchExclusionsTableHead);
        System.out.println("READ FROM HTML");
        System.out.println(recordedMatchExclusionTable);
        return utils.getCommonRowsFromTwoMapLists(recordedMatchExclusionTable, expected);
    }

    public List<String> getValuesFromColumn(String columnName) {
        waits.waitForElementVisibility(recordedMatchExclusionsTableBody);
        String xPath = "//td[contains(@class, '" + columnName.toUpperCase() + "')]";
        return recordedMatchExclusionsTableBody.findElements(By.xpath(xPath))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }
}
