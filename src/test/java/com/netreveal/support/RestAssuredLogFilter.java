package com.netreveal.support;


import io.restassured.filter.Filter;
import io.restassured.filter.FilterContext;
import io.restassured.response.Response;
import io.restassured.specification.FilterableRequestSpecification;
import io.restassured.specification.FilterableResponseSpecification;

public class RestAssuredLogFilter implements Filter {
    private final StringBuilder logBuilder = new StringBuilder();

    @Override
    public Response filter(FilterableRequestSpecification requestSpec,
                           FilterableResponseSpecification responseSpec,
                           FilterContext ctx) {

        Response response = ctx.next(requestSpec, responseSpec);
        logBuilder.append("Response Status: ").append(response.getStatusLine()).append("\n");
        logBuilder.append("Request URI: ").append(requestSpec.getURI()).append("\n");
        logBuilder.append("Request Headers: ");
        requestSpec.getHeaders().forEach(header -> {
            String name = header.getName();
            String value = name.toLowerCase().contains("authorization") ? "***MASKED***" : header.getValue();
            logBuilder.append(name).append(": ").append(value).append("; ");
        });
        logBuilder.append("\n");
        Object body = requestSpec.getBody();
        if (body instanceof char[]) {
            logBuilder.append("Request Body: ").append(new String((char[]) body)).append("\n");
        } else {
            logBuilder.append("Request Body: ").append(body).append("\n");
        }
        logBuilder.append("Response Headers: ").append(response.getHeaders()).append("\n");
        logBuilder.append("Response Body: ").append(response.getBody().asString()).append("\n");

        ScenarioDataContainer.getInstance().putValue("logs", logBuilder.toString());

        return response;
    }
}
