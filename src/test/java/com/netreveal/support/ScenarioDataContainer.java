package com.netreveal.support;

import java.util.HashMap;
import java.util.List;

public class ScenarioDataContainer {
    private static ScenarioDataContainer instance;
    private HashMap<Property, Object> container = new HashMap<>();

    public static ScenarioDataContainer getInstance() {
        if (instance == null) {
            instance = new ScenarioDataContainer();
        }
        return instance;
    }

    private ScenarioDataContainer() {
    }

    public enum Property {
        accountId,
        accountName,
        alertId,
        alertsIds,
        alertStatus,
        caseId,
        caseName,
        casesNames,
        configurationName,
        customerId,
        customerName,
        disclosureCreator,
        disclosureId,
        disclosureIds,
        emailDate,
        meRuleSetName,
        numberOfAlertsUsed,
        transactionId,
        userDetails,
        requestId,
        completeSwiftMessage,
        queueSize,
        subscribersAmount,
        reportBuilder,
        initialAlertsCount,
        alertsSiteCount
    }

    public void putValue(Property property, String value) {
        container.put(property, value);
    }

    public void putValue(Property property, Object obj) {
        container.put(property, obj);
    }

    public void putValue(Property property, List<String> value) {
        container.put(property, value);
    }

    public void putValue(Property property, int value) {
        container.put(property, value);
    }

    public String getValue(Property property) throws Exception {
        if (container.get(property) == null) {
            return null;
        }
        if (container.get(property) instanceof String) {
            return (String) container.get(property);
        } else if (container.get(property) instanceof Integer) {
            return container.get(property).toString();
        } else {
            throw new Exception("ScenarioDataContainer: Object is not an instance of String!");
        }
    }

    public int getValueInt(int value) {
        return (int) container.get(value);
    }

    public Object getObject(Property property) {
        return container.get(property);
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
}