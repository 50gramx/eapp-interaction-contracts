# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Statement detail to work so I can use Pay.

  @EALC64294 @EAIV64208
  Scenario: Load Statement detail capability executes
    Given the Pay eApp is open
    When capability EALC64294 (Load Statement detail) is invoked
    Then EAIV64208 (Statement detail Answer) is not empty
