package com.netreveal.support;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.User;

import java.util.ArrayList;
import java.util.List;
//FORBEASTCORE

public class DatabaseDataGetter extends CommonNetRevealPage<DatabaseDataGetter> {

    private NetRevealDatabase netRevealDatabase = NetRevealDatabase.initNetRevealDatabase();

    public static DatabaseDataGetter initDatabaseDataGetter() {
        return new DatabaseDataGetter().get();
    }

    public void storeAllUsersData() {
        netRevealDatabase.loadQueryResultSet("select * from USERS limit 2");

        ArrayList<String> loginList = netRevealDatabase.getSingleColumnValuesExecutingSelectQuery(
                "login");
        ArrayList<String> userDbIdList = netRevealDatabase.getSingleColumnValuesExecutingSelectQuery(
                "id");
        ArrayList<String> userFirstNameList = netRevealDatabase.getSingleColumnValuesExecutingSelectQuery(
                "first_name");
        ArrayList<String> userLastNameList = netRevealDatabase.getSingleColumnValuesExecutingSelectQuery(
                "last_name");
        List<User> usersList = new ArrayList<>();
        for (int i = 0; i < userDbIdList.size() ; i++) {
            usersList.add(new User(loginList.get(0), userFirstNameList.get(i),
                    userLastNameList.get(i), userDbIdList.get(i)));
        }
        scenarioDataContainer.putUsers(usersList);
    }

}
