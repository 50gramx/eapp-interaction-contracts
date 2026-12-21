# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Statements to work so I can use Pay.

  @EALC64292 @EAIV64207
  Scenario: Load Statements capability executes
    Given the Pay eApp is open
    When capability EALC64292 (Load Statements) is invoked
    Then EAIV64207 (Statements Answer) is not empty
