package com.netreveal.pages.other;

public class RandomString {

    //function to generate random string of length n
    static String getAlphaNumbericString(int n) {

        //chose a character random from this String
        String AlphaNumericString = "ABCDEFGHIJKLMNOPRSTUWXYZ" + "0123456789"
                + "abcdefghijklmnoprstuwxyz";

        StringBuilder sb = new StringBuilder(n);

        for (int i = 0; i < n; i++) {
            //generate random number between
            //0 to AlphaNumericString variable length
            int index = (int)(AlphaNumericString.length() * Math.random());

            //add character one by one in end of sb
            sb.append(AlphaNumericString.charAt(index));
        }

        return sb.toString();
    }
}
