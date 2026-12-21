# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Activity to work so I can use Pay.

  @EALC64284 @EAIV64203
  Scenario: Load Activity capability executes
    Given the Pay eApp is open
    When capability EALC64284 (Load Activity) is invoked
    Then EAIV64203 (Activity Answer) is not empty
