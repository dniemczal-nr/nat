@google
Feature: Google feature

#  Background: User goes to google page
#    Given I am on the "https:\\www.google.com" web page

  @first
  @eat
  Scenario: Finding some cheese
    Given I am on the Google web page
    When I search for "Cheese!"
    Then the page title should start with "cheese!"

  @eat
  Scenario: Finding some drinks
    Given  I am on the Google web page
    When I search for "Drinks"
    Then the page title should start with "drinks"

  @no_eat
  Scenario: Finding some flower
    Given  I am on the Google web page
    When I search for "Flower"
    Then the page title should start with "Sun"

  @TODO
  Scenario: Finding some else than cheese
    Given  I am on the Google web page
    When I search for "Water"
    Then the page title should start with "water"
