package com.netreveal.support;

import java.util.HashMap;
import java.util.List;

import static com.netreveal.support.ScenarioDataContainer.Property.wlmRecordsList;

public class ScenarioDataContainer {
    private static ScenarioDataContainer instance;

    public static ScenarioDataContainer getInstance() {
        if (instance == null) {
            instance = new ScenarioDataContainer();
        }
        return instance;
    }

    private ScenarioDataContainer() {
    }

    private HashMap<Property, Object> container = new HashMap<>();

    public enum Property {
        addressList,
        alertId,
        alertStatus,
        caseId,
        column,
        countryList,
        customerAge,
        date,
        sanctionStatus,
        score,
        surveillanceStatus,
        tracfinStatus,
        excludedStatusesList,
        secondExcludedStatusesList,
        wlmRecordsList
    }

    public void putValue(Property property, String value) {
        container.put(property, value);
    }

    public void putValue(Property property, List<String> value) {
        container.put(property, value);
    }

    public void putWlmValue(List<WlmListRecord> value) {
        container.put(wlmRecordsList, value);
    }

    public String getValue(Property property) throws Exception {
        if (container.get(property) == null) {
            return null;
        }
        if (container.get(property) instanceof String) {
            return (String) container.get(property);
        } else {
            throw new Exception("ScenarioDataContainer: Object is not an instance of String!");
        }
    }

    public List getValues(Property property) throws Exception {
        if (container.get(property) instanceof List) {
            return (List) container.get(property);
        } else {
            throw new Exception("ScenarioDataContainer: Object is not an instance of List!");
        }
    }

    public void removeValue(Property property) {
        container.remove(property);
    }

    public String getFromListAndDeleteValue(Property property) throws Exception {
        int firstIndex = 0;
        if (!(container.get(property) instanceof List)) {
            throw new Exception("ScenarioDataContainer: Object is not an instance of List!");
        } else if (((List) container.get(property)).isEmpty()) {
            throw new Exception("ScenarioDataContainer: List is empty or null");
        } else {
            String temp = (String) ((List) container.get(property)).get(firstIndex);
            removeValueFromList(property,firstIndex);
            return temp;
        }
    }

    private void removeValueFromList(Property property, int index) throws Exception {
        List newList = getValues(property);
        newList.remove(index);
        removeValue(property);
        container.put(property,newList);
    }
}