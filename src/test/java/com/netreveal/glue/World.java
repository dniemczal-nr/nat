package com.netreveal.glue;

import java.util.HashMap;


// This class is used to share variables (String) between steps
// The HashMap<String, String> container is created for every scenario
// BE CAREFUL WITH USING IT! - trying to get non-existing value will cause nullPointerException!
// MAKE SURE YOU PUT THE VALUE TO THE CONTAINER BEFORE YOU TRY TO GET IT SOMEWHERE ELSE
public class World {
    public HashMap<String, String> container;

    public void putValue(String key, String value) {
        container.put(key, value);
    }

    public String getValue(String key) {
        return container.get(key);
    }
}
