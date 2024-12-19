package com.netreveal.support.genAI.chatProviders;

import software.amazon.awssdk.auth.credentials.DefaultCredentialsProvider;
import software.amazon.awssdk.regions.Region;
import software.amazon.awssdk.services.bedrockruntime.BedrockRuntimeClient;
import software.amazon.awssdk.services.bedrockruntime.model.ContentBlock;
import software.amazon.awssdk.services.bedrockruntime.model.ConversationRole;
import software.amazon.awssdk.services.bedrockruntime.model.ConverseResponse;
import software.amazon.awssdk.services.bedrockruntime.model.Message;

/**
 * @author Bartosz Galazka (Poznan Office)
 */
public class AwsProvider extends GenAiChatProvider {

    public AwsProvider(String configFilePath, String id) {
        super(configFilePath, id);
    }

    public void test() {
        BedrockRuntimeClient client = BedrockRuntimeClient.builder()
                .credentialsProvider(DefaultCredentialsProvider.create())
                .region(Region.EU_WEST_1)
                .build();

        String modelId = "anthropic.claude-3-5-sonnet-20240620-v1:0";

        String inputText = "Explain 'rubber duck debugging' in one line.";

        Message message = Message.builder()
                .content(ContentBlock.fromText(inputText))
                .role(ConversationRole.USER)
                .build();

        ConverseResponse response = client.converse(
                request -> request.modelId(modelId).messages(message));

        String responseText = response.output().message().content().get(0).text();
        System.out.println(responseText);
    }

    public static class Factory implements GenAiChatProviderFactory {
        @Override
        public AwsProvider getNewInstance(String configFilePath, String id) {
            return new AwsProvider(configFilePath, id);
        }
    }

    @Override
    public String sendMessageAndGetResponse(String userMessage) {
        logger.warn("method not implemented");
        return null;
    }

    @Override
    public void setHistoryFileOrUseNewContext(String chatHistoryFilePath, String contextMessage) {

    }

    @Override
    public void saveChatMessagesToFile(String outputFilePath) {

    }

    @Override
    public void switchToOtherModel(String modelName) {

    }
}
