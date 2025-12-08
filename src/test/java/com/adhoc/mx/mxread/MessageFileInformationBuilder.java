package com.adhoc.mx.mxread;

class MessageFileInformationBuilder {
    private String messageType;
    private String directoryPath;
    private String messageName;

    public MessageFileInformationBuilder setMessageType(String messageType) {
        this.messageType = messageType;
        return this;
    }

    public MessageFileInformationBuilder setDirectoryPath(String directoryPath) {
        this.directoryPath = directoryPath;
        return this;
    }

    public MessageFileInformationBuilder setMessageName(String messageName) {
        this.messageName = messageName;
        return this;
    }

    public MessageFileInformation createMessageFileInformation() {
        return new MessageFileInformation(messageType, directoryPath, messageName);
    }
}
