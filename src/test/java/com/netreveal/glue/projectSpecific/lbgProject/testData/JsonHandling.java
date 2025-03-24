package com.netreveal.glue.projectSpecific.lbgProject.testData;

//import com.netreveal.resuable.Constants;

import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import org.json.simple.JSONObject;
import org.json.simple.parser.JSONParser;

import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.text.ParseException;

public class JsonHandling {
    public static void readJSON() throws InterruptedException, IOException, ParseException, Throwable {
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
                System.out.println(Constants.getAssociatedPartyFirstName());
                String PartyLName = (String) jsobj.get("associatedPartyLastName");
                Constants.setAssociatedPartyLastName(PartyLName);
                System.out.println(Constants.getAssociatedPartyLastName());
                String PartyTaxNo = (String) jsobj.get("associatedPartyTaxNumber");
                Constants.setTaxNo(PartyTaxNo);
                System.out.println(Constants.getTaxNo());

            }
            if (Constants.createdDatesDetails) {
                String createdFrom = (String) jsobj.get("CreatedFrom");
                Constants.setCreatedFrom(createdFrom.replaceAll("-", "/"));
                System.out.println(Constants.getCreatedFrom());

                String createdTo = (String) jsobj.get("CreatedTo");
                Constants.setCreatedTo(createdTo.replaceAll("-", "/"));
                System.out.println(Constants.getCreatedTo());
            }
            if (Constants.alertDetails) {
                for (int i = 1; i < 13; i++) {
                    if (("AlertID " + i).equalsIgnoreCase(Constants.alertId)) {
                        String AlertID = (String) jsobj.get("AlertID " + i);
                        System.out.println(AlertID);
                        Thread.sleep(2000);
                        Constants.setAlertId(AlertID);
                        break;
                    }
                }
            }
            if (Constants.caseDetails) {
                for (int i = 1; i < 9; i++) {
                    if (("CaseID " + i).equalsIgnoreCase(Constants.caseId)) {
                        String CaseID = (String) jsobj.get("CaseID " + i);
                        System.out.println(CaseID);
                        Thread.sleep(2000);
                        Constants.setCaseId(CaseID);
                        break;
                    }
                }
            }
            if (Constants.Query_Details) {
                for (int i = 1; i < 9; i++) {
                    if (("Query " + i).equalsIgnoreCase(Constants.Query)) {
                        String Query = (String) jsobj.get("CaseID " + i);
                        System.out.println(Query);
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

    //Write JSON file
    public static void writeJSON() throws InterruptedException, IOException, ParseException, Throwable {
        // Creating a JSONObject object

        try {
            FileReader reader = new FileReader(
                    "C:\\LBGAutomationPack_08Nov\\lbg-test\\src\\test\\resources\\testDataResources\\Testdata.json");

            JSONParser jsonParser = new JSONParser();
            Object obj = jsonParser.parse(reader);
            JSONObject jsobj = (JSONObject) obj;

            if (!Constants.caseId.isEmpty()) {
                jsobj.put("CreatedFrom", Constants.CreatedFrom.replaceAll("/", "-"));
                String createdFrom = (String) jsobj.get("CreatedFrom");
                System.out.println(createdFrom.replaceAll("-", "/"));

                jsobj.put("CreatedTo", Constants.CreatedTo.replaceAll("/", "-"));
                String createdTo = (String) jsobj.get("CreatedTo");
                System.out.println(createdTo.replaceAll("-", "/"));

                for (int i = 0; i < 8 - 1; i++) {
                    int count = i;
                    String[] caseID = Constants.caseId.split(",");
                    jsobj.put("CaseID " + count, caseID[i]);

                }
            } else if (!Constants.alertId.isEmpty()) {
                for (int i = 0; i < 12; i++) {
                    int count = i + 1;
                    String[] alertID = Constants.alertId.split(",");
                    System.out.println("For " + count + " " + alertID[i].toString());
                    jsobj.put("AlertID " + count, alertID[i]);
                }
            }

            try (FileWriter file = new FileWriter(
                    "C:\\LBGAutomationPack_08Nov\\lbg-test\\src\\test\\resources\\testDataResources\\Testdata.json")) {
                file.append(jsobj.toJSONString());
                System.out.println("JSON file appended");
                file.close();
            } catch (IOException e) {
                // TODO Auto-generated catch block
                e.printStackTrace();
            }

            System.out.println(jsobj);
        } finally {
            System.out.println("JSON file updated");
        }
    }
}
