package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

import java.util.HashMap;
import java.util.HashSet;

public class TransactionFilteringDatasourcesTable extends CommonNetRevealPage<TransactionFilteringDatasourcesTable> {
    public static TransactionFilteringDatasourcesTable initTransactionFilteringDatasourcesTable() {
        return new TransactionFilteringDatasourcesTable().get();
    }
    
    private final By allRows = By.xpath("//table[@id='WLM_SwiftMessageInfo_EimInt_GT_listTable']/tbody/tr");
    private HashMap<String, HashSet<String>> parsedData;
    
    public HashMap<String, HashSet<String>> getParsedData() {
        return parsedData;
    }
    
    public void setParsedData() {
        parsedData = new HashMap<>();
        var rows = driver.findElements(allRows);
        for (var row : rows) {
            var keyCell = row.findElement(By.className("cell_WLM_ParsedFields_Key"));
            var valueCell = row.findElement(By.className("cell_WLM_ParsedFields_Value"));
            if(parsedData.containsKey(keyCell.getText())) {
                parsedData.get(keyCell.getText()).add(valueCell.getText());
            } else {
                var values = new HashSet<String>();
                values.add(valueCell.getText());
                parsedData.put(keyCell.getText(), values);
            }
        }
    }
    
}
