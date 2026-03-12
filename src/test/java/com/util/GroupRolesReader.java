package com.util;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.netreveal.support.GroupToRoleMapping;

import java.io.File;
import java.util.List;
import java.util.Map;

public class GroupRolesReader {
    public static List<GroupToRoleMapping> getRolesForGroup(String groupName, String filePath) {
        try {
            ObjectMapper mapper = new ObjectMapper();

            Map<String, List<GroupToRoleMapping>> groupRoles =
                    mapper.readValue(
                            new File(filePath),
                            new TypeReference<Map<String, List<GroupToRoleMapping>>>() {}
                    );
            return groupRoles.get(groupName);

        } catch (Exception e) {
            throw new IllegalArgumentException("Failed to read mapping file: " + filePath, e);
        }
    }
}
