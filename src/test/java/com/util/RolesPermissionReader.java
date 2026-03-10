package com.util;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;

import java.io.File;
import java.util.List;
import java.util.Map;

public class RolesPermissionReader {
    public static List<String> getPermissionsForRole(String role, String filepath) {
        try {
            ObjectMapper mapper = new ObjectMapper();
            Map<String, List<String>> rolePermissionsMap = mapper.readValue(
                    new File(filepath),
                    new TypeReference<Map<String, List<String>>>() {}
            );
            return rolePermissionsMap.get(role);

        } catch (Exception e) {
            throw new RuntimeException("Failed to read permissions file: " + filepath, e);
        }
    }
}
