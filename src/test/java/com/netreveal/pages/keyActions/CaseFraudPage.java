package com.netreveal.pages.keyActions;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.valuesMaps.MapsOfNames;
import org.openqa.selenium.WebElement;

import java.util.List;
import java.util.Map;

public class CaseFraudPage extends CommonNetRevealPage<CaseFraudPage> {
    public static CaseFraudPage initAlertFraudPage() {
        return new CaseFraudPage().get();
    }

    private WebElement saveButton = returnButtonByName("Save");

    /**
     * @param mapList - maps of filed names passed by user
     */
    public void fillAllFraudFields(List<Map<String, String>> mapList) {
        fillFieldsForListOfValuesByMapAndFieldName(mapList, MapsOfNames.MAP_OF_FRAUD_CASES_FIELDS);
    }

    private void fillFieldsForListOfValuesByMapAndFieldName(List<Map<String,
            String>> mapList,Map<String,String> mapOfNames) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                WebElement element = mapFunction.returnWebElementByNameValueAndMap(field,mapOfNames);
                if (doesElementHaveDropdown(element)) {
                    selectElementByVisibleText(element, value);
                } else {
                    enterValueToFieldOnPage(value, element);
                }
            }
        }
    }

    public void saveFraudInformations() {
        waits.waitForElementToBeClickableAndClick(saveButton);
        dateFromServer.saveDateToCommonContainer();
    }

}
