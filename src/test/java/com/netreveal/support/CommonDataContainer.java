package com.netreveal.support;

import java.util.HashMap;

public class CommonDataContainer {
    private static CommonDataContainer instance;

    public static CommonDataContainer getInstance() {
        if (instance == null) {
            instance = new CommonDataContainer();
        }
        return instance;
    }

    private CommonDataContainer(){}

    private HashMap<String, String> container = new HashMap<>();

    public void putValue(String key, String value) {
        container.put(key, value);
    }

    public String getValue(String key) {
        return container.get(key);
    }
}