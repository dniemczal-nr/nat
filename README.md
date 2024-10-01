# NetReveal Automation Test Framework - Symphony AI [![](http://beast.qa.ui.1.fs.caws.local:9090/buildStatus/icon?job=BEAST-Sanity-NRv8.4)]() [Build Status](http://beast.qa.ui.1.fs.caws.local:9090/buildStatus/icon?job=BEAST-Sanity-NRv8.4 "http://beast.qa.ui.1.fs.caws.local:9090/job/BEAST-Sanity-NRv8.4/")

## Introduction

NetReveal Automation Tests - NAT
This is NAT 4.0. Please report bugs to NAT Team and we will fix them as soon as possible.

The project unifies previously created NetReveal Technologies for Test Automation.

[BEAST Confluence Page](https://netreveal-confluence.valiantys.net/display/TESTAUTOAI/BEAST+-+Test+Automation+Home)

It is created on the basis of Cucumber implementation of Frameworkium v3 beta version,
it utilises Core with an added BDD layer, provided by the Cucumber-JVM framework, to give you a BDD Automation solution.

## Requirements

Latest versions of:
- IntelliJ IDEA
- Maven
- Git
- JDK

## Getting Started

1. Be sure that you have GIT Client GEP Bitbucket Certificate: [Bitbucket - best practise](https://engineering/confluence/display/GEP/Bitbucket+-+best+practise)<br/>
1.1. Download the GEP certificate from [HERE](https://engineering/confluence/download/attachments/438179422/csu.local.pem?version=1&modificationDate=1469602326000&api=v2)<br/>
1.2. Open downloaded certificate in notepad and copy it's content<br/>
1.3. Edit the default git certificate: curl-ca-bundle.crt (or ca-bundle.crt) with notepad and paste the GEP certificate at the end of the file (the default git certificate usually is placed inside: C:\Program Files (x86)\Git\usr\ssl\certs)<br/>
1.4. If you have a problem with the lack of a file, go to the address [Bitbucket - best practise](https://engineering/confluence/display/GEP/Bitbucket+-+best+practise) and check the solution to the issue in the comments<br/>
2. Clone this project using GIT
2.1. Open Git Bash
2.1.1. Configure Git for the first time `git config --global user.name "LastName, FirstName (Country City)"`<br/>
                                        `git config --global user.email "firstname.lastname@netreveal.ai"`
2.2. Select location to which you want to clone the repository `cd folder-path`<br/>
2.3. Clone this project `git clone https://yourfirstname.yourlastname@engineering/bitbucket/scm/testautoai/beast.git`<br/>
3. Create your own package for your project under `src/test/java/com.netreveal`<br/>
4. Add your package to a new `<package>` tag of the `<configuration>`<br/>
section of the `cucumber-jvm-parallel-plugin` plugin in the `pom.xml`<br/>
```
   <glue>
     <package>com.your.package</package>
   </glue>
```
5. Create a `glue` package within your project package where you will put all your step definition classes<br/>
6. Create a `pages` package within your project package where you will put your page object classes<br/>
7. Create feature files in `src/test/resources/features.environment/version`<br/>
8. Run tests using mvn commands


## Project Layout

NAT uses conventional Cucumber-JVM layout as shown below.
The NetReveal package and features package path is already configured within the `pom.xml`.

The layout looks something like this

```
+-- src/
|    +-- test/
|        +-- java/
|        |   +-- com/
|        |       +-- netreveal/
|        |       |   +-- glue/
|        |       |   |   +-- StepDefs.java
|        |       |   |   +-- Hooks.java
|        |       |   +-- pages/
|        |       |   |   +-- FunctionalitySpecificDirectory/
|        |       |   |       +-- FunctionalitySpecificPageObjectClass.java
|        |       |   |   +-- CommonPageObjectClass.java
|        |       |   +-- support/
|        |       |       +-- SupportClass.java
|        |       +-- util/
|        |           +-- Config.java
|        |           +-- Constants.java
|        |           +-- ChromeOptionsImpl.java
|        +-- resources/
|            +-- config/
|            |   +-- environment.properties
|            +-- features/
|                +-- FunctionalitySpecificDirectory/
|                |   +-- FunctionalitySpecificFeatureFile.feature
|                +-- CommonFeatureFile.feature
+-- pom.xml
```

An overview of some of the important packages

| Package/file  | Description |
| ------------- | ------------- |
| common | Abstract level of tests, unify the test steps in the feature file for different versions of the NetReveal Application |
| glue  | Contain your 'step definition' classes (e.g NetRevealStepDefs.java) which join together the page object layer with the feature file |
| pages  | Contain page object classes  |
| features  | Contain your 'feature files' which hold all your test scenario's  |

## Running Tests

### Command Line Options

Required to:
- add a `env` parameter to provide the environment address for testing
- add a `NRversion` parameter to select the appropriate version of the environment for testing

Adding a `cucumber.filter.tags` parameter allows you to select the cucumber tests you to run e.g. @NetReveal.
To see full list of command line options check [Frameworkium docs](https://frameworkium.github.io/#_pages/Command-Line-Options.md)

#### Examples

Run all tests with the @NetReveal tag
```
mvn clean verify -Dcucumber.filter.tags="@NetReveal"
```

Run all test that DO NOT have the tag @present
```
mvn clean verify -Dcucumber.filter.tags="not @present"
```

Run all test that have the tag @user OR @app
```
mvn clean verify -Dcucumber.filter.tags="@user and @app"
```

Comprehensive docs on cucumber tagging can be found on the official
[cucumber wiki here](https://github.com/cucumber/cucumber/wiki/Tags).

If no tag property is set all tests will be executed.

### Parallel Execution

Parallel execution is available out the box in the same way as shown in the
[Frameworkium docs](https://frameworkium.github.io/#_pages/Command-Line-Options.md).
By passing the `threads` parameter for the amount of tests to run in parallel.
It can also can be configured to use Selenium Grid (*[docs](https://frameworkium.github.io/#_pages/Selenium-Grid.md)*)

We achieve parallel execution by running multiple 'Runner' classes in parallel
with different runner classes executing different tests.
We use the [cucumber-jvm-parallel-plugin](https://github.com/temyers/cucumber-jvm-parallel-plugin),
it auto-generates a runner class in the target directory at runtime for each
scenario which will then in turn be run in parallel if you are using selenium grid.

## Reporting

NAT has the implementation of two reporting methods. After the test is completed you can choose and use any of them.
Cucumber Reproting used in NAT is generated automatically after finishing the tests.
See the [Maven Repository docs](https://mvnrepository.com/artifact/net.masterthought/cucumber-reporting) for more info.
The Allure reporting used in NAT is generated by running `mvn allure:report`.
See the [main Frameworkium docs](https://frameworkium.github.io/#_pages/Allure-Reporting.md) for more info.