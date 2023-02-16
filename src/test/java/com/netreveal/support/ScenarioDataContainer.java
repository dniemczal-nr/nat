package com.netreveal.support;

import com.netreveal.support.pages.Alert;
import com.netreveal.support.pages.User;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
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

    private HashMap<String, String> container = new HashMap<>();
    private List<User> userList = new ArrayList<>();
    private List<Alert> alertList = new ArrayList<>();
    private List<Map<String, String>> listOfMaps = new ArrayList<>();

    public void putValue(String key, String value) {
        Thread currentThread = Thread.currentThread();
        container.put(key + currentThread.getId(), value);
    }

    public String getValue(String key) {
        Thread currentThread = Thread.currentThread();
        return container.get(key + currentThread.getId());
    }

    public void putUsers(List<User> userList)  {
        this.userList = userList;
    }

    public List<User> getUsers() {
        return userList;
    }

    public void putAlerts(List<Alert> alertList)  {
        this.alertList = alertList;
    }

    public List<Alert> getAlerts() {
        return alertList;
    }

    public void putListOfMaps(List<Map<String, String>> listOfMaps) {
        this.listOfMaps = listOfMaps;
    }

    public List<Map<String, String>> getListOfMaps() {
        return listOfMaps;
    }
}