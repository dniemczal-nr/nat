package com.netreveal.support;

import java.util.HashMap;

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

    private final HashMap<String, String> container = new HashMap<>();

    public void putValue(String key, String value) {
        container.put(key, value);
    }

    public String getValue(String key) {
        return container.get(key);
    }
}