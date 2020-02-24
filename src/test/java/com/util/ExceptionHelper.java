package com.util;

import com.util.customException.NavigationItemNotFoundException;
import com.util.customException.NoSuccessPromptException;
import com.util.customException.ValueNotFoundInDropdown;
import com.util.customException.WrongTestValueException;

public class ExceptionHelper {

    public static void elementNotFoundInDropdown(String text) {
        throw new ValueNotFoundInDropdown(text);
    }

    public static void noSuccessPromptExc(String text) {
        throw new NoSuccessPromptException(text);
    }

    public static void navigationItemNotFoundExc(String text) {
        throw new NavigationItemNotFoundException(text);
    }

    public static void wrongTestValueExc(String text) {
        throw new WrongTestValueException(text);
    }

}
