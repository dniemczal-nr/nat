package com.netreveal.pages.keyActions;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.ExceptionHelper;
import com.util.valuesMaps.MapsOfNames;
import cucumber.api.DataTable;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.Select;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class AlertFraudPage extends CommonNetRevealPage<AlertFraudPage> {
    public static AlertFraudPage initAlertFraudPage() {
        return new AlertFraudPage().get();
    }

    public void fillAllFraudFields(List<Map<String, String>> mapList) {
        fillFieldsForListOfValuesByMapAndFieldName(mapList,MapsOfNames.MAP_OF_FRAUD_ALERT_FIELDS);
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

    public boolean verifyFraudReason(DataTable dataTable, String fraudDropdown) {
        return verifyFraudDropdownWithList(dataTable,mapFunction.returnWebElementByNameValueAndMap(
                fraudDropdown,MapsOfNames.MAP_OF_FRAUD_ALERT_FIELDS));
    }

    private boolean verifyFraudDropdownWithList(DataTable dataTable, WebElement elementFromList) {
        List<String> alertFraudList = getReasonList(elementFromList);
        List<String> list = dataTable.asList(String.class);
        for (String element : list) {
            System.out.println("Checking is option " + element + " is present");
            if (!hasValueInDropdown(alertFraudList, element)) {
                ExceptionHelper.elementNotFoundInDropdown(element);
                return false;
            }
        }
        return true;
    }

    private Boolean hasValueInDropdown(List<String> alertReasonList, String value) {
        boolean isFound = false;
        for (String valueFromList : alertReasonList) {
            if (valueFromList.contains(value)) {
                isFound = true;
            }
        }
        //return alertReasonList.contains(value.replaceAll("/[^0-9a-zA-Z]+/g",""));
        return isFound;
    }

    private List<String> getReasonList(WebElement field) {
        List list = new Select(field).getOptions();
        List<String> reasons = new ArrayList<>();
        for (Object aList : list) {
            WebElement element = (WebElement) aList;
            reasons.add(element.getText().replaceAll("/[^0-9a-zA-Z]+/g",""));
        }
        return reasons;
    }

}
