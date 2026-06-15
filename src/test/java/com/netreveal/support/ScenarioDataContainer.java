package com.netreveal.support;

import com.netreveal.support.pages.Alert;
import com.netreveal.support.pages.User;

import java.util.*;

public class ScenarioDataContainer {
    private static final ScenarioDataContainer INSTANCE = new ScenarioDataContainer();

    private static final class ThreadScopedData {
        private final Map<String, String> valueContainer = new HashMap<>();
        private final Map<String, Map<String, String>> mapsContainer = new HashMap<>();
        private final Map<String, List<String>> listContainer = new HashMap<>();
        private final Map<String, Object> genericContainer = new HashMap<>();
        private List<User> userList = new ArrayList<>();
        private List<Alert> alertList = new ArrayList<>();
        private List<Map<String, String>> listOfMaps = new ArrayList<>();

    }

    private final ThreadLocal<ThreadScopedData> threadData = ThreadLocal.withInitial(ThreadScopedData::new);

    public static ScenarioDataContainer getInstance() {
        return INSTANCE;
    }

    private ScenarioDataContainer() {
    }

    public void putValue(String key, String value) {
        threadData.get().valueContainer.put(key, value);
    }

    public String getValue(String key) {
        return threadData.get().valueContainer.get(key);
    }

    public void putUsers(List<User> userList) {
        threadData.get().userList = userList;
    }

    public List<User> getUsers() {
        return threadData.get().userList;
    }

    public void putAlerts(List<Alert> alertList) {
        threadData.get().alertList = alertList;
    }

    public List<Alert> getAlerts() {
        return threadData.get().alertList;
    }

    public void putListOfMaps(List<Map<String, String>> listOfMaps) {
        threadData.get().listOfMaps = listOfMaps;
    }

    public List<Map<String, String>> getListOfMaps() {
        return threadData.get().listOfMaps;
    }

    public void putMap(String mapName, Map map) {
        threadData.get().mapsContainer.put(mapName, map);
    }

    public Map<String, Map<String, String>> getMapOfMaps(String mapName) {
        return threadData.get().mapsContainer;
    }
    
    public Map<String, String> getMap(String mapName) {
        return threadData.get().mapsContainer.get(mapName);
    }

    public void putList(String listName, List<String> list) {
        threadData.get().listContainer.put(listName, list);
    }

    public List<String> getList(String listName) {
        return threadData.get().listContainer.get(listName);
    }

    public void clear() {
        threadData.remove();
    }

    public void put(String key, Object value) {
        threadData.get().genericContainer.put(key, value);
    }

    public Object get(String key) {
        return threadData.get().genericContainer.get(key);
    }
}
