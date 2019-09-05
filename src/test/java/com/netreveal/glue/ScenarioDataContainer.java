package com.netreveal.glue;

import java.util.HashMap;

/* This class allows you to share data between steps.
* USE IT CAREFULLY! */
public class ScenarioDataContainer {
    private HashMap<Property, String> scenarioContainer;

    //List of parameters that can be saved in scenarioContainer
    public enum Property {
        alertId,
        investigationNote,
        sarNote,
        pepCustomerId,
        noPepAndNoEobCustomerId,
        caseName,
    }

    public void newEmptyScenarioContainer() {
        scenarioContainer = new HashMap<>();
    }

    public void putValue(Property property, String value) {
        scenarioContainer.put(property, value);
    }

    public String getValue(Property property) {
        return scenarioContainer.get(property);
    }

    public void removeValue(Property property) {
        scenarioContainer.remove(property);
    }
}