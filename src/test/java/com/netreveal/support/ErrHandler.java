package com.netreveal.support;

import com.util.Config;

public class ErrHandler {
    public static void handleErr(Exception e) {
        System.out.println("**************");
        System.out.println(Config.getProjectName() + " Err: " + e);
        System.out.println("**************");
    }
}