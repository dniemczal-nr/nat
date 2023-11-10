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

    private HashMap<String, String> valueContainer = new HashMap<>();
    private HashMap<String, Map<String, Map<String, String>>> mapsContainer = new HashMap<>();
    private HashMap<String, List<String>> listContainer = new HashMap<>();
    private List<User> userList = new ArrayList<>();
    private List<Alert> alertList = new ArrayList<>();
    private List<Map<String, String>> listOfMaps = new ArrayList<>();
    private Map<String, Map<String, String>> mapOfMaps = new HashMap<>();
    private StringBuilder testFinalMessage = new StringBuilder();

    public void putValue(String key, String value) {
        Thread currentThread = Thread.currentThread();
        valueContainer.put(key + currentThread.getId(), value);
    }

    public String getTestFinalMessage() {
        return testFinalMessage.toString();
    }

    public void appendToTestFinalMessage(String messageToAppend) {
        testFinalMessage.append("\n").append(messageToAppend);
    }

    public void appendToTestFinalMessage(StringBuilder messageToAppend) {
        testFinalMessage.append("\n").append(messageToAppend);
    }

    public String getValue(String key) {
        Thread currentThread = Thread.currentThread();
        return valueContainer.get(key + currentThread.getId());
    }

    public void putUsers(List<User> userList) {
        this.userList = userList;
    }

    public List<User> getUsers() {
        return userList;
    }

    public void putAlerts(List<Alert> alertList) {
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

    public void putMapOfMaps(String mapName, Map<String, Map<String, String>> mapOfMaps) {
        mapsContainer.put(mapName, mapOfMaps);
    }

    public Map<String, Map<String, String>> getMapOfMaps(String mapName) {
        return mapsContainer.get(mapName);
    }

    public void putList(String listName, List<String> list) {
        listContainer.put(listName, list);
    }

    public List<String> getList(String listName) {
        return listContainer.get(listName);
    }
}