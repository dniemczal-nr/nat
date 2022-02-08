package com.netreveal.pages;

import com.netreveal.support.Utils;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import static com.google.common.truth.Truth.assertThat;

public class Generic {

    private final Utils utils;

    public Generic(Utils utils) {
        this.utils = utils;

    }

    public void iClickOnLinkInRowInFieldInSection(WebElement section, String fieldName, String rowNumber)
            throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        // there are two types of lists with different header so need to handle both with xpath
        String xpathRows = String
                .format(utils.getLocatorPropValue("XPATH_TABLE_ROWS"), utils.getOrConvertValue(rowNumber));
        utils.waitForElementVisibility(By.xpath(xpathRows));
        assertThat(section.findElements(By.xpath(xpathRows)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpathRows)).get(finalRowNumber - 1);
        row.findElement(By.xpath(String.format(utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_LINK"), fieldName)))
                .click();
    }

    public void iClickOnSelectRowCheckBoXInRowInSection(WebElement section, String rowNumber) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpathRows = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        assertThat(section.findElements(By.xpath(xpathRows)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpathRows)).get(finalRowNumber - 1);
        row.findElement(By.xpath(utils.getLocatorPropValue("XPATH_TABLE_ROW_CHECKBOX"))).click();
    }
}
