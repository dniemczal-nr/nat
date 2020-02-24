package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.valuesMaps.MapsOfNames;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class SearchAllAlertsPage extends CommonNetRevealPage<SearchAllAlertsPage> {
    public static SearchAllAlertsPage initSearchAllAlertsPage() {
        return new SearchAllAlertsPage().get();
    }

    @FindBy(id = "Search")
    private WebElement searchButton;

    //@FindBy(xpath = "//div[contains(.,\'SUPPLEMENTARY ATTRIBUTES\')]/a[img[contains(@class,\'SectionDivider\')]]")
    @FindBy(xpath = "//*[contains(text(),\'Type/Sub-Type:\')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "(//div[contains(@class,\'SectionDivider\')]/a)[3]")
    private WebElement supplementaryAttributes;

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    /**
     * @param mapList - maps of filed names passed by user
     */
    public void fillAllAlertsFields(List<Map<String, String>> mapList) {
        expandOtherAttributesLabel();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                WebElement element = returnWebElementByNameValue(field);
                if (doesElementHaveDropdown(element)) {
                    selectElementByVisibleText(element, value);
                } else {
                    enterValueToFieldOnPage(value, element);
                }
            }
        }
    }

    private WebElement returnWebElementByNameValue(String nameFieldValue) {
        return mapFunction.returnWebElementFromMapOrAllMapValues(MapsOfNames.MAP_OF_SEARCH_ALL_ALERTS_FIELDS,
                nameFieldValue);
    }

    private void expandOtherAttributesLabel() {
        if (!typeSubTypeDropDown.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(supplementaryAttributes);
        }
    }
}
