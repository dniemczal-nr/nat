package com.netreveal.pages.menuItems.administration.queuingAndRouting;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

import static com.google.common.truth.Truth.assertThat;

public class QueueDefinitionPage extends CommonNetRevealPage<QueueDefinitionPage> {

    public static QueueDefinitionPage initQueueDefinitionPage() {
        return new QueueDefinitionPage().get();
    }

    public void validationOfDefineSortOrderTable(String strRowNo, String dropdownId, String expectedValue) {
        int rowNo = Integer.parseInt(strRowNo);
        String dropdownXpath = String.format("//select[contains(@id, '%s__%d')]//option[@selected]", dropdownId,
                rowNo - 1);
        final String inputXpath = String.format("//input[contains(@id, 'order_field__%d') and @value='%d']", rowNo - 1,
                rowNo);
        System.out.println("Get text: " + driver.findElement(By.xpath(dropdownXpath)).getText());
        System.out.println("Expected: " + expectedValue);
        assertThat(driver.findElement(By.xpath(dropdownXpath)).getText().equals(expectedValue)).isTrue();
        assertThat(driver.findElement(By.xpath(inputXpath)).getAttribute("value").equals(strRowNo)).isTrue();
    }
}
