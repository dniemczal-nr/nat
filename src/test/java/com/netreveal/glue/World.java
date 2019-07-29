package com.netreveal.glue;

import java.util.HashMap;

public class World {
    public HashMap<String, String> container;

    public void putValue(String key, String value) {
        container.put(key, value);
    }

    public String getValue(String key) {
        return container.get(key);
    }
}
