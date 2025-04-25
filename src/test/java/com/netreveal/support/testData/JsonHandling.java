package com.netreveal.support.testData;

import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.text.ParseException;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;

public class JsonHandling {

    public static void readJson() throws InterruptedException, IOException, ParseException, Throwable {

        try {
            FileReader reader = new FileReader(
                    "C:\\LBGAutomationPack_08Nov\\lbg-test\\src\\test\\resources\\testDataResources\\TestData.json");
            JSONParser jsonParser = new JSONParser();
            Object obj = jsonParser.parse(reader);
            JSONObject jsobj = (JSONObject) obj;
            if (Constants.apDetails) {
                String PartyName = (String) jsobj.get("associatedPartyName");
                String PartyFName = (String) jsobj.get("associatedPartyFirstName");
                Constants.setAssociatedPartyFirstName(PartyFName);
                String PartyLName = (String) jsobj.get("associatedPartyLastName");
                Constants.setAssociatedPartyLastName(PartyLName);
                String PartyTaxNo = (String) jsobj.get("associatedPartyTaxNumber");
                Constants.setTaxNo(PartyTaxNo);
            }
            if (Constants.createdDatesDetails) {
                String createdFrom = (String) jsobj.get("CreatedFrom");
                Constants.setCreatedFrom(createdFrom.replaceAll("-", "/"));
                String createdTo = (String) jsobj.get("CreatedTo");
                Constants.setCreatedTo(createdTo.replaceAll("-", "/"));
            }
            if (Constants.alertDetails) {
                for (int i = 1; i < 13; i++) {
                    if (("AlertID " + i).equalsIgnoreCase(Constants.alertId)) {
                        String alertId = (String) jsobj.get("AlertID " + i);
                        Thread.sleep(2000);
                        Constants.setAlertId(alertId);
                        break;
                    }
                }
            }
            if (Constants.caseDetails) {
                for (int i = 1; i < 9; i++) {
                    if (("CaseID " + i).equalsIgnoreCase(Constants.caseId)) {
                        String caseId = (String) jsobj.get("CaseID " + i);
                        Thread.sleep(2000);
                        Constants.setCaseId(caseId);
                        break;
                    }
                }
            }
            if (Constants.queryDetails) {
                for (int i = 1; i < 9; i++) {
                    if (("Query " + i).equalsIgnoreCase(Constants.query)) {
                        String Query = (String) jsobj.get("CaseID " + i);
                        Thread.sleep(2000);
                        Constants.setQuery(Query);
                        break;
                    }
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public static void writeJson() throws InterruptedException, IOException, ParseException, Throwable {
        try {
            FileReader reader = new FileReader(
                    "C:\\LBGAutomationPack_08Nov\\lbg-test\\src\\test\\resources\\testDataResources\\Testdata.json");
            JSONParser jsonParser = new JSONParser();
            Object obj = jsonParser.parse(reader);
            JSONObject jsobj = (JSONObject) obj;
            if (!Constants.caseId.isEmpty()) {
                jsobj.put("CreatedFrom", Constants.createdFrom.replaceAll("/", "-"));
                String createdFrom = (String) jsobj.get("CreatedFrom");
                jsobj.put("CreatedTo", Constants.createdTo.replaceAll("/", "-"));
                String createdTo = (String) jsobj.get("CreatedTo");
                for (int i = 0; i < 8 - 1; i++) {
                    int count = i;
                    String[] caseId = Constants.caseId.split(",");
                    jsobj.put("CaseID " + count, caseId[i]);
                }
            } else
                if (!Constants.alertId.isEmpty()) {
                    for (int i = 0; i < 12; i++) {
                        int count = i + 1;
                        String[] alertId = Constants.alertId.split(",");
                        jsobj.put("AlertID " + count, alertId[i]);
                    }
                }
            try (FileWriter file = new FileWriter(
                    "C:\\LBGAutomationPack_08Nov\\lbg-test\\src\\test\\resources\\testDataResources\\Testdata.json")) {
                file.append(jsobj.toJSONString());
                file.close();
            } catch (IOException e) {
                e.printStackTrace();
            }
        } finally {
            System.out.println("todo");
        }
    }
}