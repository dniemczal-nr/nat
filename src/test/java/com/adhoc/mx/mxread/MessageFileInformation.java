package com.adhoc.mxread;

class MessageFileInformation {
    String messageType;
    String directoryPath;
    String messageName;

    public MessageFileInformation(String messageType, String directoryPath, String messageName) {
        this.messageName = messageName;
        this.messageType = messageType;
        this.directoryPath = directoryPath;
    }
}
