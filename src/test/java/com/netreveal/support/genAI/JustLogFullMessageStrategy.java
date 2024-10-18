package com.netreveal.support.genAI;

public class JustLogFullMessageStrategy implements ChatMessageProcessingStrategy {

    public static String wrapTextProperly(String input, int maxLineLength) {
        if (input == null || input.isEmpty()) {
            return input;
        }

        StringBuilder modifiedString = new StringBuilder();
        String[] words = input.split("\\s+");
        int currentLineLength = 0;

        for (String word : words) {
            // Check if adding the next word exceeds the line length
            if (currentLineLength + word.length() > maxLineLength) {
                // If it does, add a newline before the word (except if it's the first word)
                if (modifiedString.length() != 0) {
                    modifiedString.append("\n");
                }
                modifiedString.append(word);
                currentLineLength = word.length();
            } else {
                // If it doesn't exceed, add a space before the word (except if it's the first word)
                if (modifiedString.length() != 0) {
                    modifiedString.append(" ");
                    currentLineLength++; // Account for the space
                }
                modifiedString.append(word);
                currentLineLength += word.length();
            }
        }

        return modifiedString.toString();
    }

    public static String addCharacterBeforeNewline(String input, String characterToAdd) {
        if (input == null || input.isEmpty()) {
            return input;
        }
        StringBuilder modifiedString = new StringBuilder();
        modifiedString.append(characterToAdd);

        for (int i = 0; i < input.length(); i++) {
            char currentChar = input.charAt(i);
            if (currentChar == '\n' && i != input.length() - 1) {
                modifiedString.append(currentChar).append(characterToAdd);
            } else {
                modifiedString.append(currentChar);
            }
        }
        return modifiedString.toString();
    }

    @Override
    public void processMessage(String chatMessage, String role) {
        String manyTabs = "                         ";
        chatMessage = wrapTextProperly(chatMessage, 123);
        chatMessage = addCharacterBeforeNewline(chatMessage, manyTabs + "   ");
        System.out.println("\n" + manyTabs + "(())   GenAI:   (())"
                + "                                                                                            "
                + "... "
                + utils.getCurrentDateFormatted("dd/MM HH:mm:ss")
                + "\n\n          (o_o)^\n    "
                + chatMessage
                + "\n\n"
                + "\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t    "
                + "\n"
                + manyTabs + "(())  GenAI END  (())               "
                + "                                                                                             ##"
                + "\n"
        );
    }
}