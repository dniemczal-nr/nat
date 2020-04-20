package com.netreveal.pages.menuItems.watchListManger.lists;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.WlmListRecord;
import org.openqa.selenium.ElementNotVisibleException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static com.netreveal.support.ScenarioDataContainer.Property.wlmRecordsList;

public class StandardLists extends CommonNetRevealPage<StandardLists> {
    public static StandardLists initStandardLists() {
        return new StandardLists().get();
    }

    @FindBy(xpath = "//td[contains(@id,\'listName\')]//input")
    private WebElement listsSearchBar;

    @FindBy(xpath = "//td[contains(@class,\'LIST_DEFINITION_NAME\')]/a")
    private WebElement firstListResult;

    @FindBy(xpath = "//select[contains(@name,\'COLUMN_NAME\')]")
    private WebElement listsColumnsSelect;

    @FindBy(xpath = "//input[contains(@id,\'QueryListData\')]")
    private WebElement valueForQuery;

    @FindBy(xpath = "//table[contains(@id,\'ListData\')]//th")
    private WebElement resultList;

    @FindBy(xpath = "//table[contains(@id,\'ListData\')]//tr[td]")
    private WebElement firstRowResultOnList;

    @FindBy(xpath = "//table[contains(@id,\'ListData\')]//tr[td]")
    private List<WebElement> allRowsOfResultOnList;

    @FindBy(xpath = "//a[contains(.,\'OK\')][contains(@role,\'button\')]")
    private WebElement confirmButton;

    @FindBy(xpath = "//div[contains(@id,\'sys_wlm_section_leftbar_interactiveListTable_processing\')]")
    private WebElement listTableProcessing;

    private String getExclusionListName() throws Exception {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        return scenarioDataContainer.getValue(ScenarioDataContainer.Property.excludedStatusesList);
    }

    public List<Map<String,String>> getListOfAllMatchesFormContainer() throws Exception {
        List<Map<String,String>> resultList = new ArrayList<>();
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<WlmListRecord> values = scenarioDataContainer.getValues(wlmRecordsList);
        for (WlmListRecord wlmRecord : values) {
            Map<String,String> tempMap = new HashMap<>();
            tempMap.put("entityID",wlmRecord.getEntityID());
            tempMap.put("listName",wlmRecord.getListName());
            tempMap.put("reasonOfMatch",wlmRecord.getReasonOfMatch());
            resultList.add(tempMap);
        }
        return resultList;
    }

    private void selectListBySavedListName(String listName) {
        waits.waitForElementVisibility(listsSearchBar);
        listsSearchBar.sendKeys(listName);
        clickOnFirstListResult();
    }

    private void clickOnFirstListResult() {
        waits.waitForElementInvisibility(listTableProcessing);
        waits.waitForElementToBeClickableAndClick(firstListResult);
    }

    private void selectOptionInDropdown(String option) {
        waits.waitForElementVisibility(listsColumnsSelect);
        utils.selectElementByVisibleText(listsColumnsSelect, option);
    }

    private void fillColumnValueAndSearch(String value) {
        waits.waitForElementVisibility(valueForQuery);
        valueForQuery.sendKeys(value);
        waits.waitForElementToBeClickableAndClick(confirmButton);
    }

    public List<String> validateListWithStoredInformation() throws Exception {
        List<Map<String, String>> listOfAllMatchesFormContainer = getListOfAllMatchesFormContainer();
        List<String> listOfFoundElements = new ArrayList<>();
        for (Map<String,String> map : listOfAllMatchesFormContainer) {
            selectListBySavedListName(map.get("listName"));
            selectOptionInDropdown("WATCHLIST_ENTRY_ID");
            fillColumnValueAndSearch(map.get("entityID"));
            listOfFoundElements.add(String.valueOf(isAnyRowPresent()));
        }
        return listOfFoundElements;
    }

    public String validateListWithStoredInformationDisprove() throws Exception {
        List<Map<String, String>> listOfAllMatchesFormContainer = getListOfAllMatchesFormContainer();
        String isExcluded = "";
        for (Map<String,String> map : listOfAllMatchesFormContainer) {
            selectListBySavedListName(getExclusionListName());
            selectOptionInDropdown("WATCHLIST_ENTRY_ID");
            fillColumnValueAndSearch(map.get("entityID"));
            isExcluded = String.valueOf(isAnyRowPresent());
        }
        return isExcluded;
    }

    private boolean isAnyRowPresent() {
        waits.waitForElementVisibility(resultList);
        try {
            waits.waitForElementVisibility(firstRowResultOnList);
            return true;
        } catch (ElementNotVisibleException ex) {
            return false;
        }
    }
}
