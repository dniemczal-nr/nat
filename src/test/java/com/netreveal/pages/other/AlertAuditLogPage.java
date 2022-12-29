package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AlertAuditLogPage extends CommonNetRevealPage<AlertAuditLogPage> {

    public static AlertAuditLogPage initAlertAuditLogPage() {
        return new AlertAuditLogPage().get();
    }

    public List<Map<String,String>> getAuditLogEntries() {
        By auditLogRowsXpath = By.xpath("//tbody/tr[contains(@role, 'row')]");
        List<WebElement> auditLogRows = driver.findElements(auditLogRowsXpath);
        List<Map<String, String>> listOfMaps = new ArrayList<>();

        for (int i = 1; i <= auditLogRows.size(); i++) {
            Map<String, String> map = new HashMap<>();

            map.put("Action", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'ACTION_RESOURCE')])[" + i + "]")).getText());

            map.put("Comment", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'COMMENT')])[" + i + "]")).getText());

            map.put("Performed By", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'PERFORMED_BY')])[" + i + "]")).getText());

            map.put("From Status", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'FROM_STATUS')])[" + i + "]")).getText());

            map.put("To Status", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'TO_STATUS')])[" + i + "]")).getText());

            map.put("Reason", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'REASON')])[" + i + "]")).getText());

            listOfMaps.add(map);
        }
        return listOfMaps;
    }
}
