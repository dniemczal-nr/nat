package com.netreveal.support;

import java.util.HashMap;
import java.util.Map;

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

    private HashMap<String, Map<String, Map<String, String>>> mapsContainer = new HashMap<>();

    private final HashMap<String, String> container = new HashMap<>();

    public void putValue(String key, String value) {
        container.put(key, value);
    }

    public String getValue(String key) {
        return container.get(key);
    }

    public void putMapOfMaps(String mapName, Map<String, Map<String, String>> mapOfMaps) {
        mapsContainer.put(mapName, mapOfMaps);
    }
}