# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Activity detail to work so I can use Pay.

  @EALC64286 @EAIV64204
  Scenario: Load Activity detail capability executes
    Given the Pay eApp is open
    When capability EALC64286 (Load Activity detail) is invoked
    Then EAIV64204 (Activity detail Answer) is not empty
