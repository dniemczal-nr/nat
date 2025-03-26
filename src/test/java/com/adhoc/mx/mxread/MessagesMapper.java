package com.adhoc.mx.mxread;

import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Objects;

public class MessagesMapper {
    private String currentMessageType;
    private String currentMessageFile;
    private ArrayList<MessageFileInformation> messageFileInformationList;
    private String currentMessagePath;

    public void main() {
        messageFileInformationList = new ArrayList<>();

        File directory = new File("testFiles/mxpaths");
        File[] messageDirectories = directory.listFiles();
        assert messageDirectories != null;
        for (File messageDirectory : messageDirectories) {
            if (messageDirectory.getName().contains("schemas")) {
                continue;
            }
            currentMessageType = new StringBuilder(messageDirectory.getName()).insert(4, ".").toString();

            File[] messageFiles =
                    Arrays.stream(Objects.requireNonNull(messageDirectory.listFiles())).filter(f -> f.getName().contains("message2")).toArray(File[]::new);
            MessageFileInformationBuilder messageFileInformationBuilder = new MessageFileInformationBuilder();
            for (File messageFile : messageFiles) {
                currentMessageFile = messageFile.getName();
                messageFileInformationList.add(
                        messageFileInformationBuilder.setMessageType(currentMessageType)
                                .setDirectoryPath(messageDirectory.getPath())
                                .setMessageName(currentMessageFile)
                                .createMessageFileInformation()
                );
            }
        }
        for (MessageFileInformation messageFileInformation : messageFileInformationList) {
            currentMessageType = messageFileInformation.messageType;
            currentMessagePath = messageFileInformation.directoryPath;
            currentMessageFile = messageFileInformation.messageName;
            goThroughXpathsInFile(messageFileInformation.directoryPath + "/" + messageFileInformation.messageName);
        }
    }

    private void goThroughXpathsInFile(String filename) {
        try {
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document doc = builder.parse(new File(filename));
            Element root = doc.getDocumentElement();
            traverseNode(root, "/" + root.getNodeName());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void traverseNode(Node node, String xpath) {
        boolean hasChildren = false;
        if (node.getNodeType() == Node.ELEMENT_NODE) {
            NodeList children = node.getChildNodes();
            for (int i = 0; i < children.getLength(); i++) {
                hasChildren = true;
                traverseNode(children.item(i), xpath + "/" + children.item(i).getNodeName());
            }
        }

        if (!hasChildren && !node.getTextContent().isBlank()) {
            String info =
                    xpath.replace("/#text", "") + "\t" + currentMessageType + "\t" + currentMessagePath + "\t" + currentMessageFile + "\t" + node.getTextContent();
            System.out.println(info);
        }
    }
}
