package com.netreveal.support;

import org.apache.poi.ss.usermodel.Workbook;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;

public class ExpectedResultSmbd {
    private String scenarioName;
    private String caseNo;
    private String customerId;
    private String detectionValidation;
    private boolean isDetected;
    private ArrayList<String> matchedTransactionsId;
    private ArrayList<String> allTransactionsId;
    private String alertId;
    private String alertWeight;

    public ExpectedResultSmbd(int row, Workbook workbook) throws IOException, SQLException {
        this.scenarioName = workbook.getSheetAt(1).getRow(row).getCell(0).getStringCellValue();
        System.out.println(scenarioName);
        this.caseNo = workbook.getSheetAt(1).getRow(row).getCell(8).getStringCellValue();
        System.out.println(caseNo);
        this.customerId = workbook.getSheetAt(1).getRow(row).getCell(16).getStringCellValue();
        System.out.println(customerId);
        this.detectionValidation = workbook.getSheetAt(1).getRow(row).getCell(11).getStringCellValue();
        System.out.println(detectionValidation);
        if (workbook.getSheetAt(1).getRow(row).getCell(4).getStringCellValue().equals("DETECTION")) {
            this.isDetected = true;
        } else {
            this.isDetected = false;
        }
        System.out.println(isDetected);
        System.out.println(workbook.getSheetAt(1).getRow(row).getCell(14).getStringCellValue());
        while (true) {
            this.allTransactionsId = new ArrayList<String>();
            this.matchedTransactionsId = new ArrayList<String>();
            allTransactionsId.add(workbook.getSheetAt(1).getRow(row).getCell(14).getStringCellValue());
            System.out.println(allTransactionsId.get(allTransactionsId.size() - 1));
            if (workbook.getSheetAt(1).getRow(row).getCell(10).getStringCellValue().equals("Y")) {
                matchedTransactionsId.add(workbook.getSheetAt(1).getRow(row).getCell(14).getStringCellValue());
                System.out.println(matchedTransactionsId.get(matchedTransactionsId.size() - 1));
            }
            row = row + 1;
            if ((int) workbook.getSheetAt(1).getRow(row).getCell(9).getNumericCellValue() == 1) {
                break;
            }
        }

        if (isDetected) {
            System.out.println(matchedTransactionsId.get(0) + scenarioName);
            this.alertId = new DatabaseOperations().getDsAlert(matchedTransactionsId.get(0), scenarioName);
            System.out.println(alertId);
        } else {
            this.alertId = null;
        }

    }

    public String getScenarioName() {
        return scenarioName;
    }

    public String getCaseNo() {
        return caseNo;
    }

    public String getDetectionValidation() {
        return detectionValidation;
    }

    public boolean getIsDetected() {
        return isDetected;
    }

    public ArrayList<String> getMatchedTransactionsId() {
        return matchedTransactionsId;
    }

    public ArrayList<String> getAllTransactionsId() {
        return allTransactionsId;
    }

    public String getAlertId() {
        return alertId;
    }

    public String getCustomerId() {
        return customerId;
    }

}
