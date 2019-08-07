package com.netreveal.support;

import java.util.HashMap;

public class World {
    private static World instance;

    public static World getInstance() {
        if (instance == null) {
            instance = new World();
        }
        return instance;
    }

    private World() {
    }

    private HashMap<String, String> container = new HashMap<>();

    public void putValue(String key, String value) {
        container.put(key, value);
    }

    public String getValue(String key) {
        return container.get(key);
    }
}
