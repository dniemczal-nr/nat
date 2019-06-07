package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

public class AlertEntitiesPage extends CommonNetRevealPage<AlertEntitiesPage> {
    public static AlertEntitiesPage initAlertEntitiesPage() {
        return new AlertEntitiesPage().get();
    }

    public String getCreationDateByTransactionId(String transactionId) {
        WebElement creationDateByTransactionId =
                driver.findElement(By.xpath("//*[@id=\"" + transactionId + "\"]/td[@class=\" ORIGINATION_DATE\"]"));
        return creationDateByTransactionId.getText();
    }
}
