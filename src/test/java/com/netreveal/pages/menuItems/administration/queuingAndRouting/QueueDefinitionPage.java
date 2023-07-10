package com.netreveal.pages.menuItems.administration.queuingAndRouting;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class QueueDefinitionPage extends CommonNetRevealPage<QueueDefinitionPage> {

    public static QueueDefinitionPage initQueueDefinitionPage() {
        return new QueueDefinitionPage().get();
    }

    public void validationOfDefineSortOrderTable(List<Map<String, String>> valueList) {
        for (Map<String, String> valueRow : valueList) {
            int rowNo = Integer.parseInt(valueRow.get("ORDER"));
            String dropdownXpath = String.format("//select[contains(@id, 'CM_ENTITY_FIELD_ID__%d')]//option[@selected]",
                    rowNo - 1);
            final String inputXpath = String.format("//input[contains(@id, 'order_field__%d') and @value='%d']",
                    rowNo - 1, rowNo);
            final String ascendingDescendingDropdownXpath = String.format("//select[contains(@id, "
                    + "'SORT_DIRECTION__%d')]//option[@selected]", rowNo - 1);
            assertThat(driver.findElement(By.xpath(dropdownXpath)).getText().equals(valueRow.get("FIELD"))).isTrue();
            assertThat(driver.findElement(By.xpath(inputXpath)).getAttribute("value").equals(valueRow.get("ORDER")))
                    .isTrue();
            assertThat(driver.findElement(By.xpath(ascendingDescendingDropdownXpath)).getText()
                    .equals(valueRow.get("ASCENDING-DESCENDING"))).isTrue();
        }
    }
}
