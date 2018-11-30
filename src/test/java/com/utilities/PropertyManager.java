package com.utilities;

import java.io.FileInputStream;
import java.io.IOException;
import java.util.Properties;

public class PropertyManager {

    public static final Properties properties = new Properties();
    private static final Object lock = new Object();
    private static PropertyManager instance;

    public static PropertyManager getInstance() {
        if (instance == null) {
            synchronized (lock) {
                instance = new PropertyManager();
                instance.loadData();
            }
        }
        return instance;
    }

    private void loadData() {
        String propertyFilePath = "src/test/resources/config/environment.properties";
        try {
            properties.load(new FileInputStream(propertyFilePath));
        } catch (IOException e) {
            System.out.println("Environment properties file cannot be found");
        }
    }

}
