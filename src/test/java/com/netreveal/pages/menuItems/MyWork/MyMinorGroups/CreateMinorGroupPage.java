package com.netreveal.pages.menuItems.MyWork.MyMinorGroups;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.valuesMaps.MapsOfNames;
import org.openqa.selenium.WebElement;

import java.util.List;
import java.util.Map;

public class CreateMinorGroupPage extends CommonNetRevealPage<CreateMinorGroupPage> {
    public static CreateMinorGroupPage initCreateMyMinorGroupsPage() {
        return new CreateMinorGroupPage().get();
    }

    public void fillAllFields(List<Map<String, String>> mapList) {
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
        return mapFunction.returnWebElementFromMapOrAllMapValues(MapsOfNames.MAP_OF_NEW_MINOR_GROUP_FIELDS,
                nameFieldValue);
    }

    public void saveAndCreateMinorGroup() {
        WebElement element = returnButtonByLinkName("Save");
        waits.waitForElementToBeClickableAndClick(element);
    }
}
