package com.netreveal.glue;

import java.util.ArrayList;
import java.util.HashMap;

/* This class allows you to share data between steps.
 * USE IT CAREFULLY! */
public class ScenarioDataContainer {
    private HashMap<Property, Object> scenarioContainer;

    //List of parameters that can be saved in scenarioContainer
    public enum Property {
        alertId,
        investigationNote,
        sarNote,
        analystNote,
        pepCustomerId,
        nonPepsAndNonEobCustomerId,
        caseName,
        alertIdA,
        alertIdB,
        caseId,
        date,
    }

    public ArrayList<String> getArrayList() {
        return arrayList;
    }

    public void setArrayList(ArrayList<String> arrayList) {
        this.arrayList = arrayList;
    }

    private static ArrayList<String> arrayList;

    public void newEmptyScenarioContainer() {
        scenarioContainer = new HashMap<>();
    }

    public void putValue(Property property, String value) {
        scenarioContainer.put(property, value);
    }

    public String getValue(Property property) throws Exception {
        if (scenarioContainer.get(property) == null) {
            return null;
        }
        if (scenarioContainer.get(property) instanceof String) {
            return (String) scenarioContainer.get(property);
        } else {
            throw new Exception("ScenarioDataContainer: Object is not an instance of String!");
        }
    }

    public void removeValue(Property property) {
        scenarioContainer.remove(property);
    }
}

