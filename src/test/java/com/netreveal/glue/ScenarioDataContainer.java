package com.netreveal.glue;

import java.util.List;
import java.util.ArrayList;
import java.util.HashMap;

/* This class allows you to share data between steps.
 * USE IT CAREFULLY! */
public class ScenarioDataContainer {
    private HashMap<Property, Object> scenarioContainer;

    //List of parameters that can be saved in scenarioContainer
    public enum Property {
        alertId,
        alertIdA,
        alertIdB,
        analystNote,
        caseId,
        caseName,
        date,
        investigationNote,
        nonPepsAndNonEobCustomerId,
        pepCustomerId,
        sarNote,
        sdcTest
    }

    private static ArrayList<String> scenarioContainerArrayList;

    public static ArrayList<String> getScenarioContainerArrayList() {
        return scenarioContainerArrayList;
    }

    public static void setScenarioContainerArrayList(ArrayList<String> scenarioContainerArrayList) {
        ScenarioDataContainer.scenarioContainerArrayList.clear();
        ScenarioDataContainer.scenarioContainerArrayList = scenarioContainerArrayList;
    }

    public void newEmptyScenarioContainer() {
        scenarioContainer = new HashMap<>();
    }

    public void putValue(Property property, String value) {
        scenarioContainer.put(property, value);
    }

    public void putValue(Property property, Object value) {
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

    public <T> T getValue(Property property, Class<T> type) throws Exception {
        if (scenarioContainer.get(property) == null) {
            return null;
        }
        Object object = scenarioContainer.get(property);
        if (object.getClass() == type) {
            return type.cast(object);
        } else {
            throw new Exception("ScenarioDataContainer: Object is not an instance of T");
        }
    }

    public List<String> getValue(Property property, List<String> oType) throws Exception {
        if (scenarioContainer.get(property) == null) {
            return null;
        }
        Object object = scenarioContainer.get(property);
        if (object instanceof List && ((List) object).size() > 0) {
            if (((List) object).get(0) instanceof String) {
                return (List<String>) object;
            } else {
                throw new Exception("ScenarioDataContainer: Object is not an instance of List<String>!");
            }
        } else {
            throw new Exception("ScenarioDataContainer: Object is not an instance of List!");
        }
    }

    public <T> List<T> getValue(Property property, Class<T> type, boolean isList) throws Exception {
        if (scenarioContainer.get(property) == null) {
            return null;
        }
        Object object = scenarioContainer.get(property);
        if (object instanceof List && ((List) object).size() > 0) {
            if (((List) object).get(0).getClass() == type) {
                return (List<T>) object;
            } else {
                throw new Exception("ScenarioDataContainer: Object is not an instance of List<T>!");
            }
        } else {
            throw new Exception("ScenarioDataContainer: Object is not an instance of List!");
        }
    }

    public <T1 extends List<T2>, T2> T1 getValue(Property property, Class<T1> type1, Class<T2> type2) throws Exception {
        if (scenarioContainer.get(property) == null) {
            return null;
        }
        Object object = scenarioContainer.get(property);
        if (object.getClass() == type1) {
            if (((List) object).get(0).getClass() == type2) {
                return type1.cast(object);
            } else {
                throw new Exception("ScenarioDataContainer: Object is not an instance of List<T2>!");
            }
        } else {
            throw new Exception("ScenarioDataContainer: Object is not an instance of T1!");
        }
    }

    public void removeValue(Property property) {
        scenarioContainer.remove(property);
    }
}


