package com.netreveal.support.api;

import com.util.Config;
import io.restassured.response.Response;
import io.restassured.specification.RequestSpecification;

public class RestApiClient {

    private final String baseUrl;

    public RestApiClient() {
        this.baseUrl = Config.getRestCaasApiUrlToProcessRtMessage();
    }

    public Response post(RequestSpecification spec, Object body) {
        return spec.log().all().baseUri(baseUrl).body(body).when().log().all().post();
    }

}
