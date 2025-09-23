package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.HashMap;
import java.util.HashSet;

public class TransactionFilteringDatasourcesTable extends CommonNetRevealPage<TransactionFilteringDatasourcesTable> {
    private final By allRows = By.xpath("//table[@id='WLM_SwiftMessageInfo_EimInt_GT_listTable']/tbody/tr");
    private HashMap<String, HashSet<String>> parsedData;

    public static TransactionFilteringDatasourcesTable initTransactionFilteringDatasourcesTable() {
        return new TransactionFilteringDatasourcesTable().get();
    }

    public HashMap<String, HashSet<String>> getParsedData() {
        return parsedData;
    }

    public void setParsedData() {
        logger.info("Starting setParsedData()");
        parsedData = new HashMap<>();
        try {
            waits.waitForSeconds(2);
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }
        var rows = driver.findElements(allRows);
        for (var row : rows) {
            try {
                WebElement keyCell, valueCell;
                keyCell = row.findElement(By.xpath("./td"));
                valueCell = row.findElement(By.xpath("./td[2]"));
                String key = keyCell.getText();
                String[] values = valueCell.getText().split(" ");
                for (String value : values) {
                    if (parsedData.containsKey(key)) {
                        parsedData.get(key).add(value);
                    } else {
                        var valuesSet = new HashSet<String>();
                        valuesSet.add(value);
                        parsedData.put(key, valuesSet);
                    }
                }
            } catch (Exception e) {
            }
        }
    }
    //    public void setParsedData() {
    //        parsedData = new HashMap<>();
    //        var rows = driver.findElements(allRows);
    //        for (var row : rows) {
    //            var keyCell = row.findElement(By.xpath("./td/span"));
    //            var valueCell = row.findElement(By.xpath("./td[2]/span"));
    //            if (parsedData.containsKey(keyCell.getText())) {
    //                parsedData.get(keyCell.getText()).add(valueCell.getText());
    //            } else {
    //                var values = new HashSet<String>();
    //                values.add(valueCell.getText());
    //                parsedData.put(keyCell.getText(), values);
    //            }
    //        }
    //    }

}
