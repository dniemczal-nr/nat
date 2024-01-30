package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

public class ViewXmlReportPage extends CommonNetRevealPage<ViewXmlReportPage> {

    public static ViewXmlReportPage initViewXmlReportPage() {
        return new ViewXmlReportPage().get();
    }

    String xmlValueXpath = "//span[contains(@class, 'pairLeft')  and contains(text(), '%s')]"
            + "//following-sibling::span[contains(@class, 'pairRight')]";

    public String getXmlValue(String field) {
        String xpath = String.format(xmlValueXpath, field);
        return driver.findElement(By.xpath(xpath)).getText();
    }
}
