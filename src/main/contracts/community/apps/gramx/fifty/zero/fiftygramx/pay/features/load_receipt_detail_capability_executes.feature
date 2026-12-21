# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Receipt detail to work so I can use Pay.

  @EALC64290 @EAIV64206
  Scenario: Load Receipt detail capability executes
    Given the Pay eApp is open
    When capability EALC64290 (Load Receipt detail) is invoked
    Then EAIV64206 (Receipt detail Answer) is not empty
