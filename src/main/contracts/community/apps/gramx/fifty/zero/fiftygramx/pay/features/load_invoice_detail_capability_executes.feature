# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Invoice detail to work so I can use Pay.

  @EALC64356 @EAIV64222
  Scenario: Load Invoice detail capability executes
    Given the Pay eApp is open
    When capability EALC64356 (Load Invoice detail) is invoked
    Then EAIV64222 (Invoice detail Answer) is not empty
