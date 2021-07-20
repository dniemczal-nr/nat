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

    private HashMap<String, String> container = new HashMap<>();

    public void putValue(String key, String value) {
        Thread currentThread = Thread.currentThread();
        container.put(key + currentThread.getId(), value);
    }

    public String getValue(String key) {
        Thread currentThread = Thread.currentThread();
        return container.get(key + currentThread.getId());
    }
}